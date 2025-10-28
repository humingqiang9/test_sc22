#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 初始化计数器
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my %error_types = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误、警告和严重错误
    if ($line =~ /error/i) {
        $error_count++;
        # 提取错误类型
        if ($line =~ /error[:\s-]+(\w+)/i) {
            my $error_type = lc($1);
            $error_types{$error_type}++;
        } else {
            $error_types{'unknown'}++;
        }
    }
    
    if ($line =~ /warning/i) {
        $warning_count++;
    }
    
    if ($line =~ /critical|fatal/i) {
        $critical_count++;
    }
}

close($fh);

# 生成随机文件名
my $random_name = generate_random_filename();

# 打开输出文件
open(my $out_fh, '>', $random_name) or die "无法创建输出文件 '$random_name': $!";

# 写入统计结果
print $out_fh "# 错误统计报告\n";
print $out_fh "# 生成于: " . localtime() . "\n";
print $out_fh "\n";
print $out_fh "# 总错误数: $error_count\n";
print $out_fh "# 总警告数: $warning_count\n";
print $out_fh "# 总严重错误数: $critical_count\n";
print $out_fh "\n";
print $out_fh "# 按类型分类的错误:\n";

# 按类型输出错误统计
foreach my $type (sort keys %error_types) {
    print $out_fh "# $type: $error_types{$type}\n";
}

# 添加一个简单的分析函数
print $out_fh "\n# 错误分析函数\n";
print $out_fh "sub analyze_errors {\n";
print $out_fh "    my (\$error_type) = \@_;\n";
print $out_fh "    my \%error_stats = (\n";
foreach my $type (sort keys %error_types) {
    print $out_fh "        '$type' => $error_types{$type},\n";
}
print $out_fh "    );\n";
print $out_fh "    return \$error_stats{\$error_type};\n";
print $out_fh "}\n";

close($out_fh);

print "错误统计已保存到文件: $random_name\n";
print "总错误数: $error_count\n";
print "总警告数: $warning_count\n";
print "总严重错误数: $critical_count\n";

# 生成随机文件名的函数
sub generate_random_filename {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}