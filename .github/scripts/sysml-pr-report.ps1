[CmdletBinding()]
param(
    [ValidateSet('Collect', 'Publish', 'Preview')]
    [string] $Mode,
    [long] $RunId,
    [ValidateSet('sysml-toolkit', 'OpenSysML')]
    [string] $Tool = 'sysml-toolkit'
)

$ErrorActionPreference = 'Stop'
$Marker = '<!-- sysml-v2-validation-summary -->'
$Checks = @('validation', 'evaluation', 'requirements')
$OpenSysMLChecks = @('validation', 'evaluation', 'requirements')
$OpenSysMLFiles = @('opensysml.sarif', 'opensysml-evaluation.txt')
$ToolkitJobNames = @(
    'Validate and evaluate SysML model',
    'Validate, evaluate, and verify SysML model'
)
$MaxArtifactBytes = 2000000

function Get-ReportFile([string] $Name) {
    $path = Join-Path 'reports' $Name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return '' }
    $stream = [System.IO.File]::OpenRead((Resolve-Path -LiteralPath $path).Path)
    try {
        $buffer = [byte[]]::new(50001)
        $count = $stream.Read($buffer, 0, $buffer.Length)
        $text = [System.Text.Encoding]::UTF8.GetString($buffer, 0, [Math]::Min($count, 50000))
        if ($count -gt 50000) { $text += "`n[truncated; see workflow artifact]" }
        return $text
    }
    finally { $stream.Dispose() }
}

function Save-ReportData {
    $outputs = @{}
    foreach ($name in @(
        'validation.json', 'validation.stderr',
        'evaluation.txt', 'evaluation.stderr',
        'requirements.txt', 'requirements.stderr'
    )) {
        $outputs[$name] = Get-ReportFile $name
    }
    $statuses = @{}
    foreach ($name in $Checks) {
        $statuses[$name] = [Environment]::GetEnvironmentVariable($name.ToUpperInvariant() + '_STATUS')
        if ($null -eq $statuses[$name]) { $statuses[$name] = '' }
    }
    @{
        pr_number = [long]$env:PR_NUMBER
        version = [string]$env:TOOLKIT_VERSION
        statuses = $statuses
        outputs = $outputs
    } | ConvertTo-Json -Depth 10 -Compress |
        Set-Content -LiteralPath (Join-Path $env:RUNNER_TEMP 'sysml-pr-comment.json') -Encoding utf8NoBOM
}

# The full requirement JSON is far larger than the 50000 bytes that Get-ReportFile
# keeps (about 900 KB for this model) and would arrive as invalid JSON. Send only
# what the comment needs: subject, status and the standing text of each check.
function Get-RequirementSummary([string] $Name) {
    try {
        $document = Get-Content -LiteralPath (Join-Path 'reports' $Name) -Raw -Encoding utf8 | ConvertFrom-Json
        $checks = [System.Collections.Generic.List[object]]::new()
        foreach ($check in @($document.checks | Select-Object -First 3000)) {
            $standing = [string]$check.plan.standing
            $short = if ($standing.Length -gt 200) { $standing.Substring(0, 200) } else { $standing }
            if ($standing.Contains('vacuous') -and -not $short.Contains('vacuous')) { $short += ' vacuous' }
            $checks.Add(@{ subject = [string]$check.subject; status = [string]$check.status; plan = @{ standing = $short } })
        }
        return (@{ checks = $checks } | ConvertTo-Json -Depth 5 -Compress)
    }
    catch { return '' }
}

function Save-OpenSysMLData {
    $outputs = @{}
    foreach ($name in $OpenSysMLFiles) { $outputs[$name] = Get-ReportFile $name }
    $requirements = @(Get-ChildItem -Path 'reports' -Filter 'opensysml-requirement-*.json' -ErrorAction Ignore |
        Sort-Object { [int]($_.BaseName -replace '\D') } | Select-Object -First 50)
    foreach ($file in $requirements) { $outputs[$file.Name] = Get-RequirementSummary $file.Name }
    $statuses = @{}
    foreach ($name in $OpenSysMLChecks) {
        $statuses[$name] = [Environment]::GetEnvironmentVariable($name.ToUpperInvariant() + '_STATUS')
        if ($null -eq $statuses[$name]) { $statuses[$name] = '' }
    }
    @{
        pr_number = [long]$env:PR_NUMBER
        version = [string]$env:OPENSYSML_VERSION
        statuses = $statuses
        outputs = $outputs
    } | ConvertTo-Json -Depth 10 -Compress |
        Set-Content -LiteralPath (Join-Path $env:RUNNER_TEMP 'opensysml-pr-comment.json') -Encoding utf8NoBOM
}

