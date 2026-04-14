#!/bin/bash

# 系统内存使用情况检查脚本

echo "=========================================="
echo "       系统内存使用情况报告"
echo "=========================================="
echo ""

# 显示总体内存信息
echo "=== 总体内存信息 ==="
free -h
echo ""

# 显示详细内存信息
echo "=== 详细内存信息 ==="
cat /proc/meminfo | head -20
echo ""

# 计算内存使用百分比
echo "=== 内存使用百分比 ==="
total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
available=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
used=$((total - available))
percent=$(awk "BEGIN {printf \"%.2f\", ($used/$total)*100}")
echo "总内存: $((total/1024)) MB"
echo "已使用: $((used/1024)) MB"
echo "可用内存: $((available/1024)) MB"
echo "使用率: ${percent}%"
echo ""

# 显示占用内存最多的进程
echo "=== 占用内存最多的前10个进程 ==="
ps aux --sort=-%mem | head -11
echo ""

echo "=========================================="
echo "报告生成时间: $(date)"
echo "=========================================="
