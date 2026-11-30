function [out, B] = simple_frame_differencing(im, B, abs_diff_threshold)
% D_t = abs(D_t - D_{t-1}) > abs_diff_threshold

abs_diff = abs(double(im) - double(B));
out = abs_diff > abs_diff_threshold;
B = im;

end
