<#
    .Description
    Create a CSV report of Active Directory Endpoints

    .NOTES
    Requires the Active Directory Module

    .Example
    Get-EndpointReport

    Be sure to specify a filename and extension for the report.

    .Link
    https://github.com/TheTaylorLee/AdminToolbox
#>

function Get-EndpointReport {

    [CmdletBinding(SupportsShouldProcess)]

    param (
    )

    Import-Module ActiveDirectory

    Get-ADComputer -Filter { (Enabled -eq $true) } -Properties * |
        Select-Object name, distinguishedname, OperatingSystem,
        @{Name = "OUPath"; Expression = { Get-ParentOUPath -DistinguishedName $_.DistinguishedName } },
        whenCreated, LastLogonDate
}