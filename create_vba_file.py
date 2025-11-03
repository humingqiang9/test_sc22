import random
import string
import os

def generate_random_filename(extension=".vba"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(8))  # 8位随机字符
    return random_name + extension

def save_vba_code():
    # 读取VBA代码
    with open('/workspace/vba_code.txt', 'r', encoding='utf-8') as f:
        vba_code = f.read()
    
    # 生成随机文件名
    random_filename = generate_random_filename(".vba")
    file_path = os.path.join('/workspace', random_filename)
    
    # 保存VBA代码到随机命名的文件
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(vba_code)
    
    print(f"VBA代码已保存到: {file_path}")
    return file_path

if __name__ == "__main__":
    save_vba_code()