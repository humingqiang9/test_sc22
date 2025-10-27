#!/usr/bin/perl
# 错误统计结果
# 生成时间: Mon Oct 27 15:58:37 2025

my $total_errors = 5;
my @error_messages = (
    "2023-10-01 10:01:00 ERROR Database connection failed",
    "2023-10-01 10:04:00 ERROR Failed to process request",
    "2023-10-01 10:06:00 CRITICAL Server shutdown initiated",
    "2023-10-01 10:07:00 FATAL System crash",
    "2023-10-01 10:09:00 EXCEPTION Unhandled exception occurred",
);

# 输出统计结果
print "日志文件中发现 $total_errors 个错误\n";
foreach my $msg (@error_messages) {
    print "错误: $msg\n";
}
