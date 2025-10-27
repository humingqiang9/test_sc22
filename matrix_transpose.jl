# Julia代码：创建矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix' (矩阵的共轭转置) 或 transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个随机矩阵作为示例
random_matrix = rand(1:10, 3, 4)  # 创建一个3x4的随机整数矩阵，数值范围1-10
println("\n随机矩阵:")
display(random_matrix)

# 对随机矩阵进行转置
random_transposed = transpose(random_matrix)
println("\n随机矩阵的转置:")
display(random_transposed)