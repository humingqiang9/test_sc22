import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    print('正在获取网络数据: $url');
    
    // 设置请求头
    final headers = {
      'User-Agent': 'Dart Network Data Fetcher 1.0',
      'Accept': 'application/json, text/plain, */*',
    };
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = directory != null 
          ? '$directory/$randomFileName' 
          : randomFileName;
      
      // 将数据写入文件
      await File(filePath).writeAsString(response.body);
      
      print('数据已保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 主函数 - 演示如何使用
void main() async {
  try {
    // 示例：获取HTTPBin API的数据（更可靠）
    String url = 'https://httpbin.org/json';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    
    print('文件保存成功: $savedFilePath');
    
    // 验证文件是否创建成功
    File file = File(savedFilePath);
    if (await file.exists()) {
      print('文件大小: ${await file.length()} 字节');
      print('文件内容预览:');
      String content = await file.readAsString();
      print(content.length > 200 ? '${content.substring(0, 200)}...' : content);
    }
  } catch (e) {
    print('主函数执行出错: $e');
  }
}