function Invoke-GitHub([string] $Path, [string] $Method = 'GET', $Body = $null) {
    $api = if ($env:GITHUB_API_URL) { $env:GITHUB_API_URL.TrimEnd('/') } else { 'https://api.github.com' }
    $headers = @{
        Authorization = "Bearer $env:GH_TOKEN"
        Accept = 'application/vnd.github+json'
        'X-GitHub-Api-Version' = '2022-11-28'
    }
    $params = @{ Uri = "$api$Path"; Headers = $headers; Method = $Method }
    if ($null -ne $Body) {
        $params.Body = ConvertTo-Json -InputObject $Body -Depth 10 -Compress
        $params.ContentType = 'application/json; charset=utf-8'
    }
    Invoke-RestMethod @params
}

function Get-GitHubPages([string] $Path) {
    $separator = if ($Path.Contains('?')) { '&' } else { '?' }
    for ($page = 1; ; $page++) {
        $items = @(Invoke-GitHub "${Path}${separator}per_page=100&page=$page")
        foreach ($item in $items) { $item }
        if ($items.Count -lt 100) { break }
    }
}

function Get-MatchingPr($Run) {
    $repo = $Run.head_repository
    if (-not $repo.id -or -not $repo.full_name -or -not $Run.head_branch -or -not $Run.head_sha) {
        throw 'Workflow run lacks head repository, branch, or SHA.'
    }
    $owner = $repo.full_name.Split('/')[0]
    $head = [Uri]::EscapeDataString("${owner}:$($Run.head_branch)")
    $pulls = @(Get-GitHubPages "/repos/$env:GITHUB_REPOSITORY/pulls?state=open&head=$head")
    $matches = @($pulls | Where-Object {
        $_.head.repo.id -eq $repo.id -and $_.head.ref -ceq $Run.head_branch -and
        $_.head.sha -ceq $Run.head_sha -and $_.base.repo.full_name -eq $env:GITHUB_REPOSITORY
    })
    if (@($Run.pull_requests).Count -gt 0) {
        $associated = @($Run.pull_requests | ForEach-Object { $_.number })
        $matches = @($matches | Where-Object { $_.number -in $associated })
    }
    if ($matches.Count -ne 1) {
        throw "Cannot uniquely match the run to an open PR with the same head (found $($matches.Count))."
    }
    return $matches[0]
}

function Test-CurrentRun($Run) {
    $current = Invoke-GitHub "/repos/$env:GITHUB_REPOSITORY/actions/runs/$($Run.id)"
    if ($current.run_attempt -ne $Run.run_attempt) { return $false }
    $branch = [Uri]::EscapeDataString($Run.head_branch)
    $sha = [Uri]::EscapeDataString($Run.head_sha)
    for ($page = 1; ; $page++) {
        $response = Invoke-GitHub "/repos/$env:GITHUB_REPOSITORY/actions/workflows/$($Run.workflow_id)/runs?event=pull_request&branch=$branch&head_sha=$sha&per_page=100&page=$page"
        $runs = @($response.workflow_runs)
        foreach ($other in $runs) {
            if ($other.id -gt $Run.id -and $other.head_repository.id -eq $Run.head_repository.id -and
                $other.head_branch -ceq $Run.head_branch -and $other.head_sha -ceq $Run.head_sha) {
                return $false
            }
        }
        if ($runs.Count -lt 100) { return $true }
    }
}

