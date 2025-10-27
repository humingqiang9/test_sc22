# humingqiang9-test_sc22

# Perl 日志文件错误统计脚本

## 概述
这是一个用Perl编写的日志文件解析脚本，能够：
- 解析日志文件并统计错误次数
- 识别包含 ERROR、FATAL、EXCEPTION、CRITICAL 等关键词的行
- 将统计结果保存到一个随机命名的.pl文件中

## 文件说明
- `log_parser.pl`: 主解析脚本
- `test.log`: 示例日志文件用于测试
- 随机命名的 `.pl` 文件: 统计结果输出文件

## 使用方法
```bash
perl log_parser.pl [日志文件路径]
```

如果未提供日志文件路径，脚本会提示用户输入。

## 功能特点
- 自动识别多种错误类型
- 生成随机命名的输出文件
- 输出文件包含完整的错误统计和原始错误信息
- 代码符合Perl最佳实践（使用strict和warnings）