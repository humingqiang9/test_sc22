import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步函数：从网络获取数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HTTP客户端
    HttpClient client = HttpClient();
    
    // 发起GET请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    // 关闭客户端
    client.close();
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 示例用法
void main() async {
  try {
    // 示例：获取JSONPlaceholder的用户数据
    String fileName = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/users');
    print('完成！数据已保存到文件: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}