function Read-ReportData($Run, [long] $PrNumber, [string] $Prefix = 'sysml') {
    $name = "$Prefix-pr-comment-data-$($Run.run_attempt)"
    $requiredChecks = if ($Prefix -ceq 'opensysml') { $OpenSysMLChecks } else { $Checks }
    $requiredFiles = if ($Prefix -ceq 'opensysml') { $OpenSysMLFiles }
        else {
            @(
                'validation.json', 'validation.stderr',
                'evaluation.txt', 'evaluation.stderr',
                'requirements.txt', 'requirements.stderr'
            )
        }
    $artifacts = @(
        for ($page = 1; ; $page++) {
            $response = Invoke-GitHub "/repos/$env:GITHUB_REPOSITORY/actions/runs/$($Run.id)/artifacts?per_page=100&page=$page"
            $items = @($response.artifacts)
            $items | Where-Object { $_.name -ceq $name -and -not $_.expired }
            if ($items.Count -lt 100) { break }
        }
    )
    if ($artifacts.Count -ne 1) {
        return @{ Error = 'The reporting artifact is missing, expired, or ambiguous.' }
    }
    $api = if ($env:GITHUB_API_URL) { $env:GITHUB_API_URL.TrimEnd('/') } else { 'https://api.github.com' }
    $headers = @{ Authorization = "Bearer $env:GH_TOKEN"; Accept = 'application/vnd.github+json' }
    $temp = Join-Path ([System.IO.Path]::GetTempPath()) ("sysml-pr-" + [guid]::NewGuid() + '.zip')
    try {
        if ($artifacts[0].size_in_bytes -gt $MaxArtifactBytes) { throw 'Artifact is too large.' }
        Invoke-WebRequest -Uri "$api/repos/$env:GITHUB_REPOSITORY/actions/artifacts/$($artifacts[0].id)/zip" `
            -Headers $headers -OutFile $temp
        if ((Get-Item -LiteralPath $temp).Length -gt $MaxArtifactBytes) { throw 'Artifact archive is too large.' }
        $zip = [System.IO.Compression.ZipFile]::OpenRead($temp)
        try {
            if ($zip.Entries.Count -ne 1 -or $zip.Entries[0].FullName -cne "$Prefix-pr-comment.json" -or
                $zip.Entries[0].Length -gt $MaxArtifactBytes) { throw 'Unexpected artifact contents or size.' }
            $reader = [System.IO.StreamReader]::new($zip.Entries[0].Open())
            try { $data = $reader.ReadToEnd() | ConvertFrom-Json -AsHashtable }
            finally { $reader.Dispose() }
        }
        finally { $zip.Dispose() }
        if ($data -isnot [System.Collections.IDictionary] -or $data.pr_number -ne $PrNumber -or
            $data.version -isnot [string] -or $data.statuses -isnot [System.Collections.IDictionary] -or
            $data.outputs -isnot [System.Collections.IDictionary]) { throw 'Invalid artifact data or PR number.' }
        foreach ($check in $requiredChecks) {
            if ($data.statuses[$check] -isnot [string] -or $data.statuses[$check] -notmatch '^(\d{1,3})?$') {
                throw 'Invalid check status.'
            }
        }
        if ($data.version.Length -gt 200) { throw 'Invalid toolkit version.' }
        foreach ($value in $data.outputs.Values) {
            if ($value -isnot [string]) { throw 'Invalid report output.' }
        }
        foreach ($name in $requiredFiles) {
            if ($data.outputs[$name] -isnot [string]) { throw 'Missing report output.' }
        }
        return @{ Data = $data }
    }
    catch [System.Net.Http.HttpRequestException] { throw }
    catch {
        return @{ Error = "Invalid reporting artifact: $($_.Exception.Message)" }
    }
    finally {
        if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp }
    }
}

function ConvertTo-SafeText($Value) {
    $value = [string]$Value
    if ($value.Length -gt 200) { $value = $value.Substring(0, 200) + '...' }
    return ConvertTo-SafeDetail $value
}

function ConvertTo-SafeDetail([string] $Value) {
    $text = [System.Net.WebUtility]::HtmlEncode($Value.Replace('@', "@$([char]0x200b)"))
    foreach ($char in @('*', '_', '[', ']', '`', '|', '\')) {
        $text = $text.Replace($char, "&#$([int][char]$char);")
    }
    return $text
}

function Add-Detail([System.Collections.Generic.List[string]] $Lines, [string] $Title, [string] $Text) {
    if (-not $Text) { return }
    $encoded = ConvertTo-SafeDetail $Text
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($encoded)
    if ($bytes.Length -gt 5000) {
        $encoded = [System.Text.Encoding]::UTF8.GetString($bytes, 0, 5000) + "`n[truncated; see workflow artifact]"
    }
    $Lines.Add("`n<details><summary>$(ConvertTo-SafeText $Title)</summary>`n`n<pre>$encoded</pre>`n`n</details>")
}

