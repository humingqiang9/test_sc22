import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchNetworkDataAndSave(String url) async {
  try {
    // 获取网络数据
    print('正在获取网络数据...');
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      print('成功获取数据，状态码: ${response.statusCode}');
      
      // 生成随机文件名
      String randomFileName = generateRandomFileName();
      String filePath = '/workspace/$randomFileName.dart';
      
      // 将数据保存到随机命名的.dart文件中
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到文件: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名的辅助函数
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  StringBuffer stringBuffer = StringBuffer();
  for (int i = 0; i < 10; i++) {
    stringBuffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return stringBuffer.toString();
}

/// 主函数演示用法
void main() async {
  // 示例：获取一个公开API的数据
  String apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String savedFilePath = await fetchNetworkDataAndSave(apiUrl);
    print('文件保存成功: $savedFilePath');
    
    // 读取并显示保存的文件内容（验证）
    File savedFile = File(savedFilePath);
    String content = await savedFile.readAsString();
    print('保存的文件内容:');
    print(content);
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}