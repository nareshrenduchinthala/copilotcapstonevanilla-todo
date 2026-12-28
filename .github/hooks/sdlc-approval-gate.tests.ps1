. "$PSScriptRoot\sdlc-approval-gate.ps1" -DefineOnly

function Assert-Equal {
    param($Actual, $Expected, [string]$Label)
    if ($Actual -cne $Expected) {
        throw "$Label`: expected '$Expected', got '$Actual'"
    }
}

$noApprovals = @{ implementationApproved = $false; prApproved = $false; mergeApproved = $false }

$result = Get-SdlcToolDecision @{ toolName = 'readFile'; toolArgs = @{ path = 'src/main.ts' } } $noApprovals
Assert-Equal $result.Count 0 'Read without approval'

$result = Get-SdlcToolDecision @{ toolName = 'editFile'; toolArgs = @{ path = 'src/main.ts' } } $noApprovals
Assert-Equal $result.permissionDecision 'deny' 'Source edit without approval'

$result = Get-SdlcToolDecision @{ toolName = 'editFile'; toolArgs = @{ path = 'main.py' } } $noApprovals
Assert-Equal $result.permissionDecision 'deny' 'Root-level source edit without approval'

$result = Get-SdlcToolDecision @{ toolName = 'editFile'; toolArgs = @{ path = '.github/hooks/script.cjs' } } $noApprovals
Assert-Equal $result.Count 0 'Workflow customization edit'

$approvedImplementation = @{ implementationApproved = $true; prApproved = $false }
$result = Get-SdlcToolDecision @{ toolName = 'editFile'; toolArgs = @{ path = 'src/main.ts' } } $approvedImplementation
Assert-Equal $result.Count 0 'Source edit after approval'

$result = Get-SdlcToolDecision @{ toolName = 'writeFile'; toolArgs = @{ path = '.github/sdlc-approvals.json' } } $noApprovals
Assert-Equal $result.permissionDecision 'deny' 'Agent edit of approval file'

$result = Get-SdlcToolDecision @{ toolName = 'run_in_terminal'; toolArgs = @{ command = 'gh pr create --title test' } } $noApprovals
Assert-Equal $result.permissionDecision 'deny' 'PR publication without approval'

$approvedPr = @{ implementationApproved = $false; prApproved = $true; mergeApproved = $false }
$result = Get-SdlcToolDecision @{ toolName = 'run_in_terminal'; toolArgs = @{ command = 'gh pr create --title test' } } $approvedPr
Assert-Equal $result.Count 0 'PR publication after approval'

$result = Get-SdlcToolDecision @{ toolName = 'run_in_terminal'; toolArgs = @{ command = 'gh pr merge 123' } } $approvedPr
Assert-Equal $result.permissionDecision 'deny' 'Merge without separate approval'

$approvedMerge = @{ implementationApproved = $false; prApproved = $true; mergeApproved = $true }
$result = Get-SdlcToolDecision @{ toolName = 'run_in_terminal'; toolArgs = @{ command = 'gh pr merge 123' } } $approvedMerge
Assert-Equal $result.Count 0 'Merge after separate approval'

$result = Get-SdlcToolDecision @{ toolName = 'run_in_terminal'; toolArgs = @{ command = 'npm test' } } $noApprovals
Assert-Equal $result.Count 0 'Unrelated command without approval'

Write-Output 'Approval hook tests passed.'
