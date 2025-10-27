#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志文件解析脚本
# 功能：解析日志文件并统计错误次数，将结果保存到随机命名的.pl文件中

sub parse_log_file {
    my ($log_file) = @_;
    my $error_count = 0;
    my @error_lines = ();
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return (0, []);
    }
    
    # 打开并读取日志文件
    open my $fh, '<', $log_file or die "无法打开文件 '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 检查是否包含错误关键词（例如 ERROR, FATAL, EXCEPTION）
        if ($line =~ /\b(ERROR|FATAL|EXCEPTION|CRITICAL)\b/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close $fh;
    
    return ($error_count, \@error_lines);
}

sub generate_random_filename {
    my $prefix = shift || 'result';
    my $suffix = shift || 'pl';
    
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    
    for (1..8) {
        $random_string .= $chars[rand @chars];
    }
    
    return "${prefix}_${random_string}.${suffix}";
}

sub save_results {
    my ($error_count, $error_lines_ref, $output_file) = @_;
    
    open my $fh, '>', $output_file or die "无法创建文件 '$output_file': $!";
    
    print $fh "#!/usr/bin/perl\n";
    print $fh "# 错误统计结果\n";
    print $fh "# 生成时间: " . localtime() . "\n\n";
    print $fh "my \$total_errors = $error_count;\n";
    print $fh "my \@error_messages = (\n";
    
    foreach my $error (@$error_lines_ref) {
        # 转义引号
        $error =~ s/"/\\"/g;
        print $fh "    \"$error\",\n";
    }
    
    print $fh ");\n\n";
    print $fh "# 输出统计结果\n";
    print $fh "print \"日志文件中发现 \$total_errors 个错误\\n\";\n";
    print $fh "foreach my \$msg (\@error_messages) {\n";
    print $fh "    print \"错误: \$msg\\n\";\n";
    print $fh "}\n";
    
    close $fh;
    
    print "结果已保存到: $output_file\n";
}

# 主程序
sub main {
    print "Perl 日志文件错误统计脚本\n";
    print "=========================\n";
    
    # 如果没有提供参数，则提示用户输入日志文件路径
    my $log_file = $ARGV[0];
    unless ($log_file) {
        print "请输入要解析的日志文件路径: ";
        chomp($log_file = <STDIN>);
    }
    
    print "正在解析日志文件: $log_file\n";
    
    # 解析日志文件
    my ($error_count, $error_lines) = parse_log_file($log_file);
    
    print "总共发现 $error_count 个错误\n";
    
    # 生成随机文件名
    my $output_file = generate_random_filename("error_stats", "pl");
    
    # 保存结果
    save_results($error_count, $error_lines, $output_file);
    
    print "处理完成！\n";
}

# 运行主程序
main();