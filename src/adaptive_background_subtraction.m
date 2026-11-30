function [out, B] = adaptive_background_subtraction(im, B, abs_diff_threshold, alpha_parameter)
% D_t = abs(D_t - B_t) > abs_diff_threshold
% B_{t+1} = alpha * D_t + (1 - alpha) * B_t

abs_diff = abs(double(im) - double(B));
out = abs_diff > abs_diff_threshold;
B = alpha_parameter * im + (1 - alpha_parameter) * B;

end
