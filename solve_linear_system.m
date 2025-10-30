function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   info - 求解信息结构体，包含解的状态

    % 检查输入参数
    if nargin < 2
        error('需要提供系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 初始化信息结构体
    info = struct();
    info.status = 'success';
    info.method = '';
    info.condition_number = 0;
    
    % 检查矩阵是否为方阵
    if m ~= n
        % 非方阵情况：使用最小二乘解
        info.status = 'least_squares';
        info.method = 'Least Squares';
        x = A \ b;
        info.residual_norm = norm(A*x - b);
    else
        % 方阵情况：检查矩阵的条件数
        cond_num = cond(A);
        info.condition_number = cond_num;
        
        % 如果条件数过大，警告矩阵可能是病态的
        if cond_num > 1e12
            warning('系数矩阵可能病态，解可能不准确');
            info.status = 'ill_conditioned';
        end
        
        % 使用MATLAB内置的反斜杠运算符求解
        x = A \ b;
        
        % 验证解的正确性
        residual = A * x - b;
        info.residual_norm = norm(residual);
        
        % 如果残差过大，标记为数值不稳定
        if info.residual_norm > 1e-6
            info.status = 'numerically_unstable';
        end
    end
    
    % 如果是奇异矩阵，尝试使用伪逆
    if rcond(A) < eps
        info.status = 'singular_or_close';
        info.method = 'Pseudoinverse';
        x = pinv(A) * b;
        info.residual_norm = norm(A*x - b);
    end
end

% 示例用法
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 一般方阵
    fprintf('\n示例1: 一般方程组\n');
    A1 = [2, 1, 1; 1, 3, 2; 1, 0, 0];
    b1 = [4; 5; 1];
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('A = \n');
    disp(A1);
    fprintf('b = \n');
    disp(b1);
    fprintf('解 x = \n');
    disp(x1);
    fprintf('残差范数: %.2e\n', info1.residual_norm);
    
    % 示例2: 超定方程组（方程数多于未知数）
    fprintf('\n示例2: 超定方程组（最小二乘解）\n');
    A2 = [1, 1; 2, 1; 1, 2];
    b2 = [1; 3; 2];
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('A = \n');
    disp(A2);
    fprintf('b = \n');
    disp(b2);
    fprintf('解 x = \n');
    disp(x2);
    fprintf('残差范数: %.2e\n', info2.residual_norm);
    
    % 示例3: 病态矩阵
    fprintf('\n示例3: 病态矩阵\n');
    A3 = [1, 2; 2, 4.0000000001];
    b3 = [3; 6];
    [x3, info3] = solve_linear_system(A3, b3);
    fprintf('A = \n');
    disp(A3);
    fprintf('b = \n');
    disp(b3);
    fprintf('解 x = \n');
    disp(x3);
    fprintf('条件数: %.2e\n', info3.condition_number);
    fprintf('残差范数: %.2e\n', info3.residual_norm);
end