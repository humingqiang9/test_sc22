# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$userInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = try { (Get-WmiObject -Class Win32_ComputerSystem).UserName } catch { "N/A" }
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
    Date = Get-Date
}

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000).ToString() + ".ps1"

# 创建包含用户信息的脚本内容
$scriptContent = @"
# 用户信息脚本
# 生成时间: $($userInfo.Date)

`$UserInfo = @{
    UserName = '$($userInfo.UserName)'
    UserDomain = '$($userInfo.UserDomain)'
    ComputerName = '$($userInfo.ComputerName)'
    UserPrincipalName = '$($userInfo.UserPrincipalName)'
    HomeDirectory = '$($userInfo.HomeDirectory)'
    UserProfile = '$($userInfo.UserProfile)'
    LogonServer = '$($userInfo.LogonServer)'
    Date = '$($userInfo.Date)'
}

Write-Host "用户信息:"
Write-Host "用户名: `$UserInfo.UserName"
Write-Host "用户域: `$UserInfo.UserDomain"
Write-Host "计算机名: `$UserInfo.ComputerName"
Write-Host "主目录: `$UserInfo.HomeDirectory"
Write-Host "用户配置文件: `$UserInfo.UserProfile"

# 导出用户信息到变量
return `$UserInfo
"@

# 将脚本内容保存到随机命名的.ps1文件中
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "当前用户信息已保存到文件: $randomFileName"
Write-Host "文件位置: $(Get-Location)\$randomFileName"

# 输出获取到的用户信息
Write-Host "`n当前用户信息摘要:"
Write-Host "用户名: $($userInfo.UserName)"
Write-Host "用户域: $($userInfo.UserDomain)"
Write-Host "计算机名: $($userInfo.ComputerName)"