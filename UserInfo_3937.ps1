# 用户信息脚本
# 生成时间: 2025-10-27 17:46:10

$UserInfo = @{
    UserName = 'root'
    UserDomain = 'unknown'
    ComputerName = 'unknown'
    UserPrincipalName = 'N/A'
    HomeDirectory = '/root'
    UserProfile = '/root'
    LogonServer = 'N/A'
    Date = '2025-10-27 17:46:10'
}

Write-Host "用户信息:"
Write-Host "用户名: $UserInfo.UserName"
Write-Host "用户域: $UserInfo.UserDomain"
Write-Host "计算机名: $UserInfo.ComputerName"
Write-Host "主目录: $UserInfo.HomeDirectory"
Write-Host "用户配置文件: $UserInfo.UserProfile"

# 导出用户信息到变量
return $UserInfo
