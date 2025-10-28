# 错误统计报告
# 生成于: Tue Oct 28 13:05:20 2025

# 总错误数: 5
# 总警告数: 2
# 总严重错误数: 2

# 按类型分类的错误:
# database: 2
# invalid: 1
# timeout: 1
# unknown: 1

# 错误分析函数
sub analyze_errors {
    my ($error_type) = @_;
    my %error_stats = (
        'database' => 2,
        'invalid' => 1,
        'timeout' => 1,
        'unknown' => 1,
    );
    return $error_stats{$error_type};
}