function New-Comment($Run, $Data, [string] $ArtifactError, $Jobs) {
    $version = if ($Data -and $Data.version) { $Data.version } else { 'unknown' }
    $toolkitJobs = @($Jobs | Where-Object { $_.name -in $ToolkitJobNames })
    $jobConclusion = if ($toolkitJobs.Count -eq 1 -and $toolkitJobs[0].conclusion) {
        $toolkitJobs[0].conclusion
    } else { 'unknown' }
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.Add($Marker)
    $versionLabel = "**$(ConvertTo-SafeText $version)**"
    if ($version -ne 'unknown') {
        $releaseUrl = 'https://github.com/Open-MBEE/sysml-toolkit/releases/tag/' + [Uri]::EscapeDataString($version)
        $versionLabel = "[$versionLabel]($releaseUrl)"
    }
    $lines.Add("## SysML v2 validation`n`nsysml-toolkit: $versionLabel")
    $findings = $null
    $parseError = $null
    if ($Data) {
        try {
            $findings = $Data.outputs['validation.json'] | ConvertFrom-Json -AsHashtable
            if ($findings -isnot [System.Collections.IDictionary] -or $findings.findings -isnot [array] -or
                $findings.summary -isnot [System.Collections.IDictionary]) { throw 'Unexpected validation JSON shape.' }
        }
        catch { $findings = $null; $parseError = 'Validation results are missing or invalid.' }
    }
    $clean = $jobConclusion -eq 'success' -and $Data -and -not $ArtifactError -and $version -ne 'unknown' -and $null -ne $findings
    if ($clean) {
        foreach ($check in $Checks) { if ($Data.statuses[$check] -cne '0') { $clean = $false } }
        if ($findings.findings.Count -ne 0) { $clean = $false }
        foreach ($key in @('errors', 'warnings', 'infos', 'hints')) {
            if (-not $findings.summary.Contains($key) -or
                ($findings.summary[$key] -isnot [int] -and $findings.summary[$key] -isnot [long]) -or
                $findings.summary[$key] -ne 0) { $clean = $false }
        }
        foreach ($check in $Checks) {
            if ($Data.outputs["$check.stderr"].Trim()) { $clean = $false }
        }
    }
    if ($clean) {
        $lines.Add("`n**$([char]0x2705) All checks passed.**")
        return $lines -join "`n"
    }
    $failed = $jobConclusion -ne 'success' -or -not $Data -or $parseError -or $ArtifactError
    foreach ($check in $Checks) {
        if (-not $Data -or $Data.statuses[$check] -cne '0') { $failed = $true }
    }
    if ($findings -and $findings.summary.errors -gt 0) { $failed = $true }
    if ($failed) {
        $lines.Add("`n**$([char]0x274c) Checks failed.**")
    }
    else {
        $lines.Add("`n**$([char]::ConvertFromUtf32(0x1f7e0)) Checks passed with findings or warnings.**")
    }
    $lines.Add("`nToolkit job result: **$(ConvertTo-SafeText $jobConclusion)**")
    if ($ArtifactError) { $lines.Add("`n$(ConvertTo-SafeText $ArtifactError)") }
    if ($parseError) { $lines.Add("`n$parseError") }
    $lines.Add("`n| Check | Result |`n| --- | --- |")
    foreach ($check in $Checks) {
        $status = if ($Data) { $Data.statuses[$check] } else { '' }
        $label = if ($status -ceq '0') { 'passed' } elseif ($status) { "failed (exit $status)" } else { 'not completed' }
        $lines.Add("| $check | $(ConvertTo-SafeText $label) |")
    }
    $reportedSteps = 0
    foreach ($job in $toolkitJobs) {
        foreach ($step in $job.steps) {
            if ($reportedSteps -lt 5 -and $step.conclusion -in @('failure', 'cancelled', 'timed_out', 'action_required')) {
                $lines.Add("- $(ConvertTo-SafeText $job.name): $(ConvertTo-SafeText $step.name) ($(ConvertTo-SafeText $step.conclusion))")
                $reportedSteps++
            }
        }
    }
    if ($findings) {
        $summary = $findings.summary
        $text = "Errors: $($summary.errors), warnings: $($summary.warnings), infos: $($summary.infos), hints: $($summary.hints)`n"
        foreach ($finding in $findings.findings) {
            $file = [string]$finding.unitName
            if ($env:GITHUB_WORKSPACE -and $file.StartsWith("$env:GITHUB_WORKSPACE/")) {
                $file = $file.Substring($env:GITHUB_WORKSPACE.Length + 1)
            }
            $text += "`n$($finding.severity): ${file}:$($finding.line):$($finding.col) - $($finding.message)"
        }
        Add-Detail $lines 'Validation summary and findings' $text
    }
    if ($Data -and $Data.statuses.requirements -cne '0') {
        $text = $Data.outputs['requirements.txt']
        if ($Data.outputs['requirements.stderr']) {
            $text += "`n" + $Data.outputs['requirements.stderr']
        }
        Add-Detail $lines 'Requirement verification output' $text
    }
    $lines.Add("`n[View action summary and full report]($($Run.html_url)#summary)")
    return $lines -join "`n"
}

