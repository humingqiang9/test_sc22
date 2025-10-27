function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: A (系数矩阵) 和 b (常数向量)');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为奇异矩阵
    if rank(A) < min(m, n)
        warning('系数矩阵A可能是奇异的，解可能不存在或不唯一');
    end
    
    % 使用左除运算符求解线性方程组
    solution = A \ b;
    
    % 验证解的正确性
    residual = A * solution - b;
    if norm(residual) > 1e-10
        warning('解的精度可能较低，残差为: %e', norm(residual));
    end
end

% 示例用法
% A = [2, 1, -1; -3, -1, 2; -2, 1, 2];
% b = [8; -11; -3];
% x = solve_linear_system(A, b);
% fprintf('解为: [%.2f, %.2f, %.2f]\n', x(1), x(2), x(3));