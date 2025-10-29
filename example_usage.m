% 示例：使用 solve_linear_system 函数求解线性方程组

% 示例1: 2x2线性方程组
% 2x + y = 7
% x - y = 2
A1 = [2, 1; 1, -1];
b1 = [7; 2];
fprintf('示例1:\n');
fprintf('系数矩阵 A = \n');
disp(A1);
fprintf('常数向量 b = \n');
disp(b1);
x1 = jkl92mnp45(A1, b1);
fprintf('解向量 x = \n');
disp(x1);

% 验证解
fprintf('验证 A*x = \n');
disp(A1 * x1);
fprintf('原向量 b = \n');
disp(b1);
fprintf('\n');

% 示例2: 3x3线性方程组
% x + 2y + 3z = 9
% 2x - y + z = 8
% 3x - z = 3
A2 = [1, 2, 3; 2, -1, 1; 3, 0, -1];
b2 = [9; 8; 3];
fprintf('示例2:\n');
fprintf('系数矩阵 A = \n');
disp(A2);
fprintf('常数向量 b = \n');
disp(b2);
x2 = jkl92mnp45(A2, b2);
fprintf('解向量 x = \n');
disp(x2);

% 验证解
fprintf('验证 A*x = \n');
disp(A2 * x2);
fprintf('原向量 b = \n');
disp(b2);