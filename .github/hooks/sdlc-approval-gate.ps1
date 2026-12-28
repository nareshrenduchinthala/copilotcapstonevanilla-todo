param([switch]$DefineOnly)

$script:ApprovalPath = Join-Path (Split-Path $PSScriptRoot -Parent) 'sdlc-approvals.json'

function New-Denial {
    param([string]$Reason)
    return @{ permissionDecision = 'deny'; permissionDecisionReason = $Reason }
}

function Get-SdlcApprovals {
    if (-not (Test-Path -LiteralPath $script:ApprovalPath -PathType Leaf)) {
        return @{ implementationApproved = $false; prApproved = $false; mergeApproved = $false }
    }
    try {
        $approvals = Get-Content -LiteralPath $script:ApprovalPath -Raw | ConvertFrom-Json -ErrorAction Stop
        return @{
            implementationApproved = ($approvals.implementationApproved -ceq $true)
            prApproved = ($approvals.prApproved -ceq $true)
            mergeApproved = ($approvals.mergeApproved -ceq $true)
        }
    }
    catch {
        return @{
            implementationApproved = $false
            prApproved = $false
            mergeApproved = $false
            approvalError = 'The local approval file could not be read or parsed.'
        }
    }
}

function Test-ApprovalValue {
    param($Approvals, [string]$Name)
    return ($Approvals.ContainsKey($Name) -and $Approvals[$Name] -ceq $true)
}

function Get-SdlcToolDecision {
    param($Event, $Approvals)

    if (-not $Event -or $Event.toolName -isnot [string]) {
        return (New-Denial 'SDLC approval gate received an invalid tool event; no action was allowed.')
    }

    $toolName = $Event.toolName.ToLowerInvariant()
    if ($null -eq $Event.toolArgs) {
        $argsText = '{}'
    }
    else {
        $argsText = ConvertTo-Json -InputObject $Event.toolArgs -Depth 100 -Compress
    }
    $searchable = "$toolName $argsText"
    $normalized = $searchable.Replace('\', '/').ToLowerInvariant()
    $mutatingTool = $toolName -match '\b(edit|write|create|patch|replace|apply)[\w.-]*\b'
    $shellTool = $toolName -match '\b(terminal|shell|bash|powershell|run_in_terminal)\b'
    $shellWrite = $shellTool -and (
        $argsText -match '(?i)\b(git\s+apply|tee|touch|cp|mv|install|set-content|add-content|out-file|new-item|remove-item)\b' -or
        $argsText -match '(?i)\bsed\b[^\r\n]*\s-i(?:\s|$)' -or
        $argsText -match '(?i)(?:>|>>)\s*["'']?[^|]'
    )

    if (($mutatingTool -or $shellWrite) -and $normalized.Contains('.github/sdlc-approvals.json')) {
        return (New-Denial 'Only a human may create or change .github/sdlc-approvals.json.')
    }

    $sourcePath = '(?:^|[\s"''])(?!\.github/)(?![^"'']*\.github/)[^"''\s]+\.(?:c|cc|cpp|cs|cjs|go|h|hpp|java|js|jsx|kt|mjs|php|ps1|py|rb|rs|sh|sql|swift|ts|tsx|vue|svelte)(?=["''\s,}]|$)'
    if (($mutatingTool -or $shellWrite) -and $normalized -match $sourcePath -and
        -not (Test-ApprovalValue $Approvals 'implementationApproved')) {
        if ($Approvals.approvalError) {
            return (New-Denial $Approvals.approvalError)
        }
        return (New-Denial 'Human implementation approval is required. Approve in chat, then set implementationApproved to true in the local approval file.')
    }

    $mergeTool = $toolName -match '\b(merge|merge_pull_request|mergepullrequest)\b'
    $mergeCommand = $argsText -match '(?i)\bgh\s+pr\s+merge\b|\bgit\s+merge\b'
    if (($mergeTool -or $mergeCommand) -and -not (Test-ApprovalValue $Approvals 'mergeApproved')) {
        if ($Approvals.approvalError) {
            return (New-Denial $Approvals.approvalError)
        }
        return (New-Denial 'Separate human merge approval is required. Approve this merge in chat, then set mergeApproved to true in the local approval file.')
    }

    $publishTool = $toolName -match '\b(push|create_pull_request|createpullrequest)\b'
    $publishCommand = $argsText -match '(?i)\bgit\s+push\b|\bgh\s+pr\s+create\b'
    if (($publishTool -or $publishCommand) -and -not (Test-ApprovalValue $Approvals 'prApproved')) {
        if ($Approvals.approvalError) {
            return (New-Denial $Approvals.approvalError)
        }
        return (New-Denial 'Human PR approval is required. Review the proposed PR, approve in chat, then set prApproved to true in the local approval file.')
    }

    return @{}
}

if (-not $DefineOnly) {
    try {
        $event = [Console]::In.ReadToEnd() | ConvertFrom-Json -ErrorAction Stop
        $decision = Get-SdlcToolDecision $event (Get-SdlcApprovals)
    }
    catch {
        $decision = New-Denial 'SDLC approval gate could not parse the tool event; no action was allowed.'
    }
    ConvertTo-Json -InputObject $decision -Depth 10 -Compress
}
