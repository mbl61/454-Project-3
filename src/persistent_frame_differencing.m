function [out, B, H] = persistent_frame_differencing(im, B, H, abs_diff_threshold, gamma_parameter)
% D_t = abs(D_t - B_t) > abs_diff_threshold
% H_{t} (x, y) = 255 if D_t = 1 otherwise max{H_{t-1} (x, y) - gamma_parameter, 0}

abs_diff = abs(double(im) - double(B));
out = abs_diff > abs_diff_threshold;
B = im;

H = max(H - gamma_parameter, 0);
H(out) = 255;
out = H / 255;

end
