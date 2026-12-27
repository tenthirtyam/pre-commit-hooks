# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2025-2026 Ryan Johnson

param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Path
)

$issues = Invoke-ScriptAnalyzer -Path $Path -Severity @('Error', 'Warning')
if ($issues) {
    $issues | Format-Table -AutoSize
    exit 1
}
