function result = calculate_mean(data)
% CALCULATE_MEAN computes the mean of the input data
% Input: data - array of numbers
% Output: result - mean value of the data

    if isempty(data)
        error('Input data cannot be empty');
    end
    
    result = sum(data(:)) / numel(data);
end