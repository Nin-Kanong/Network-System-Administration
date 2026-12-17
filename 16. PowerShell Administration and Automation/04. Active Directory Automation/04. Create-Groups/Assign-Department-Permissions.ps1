# ==========================================
# NETLAB - FILE SERVER PERMISSION ASSIGNMENT
# ==========================================

$ErrorActionPreference = "Stop"

Import-Module ActiveDirectory -ErrorAction Stop
Import-Module SmbShare -ErrorAction Stop

# 1. Configuration
$Domain = Get-ADDomain
$DomainName = $Domain.NetBIOSName
$RootPath = "F:\DepartmentShares"

if (-not (Test-Path "F:\")) {
    throw "Drive F: is missing. Check your server storage."
}

# 2. Folder-to-group mapping
$Shares = [ordered]@{
    Compliance = "DL_Compliance_Modify"
    Finance    = "DL_Finance_Modify"
    HR         = "DL_HR_Modify"
    IT         = "DL_IT_Modify"
    Marketing  = "DL_Marketing_Modify"
    Sales      = "DL_Sales_Modify"
    General    = "DL_General_Modify"
    Management = "DL_Management_Modify"
}

# 3. Verify required Domain Local groups
foreach ($GroupName in $Shares.Values) {

    $Group = Get-ADGroup -Identity $GroupName -ErrorAction Stop

    if ($Group.GroupScope -ne "DomainLocal" -or
        $Group.GroupCategory -ne "Security") {
        throw "Invalid Domain Local Security Group: $GroupName"
    }
}

# 4. Create root directory
New-Item -Path $RootPath -ItemType Directory -Force |
    Out-Null

# 5. Create or verify folders and existing share paths
foreach ($ShareName in $Shares.Keys) {

    $Path = Join-Path $RootPath $ShareName

    New-Item -Path $Path -ItemType Directory -Force |
        Out-Null

    $ExistingShare = Get-SmbShare `
        -Name $ShareName `
        -ErrorAction SilentlyContinue

    if ($ExistingShare -and
        $ExistingShare.Path.TrimEnd('\') -ine $Path.TrimEnd('\')) {

        throw "Share $ShareName already points to a different folder."
    }
}

# 6. Back up existing permissions
$BackupPath = Join-Path $env:USERPROFILE `
    "Desktop\NETLAB-ACL-Backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"

New-Item -Path $BackupPath -ItemType Directory -Force |
    Out-Null

$ShareBackup = foreach ($ShareName in $Shares.Keys) {

    $ExistingShare = Get-SmbShare `
        -Name $ShareName `
        -ErrorAction SilentlyContinue

    if ($ExistingShare) {

        Get-SmbShareAccess -Name $ShareName |
            Select-Object @{Name="Share";Expression={$ShareName}},
                          AccountName, AccessControlType, AccessRight
    }
}

$ShareBackup | Export-Csv `
    -Path "$BackupPath\SMB-Permissions.csv" `
    -NoTypeInformation

foreach ($ShareName in $Shares.Keys) {

    $Path = Join-Path $RootPath $ShareName

    & icacls.exe $Path /save "$BackupPath\$ShareName.acl" /T /C

    if ($LASTEXITCODE -ne 0) {
        throw "Failed to back up NTFS ACL: $ShareName"
    }
}

Write-Host "Permission backups completed: $BackupPath" `
    -ForegroundColor Green

# 7. Confirm before replacing ACLs
$Confirm = Read-Host "Type APPLY to assign all eight folder permissions"

if ($Confirm -cne "APPLY") {
    Write-Host "Cancelled. No permission changes made." `
        -ForegroundColor Yellow
    return
}

# 8. Set NTFS permissions
function Set-DepartmentNTFS {

    param(
        [string]$Path,
        [string]$GroupName
    )

    # Reset existing child ACLs to inheritable defaults.
    # Existing ACLs were backed up above.
    & icacls.exe $Path /reset /T /C /Q

    if ($LASTEXITCODE -ne 0) {
        throw "NTFS reset failed: $Path"
    }

    $ACL = Get-Acl -LiteralPath $Path

    # Disable inheritance and remove inherited ACEs
    $ACL.SetAccessRuleProtection($true, $false)

    foreach ($Rule in @($ACL.Access)) {
        $ACL.RemoveAccessRuleSpecific($Rule) | Out-Null
    }

    $Inheritance =
        [System.Security.AccessControl.InheritanceFlags]::ContainerInherit -bor
        [System.Security.AccessControl.InheritanceFlags]::ObjectInherit

    $Propagation =
        [System.Security.AccessControl.PropagationFlags]::None

    $Allow =
        [System.Security.AccessControl.AccessControlType]::Allow

    # SYSTEM - Full Control
    $SystemRule = [System.Security.AccessControl.FileSystemAccessRule]::new(
        "NT AUTHORITY\SYSTEM",
        [System.Security.AccessControl.FileSystemRights]::FullControl,
        $Inheritance, $Propagation, $Allow
    )

    # Administrators - Full Control
    $AdminRule = [System.Security.AccessControl.FileSystemAccessRule]::new(
        "BUILTIN\Administrators",
        [System.Security.AccessControl.FileSystemRights]::FullControl,
        $Inheritance, $Propagation, $Allow
    )

    # Domain Local Security Group - Modify
    $GroupRule = [System.Security.AccessControl.FileSystemAccessRule]::new(
        "$DomainName\$GroupName",
        [System.Security.AccessControl.FileSystemRights]::Modify,
        $Inheritance, $Propagation, $Allow
    )

    $ACL.AddAccessRule($SystemRule)
    $ACL.AddAccessRule($AdminRule)
    $ACL.AddAccessRule($GroupRule)

    Set-Acl -LiteralPath $Path -AclObject $ACL -ErrorAction Stop
}

# 9. Configure NTFS and SMB permissions
foreach ($ShareName in $Shares.Keys) {

    $Path = Join-Path $RootPath $ShareName
    $GroupName = $Shares[$ShareName]
    $Trustee = "$DomainName\$GroupName"

    # Assign NTFS permissions
    Set-DepartmentNTFS -Path $Path -GroupName $GroupName

    # Create or normalize SMB share permissions
    $ExistingShare = Get-SmbShare `
        -Name $ShareName `
        -ErrorAction SilentlyContinue

    if ($ExistingShare) {

        $OldEntries = @(
            Get-SmbShareAccess -Name $ShareName
        )

        foreach ($Entry in $OldEntries) {

            Revoke-SmbShareAccess `
                -Name $ShareName `
                -AccountName $Entry.AccountName `
                -Force `
                -ErrorAction Stop
        }
    }

    if (-not $ExistingShare) {

        New-SmbShare `
            -Name $ShareName `
            -Path $Path `
            -FullAccess "BUILTIN\Administrators" `
            -ChangeAccess $Trustee `
            -FolderEnumerationMode AccessBased `
            -Description "NETLAB $ShareName Department Share" `
            -ErrorAction Stop |
            Out-Null
    }
    else {

        Grant-SmbShareAccess `
            -Name $ShareName `
            -AccountName "BUILTIN\Administrators" `
            -AccessRight Full `
            -Force `
            -ErrorAction Stop |
            Out-Null

        Grant-SmbShareAccess `
            -Name $ShareName `
            -AccountName $Trustee `
            -AccessRight Change `
            -Force `
            -ErrorAction Stop |
            Out-Null
    }

    Write-Host "Configured permissions: $ShareName" `
        -ForegroundColor Green
}

# 10. Final verification
Write-Host "`n===== SHARE PERMISSIONS =====" -ForegroundColor Cyan

foreach ($ShareName in $Shares.Keys) {

    Write-Host "`n$ShareName" -ForegroundColor Yellow

    Get-SmbShareAccess -Name $ShareName |
        Format-Table AccountName, AccessRight -AutoSize
}

Write-Host "`nALL EIGHT SHARES CONFIGURED." `
    -ForegroundColor Green