function New-OpenSysMLSection($Run, $Data, [string] $ArtifactError) {
    $version = if ($Data -and $Data.version) { $Data.version } else { 'unknown' }
    $versionLabel = "**$(ConvertTo-SafeText $version)**"
    if ($version -ne 'unknown') {
        $releaseUrl = 'https://github.com/Open-MBEE/OpenSysML/releases/tag/' + [Uri]::EscapeDataString($version)
        $versionLabel = "[$versionLabel]($releaseUrl)"
    }
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.Add("`nOpenSysML: $versionLabel")
    $findings = $null
    $requirements = $null
    $parseError = $null
    if ($Data) {
        try {
            $sarif = $Data.outputs['opensysml.sarif'] | ConvertFrom-Json -AsHashtable
            if ($sarif -isnot [System.Collections.IDictionary] -or $sarif.runs -isnot [array]) { throw 'Unexpected SARIF shape.' }
            $findings = @(foreach ($sarifRun in $sarif.runs) { foreach ($result in $sarifRun.results) { $result } })
        }
        catch { $findings = $null; $parseError = 'OpenSysML validation results are missing or invalid.' }
        try {
            $names = @($Data.outputs.Keys | Where-Object { $_ -match '^opensysml-requirement-\d+\.json$' } |
                Sort-Object { [int]($_ -replace '\D') })
            $requirements = @(foreach ($name in $names) {
                $verdict = $Data.outputs[$name] | ConvertFrom-Json -AsHashtable
                if ($verdict -isnot [System.Collections.IDictionary] -or $verdict.checks -isnot [array]) {
                    throw 'Unexpected requirement JSON shape.'
                }
                foreach ($check in $verdict.checks) {
                    $standing = [string]$check.plan.standing
                    @{ name = [string]$check.subject; status = [string]$check.status; standing = $standing
                       vacuous = $standing.Contains('vacuous') }
                }
            })
        }
        catch { $requirements = $null; $parseError = 'OpenSysML requirement results are missing or invalid.' }
    }
    $failed = -not $Data -or $parseError -or $ArtifactError -or $Data.statuses.validation -cne '0' -or
        $Data.statuses.requirements -cne '0' -or -not $Data.statuses.evaluation
    foreach ($finding in $findings) { if ($finding.level -eq 'error') { $failed = $true } }
    foreach ($requirement in $requirements) { if ($requirement.status -ceq 'fails') { $failed = $true } }
    $undecided = @($requirements | Where-Object { $_ -and $_.status -cne 'holds' -and $_.status -cne 'fails' })
    $vacuous = @($requirements | Where-Object { $_.vacuous })
    if (-not $failed -and $version -ne 'unknown' -and $findings.Count -eq 0 -and
        $Data.statuses.evaluation -ceq '0' -and $vacuous.Count -eq 0 -and $undecided.Count -eq 0) {
        $lines.Add("`n**$([char]0x2705) All checks passed.**")
        return $lines -join "`n"
    }
    if ($failed) {
        $lines.Add("`n**$([char]0x274c) Checks failed.**")
    }
    else {
        $lines.Add("`n**$([char]::ConvertFromUtf32(0x1f7e0)) Checks passed with findings or warnings.**")
    }
    if ($ArtifactError) { $lines.Add("`n$(ConvertTo-SafeText $ArtifactError)") }
    if ($parseError) { $lines.Add("`n$parseError") }
    $lines.Add("`n| Check | Result |`n| --- | --- |")
    $status = if ($Data) { $Data.statuses.validation } else { '' }
    $label = if ($status -ceq '0') { 'passed' } elseif ($status) { "failed (exit $status)" } else { 'not completed' }
    $lines.Add("| validation | $(ConvertTo-SafeText $label) |")
    $status = if ($Data) { $Data.statuses.evaluation } else { '' }
    $label = if ($status -ceq '0') { 'passed' } elseif ($status) { "$status value(s) not evaluated" } else { 'not completed' }
    $lines.Add("| evaluation | $(ConvertTo-SafeText $label) |")
    $status = if ($Data) { $Data.statuses.requirements } else { '' }
    $label = if ($status -ceq '0') { 'passed' } elseif ($status) { "$status requirement(s) failed" } else { 'not completed' }
    if ($vacuous.Count) { $label += ", $($vacuous.Count) hold(s) only vacuously" }
    if ($undecided.Count) { $label += ", $($undecided.Count) undecided" }
    $lines.Add("| requirements | $(ConvertTo-SafeText $label) |")
    if ($findings.Count) {
        $text = "Findings: $($findings.Count)`n"
        foreach ($finding in ($findings | Select-Object -First 50)) {
            $location = $finding.locations[0].physicalLocation
            $text += "`n$($finding.level): $($location.artifactLocation.uri):$($location.region.startLine):$($location.region.startColumn) - $($finding.message.text)"
        }
        Add-Detail $lines 'OpenSysML validation findings' $text
    }
    if ($Data -and $Data.statuses.evaluation -cne '0') {
        Add-Detail $lines 'OpenSysML evaluation output' $Data.outputs['opensysml-evaluation.txt']
    }
    if ($requirements.Count -and ($vacuous.Count -or $undecided.Count -or $Data.statuses.requirements -cne '0')) {
        $text = @($requirements | Where-Object { $_.status -cne 'holds' -or $_.vacuous } | ForEach-Object {
            "$($_.name): $(if ($_.standing) { $_.standing } else { $_.status })"
        }) -join "`n"
        Add-Detail $lines 'OpenSysML requirement results' $text
    }
    $lines.Add("`n[View action summary and full report]($($Run.html_url)#summary)")
    return $lines -join "`n"
}

