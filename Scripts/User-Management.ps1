
# IT Help Desk Operations Lab
# Active Directory User Management Report

Import-Module ActiveDirectory

Write-Host "====================================" -ForegroundColor Cyan
Write-Host " ACTIVE DIRECTORY USER REPORT" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Display employee accounts
Write-Host "`n--- EMPLOYEE ACCOUNTS ---" -ForegroundColor Yellow

Get-ADUser -Filter * -SearchBase "OU=Company,DC=helpdesk,DC=test" |
Select-Object Name, SamAccountName, Enabled |
Format-Table -AutoSize

# Display security groups and their members
Write-Host "`n--- SECURITY GROUP MEMBERS ---" -ForegroundColor Yellow

$Groups = @("GG_IT", "GG_Finance", "GG_HR")

foreach ($Group in $Groups) {

    Write-Host "`nGroup: $Group" -ForegroundColor Green

    Get-ADGroupMember -Identity $Group |
    Select-Object Name, SamAccountName, ObjectClass |
    Format-Table -AutoSize
}

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host " REPORT COMPLETED" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
