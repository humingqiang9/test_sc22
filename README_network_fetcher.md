# Dart 网络数据获取器

这个Dart程序演示了如何使用异步函数从网络获取数据并将其保存到随机命名的.dart文件中。

## 功能特性

- 异步获取网络数据
- 生成随机文件名以避免冲突
- 将获取的数据保存到.dart文件中
- 错误处理机制

## 代码结构

- `fetchAndSaveNetworkData(String url, {String? directory})`: 主要的异步函数，用于获取网络数据并保存到文件
- `_generateRandomFileName()`: 生成随机的.dart文件名
- `main()`: 演示函数，展示如何使用上述函数

## 依赖

- `http` 包：用于执行HTTP请求

## 使用方法

运行程序：
```bash
dart run network_data_fetcher.dart
```

程序将：
1. 从指定的URL获取数据
2. 生成一个随机文件名（例如：bpXEozRiVt_data.dart）
3. 将获取的数据保存到该文件中

## 示例输出

```
正在获取网络数据: https://httpbin.org/json
数据已保存到: bpXEozRiVt_data.dart
文件保存成功: bpXEozRiVt_data.dart
文件大小: 429 字节
文件内容预览:
{
  "slideshow": {
    "author": "Yours Truly",
    "date": "date of publication",
    ...
```