function Publish-Report($Run, [bool] $Preview) {
    if ($Run.event -ne 'pull_request') { Write-Host 'Ignoring non-PR workflow run.'; return }
    $pr = Get-MatchingPr $Run
    if (-not (Test-CurrentRun $Run)) { Write-Host 'Ignoring superseded run or attempt.'; return }
    $result = Read-ReportData $Run $pr.number
    if ($result.Error) { Write-Warning $result.Error }
    $jobs = Invoke-GitHub "/repos/$env:GITHUB_REPOSITORY/actions/runs/$($Run.id)/attempts/$($Run.run_attempt)/jobs?per_page=100"
    $body = New-Comment $Run $result.Data $result.Error $jobs.jobs
    $openSysML = Read-ReportData $Run $pr.number 'opensysml'
    if ($openSysML.Error) { Write-Warning "OpenSysML: $($openSysML.Error)" }
    $body += "`n" + (New-OpenSysMLSection $Run $openSysML.Data $openSysML.Error)
    if ($Preview) { Write-Output "Preview for PR #$($pr.number):`n$body"; return }
    $path = "/repos/$env:GITHUB_REPOSITORY/issues/$($pr.number)/comments"
    $existing = @(Get-GitHubPages $path | Where-Object {
        $_.user.login -eq 'github-actions[bot]' -and $_.user.type -eq 'Bot' -and $_.body.StartsWith($Marker)
    } | Select-Object -First 1)
    if (-not (Test-CurrentRun $Run)) { Write-Host 'Ignoring superseded run or attempt.'; return }
    $null = Get-MatchingPr $Run
    if ($existing.Count) {
        $null = Invoke-GitHub "/repos/$env:GITHUB_REPOSITORY/issues/comments/$($existing[0].id)" 'PATCH' @{ body = $body }
    }
    else { $null = Invoke-GitHub $path 'POST' @{ body = $body } }
    Write-Host "Updated SysML validation comment on PR #$($pr.number)."
}

if ($Mode -eq 'Collect') { if ($Tool -eq 'OpenSysML') { Save-OpenSysMLData } else { Save-ReportData } }
elseif ($Mode -eq 'Publish') {
    $event = Get-Content -LiteralPath $env:GITHUB_EVENT_PATH -Raw | ConvertFrom-Json
    Publish-Report $event.workflow_run $false
}
elseif ($Mode -eq 'Preview') {
    if ($RunId -le 0) { throw 'Preview requires a positive -RunId.' }
    Publish-Report (Invoke-GitHub "/repos/$env:GITHUB_REPOSITORY/actions/runs/$RunId") $true
}
