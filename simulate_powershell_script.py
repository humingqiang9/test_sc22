import os
import random
from datetime import datetime

def simulate_powershell_user_info():
    """
    模拟PowerShell脚本的功能，获取当前用户信息并保存到随机命名的.ps1文件中
    """
    
    # 模拟PowerShell环境变量
    user_info = {
        'UserName': os.environ.get('USER', os.environ.get('USERNAME', 'unknown')),
        'UserDomain': os.environ.get('USERDOMAIN', 'unknown'),
        'ComputerName': os.environ.get('HOSTNAME', 'unknown'),
        'UserPrincipalName': 'N/A',
        'HomeDirectory': os.environ.get('HOME', '/home'),
        'UserProfile': os.environ.get('HOME', '/home'),
        'LogonServer': os.environ.get('LOGONSERVER', 'N/A'),
        'Date': datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    }
    
    # 生成随机文件名
    random_file_name = f"UserInfo_{random.randint(0, 9999)}.ps1"
    
    # 创建包含用户信息的脚本内容
    script_content = f"""# 用户信息脚本
# 生成时间: {user_info['Date']}

$UserInfo = @{{
    UserName = '{user_info['UserName']}'
    UserDomain = '{user_info['UserDomain']}'
    ComputerName = '{user_info['ComputerName']}'
    UserPrincipalName = '{user_info['UserPrincipalName']}'
    HomeDirectory = '{user_info['HomeDirectory']}'
    UserProfile = '{user_info['UserProfile']}'
    LogonServer = '{user_info['LogonServer']}'
    Date = '{user_info['Date']}'
}}

Write-Host "用户信息:"
Write-Host "用户名: $UserInfo.UserName"
Write-Host "用户域: $UserInfo.UserDomain"
Write-Host "计算机名: $UserInfo.ComputerName"
Write-Host "主目录: $UserInfo.HomeDirectory"
Write-Host "用户配置文件: $UserInfo.UserProfile"

# 导出用户信息到变量
return $UserInfo
"""
    
    # 将脚本内容保存到随机命名的.ps1文件中
    with open(random_file_name, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"当前用户信息已保存到文件: {random_file_name}")
    print(f"文件位置: {os.getcwd()}/{random_file_name}")
    
    # 输出获取到的用户信息
    print("\n当前用户信息摘要:")
    print(f"用户名: {user_info['UserName']}")
    print(f"用户域: {user_info['UserDomain']}")
    print(f"计算机名: {user_info['ComputerName']}")
    
    return random_file_name

if __name__ == "__main__":
    simulate_powershell_user_info()