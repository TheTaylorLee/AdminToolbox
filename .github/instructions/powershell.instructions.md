---
applyTo: '**/*.ps1'
---
When creating functions in PowerShell, add powershell help above the function if it doesn't already exist. For the Link section use this link https://github.com/TheTaylorLee/AdminToolbox

All help blocks should be indented like this
<#
    .DESCRIPTION
    Description Goes Here.

    .Parameter Identity
    Parameter description goes here.

    .EXAMPLE
    Example 1

    .Notes
    Additional notes go here.

    .Link
    https://github.com/TheTaylorLee/AdminToolbox
#>

Never use += to add to an array. It results in the function or script being less performant. Instead put loops in variables if using an array so that the array is only created once.
Let me be clear. Never under no circumstance use +=!