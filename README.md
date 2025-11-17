# C++ 模板交换函数

这个项目包含一个通用的C++模板函数，用于交换两个变量的值，并将结果保存到随机命名的文件中。

## 功能特点

- `swapValues<T>()`: 通用模板函数，可交换任何类型的两个变量
- `generateRandomFilename()`: 生成随机文件名
- `saveSwapResult<T>()`: 交换变量值并将结果保存到随机命名的文件中
- `saveCurrentValues<T>()`: 保存当前值到随机命名的文件中（不交换）

## 文件说明

- `swap_template.cpp`: 主程序文件，包含所有功能实现
- 生成的随机命名文件（如 `swap_result_XXXXX.txt`）: 存储交换结果

## 使用示例

程序演示了对整数、浮点数和字符串的交换操作，并将结果保存到不同扩展名的文件中。

## 编译和运行

```bash
g++ -o swap_template swap_template.cpp
./swap_template
```