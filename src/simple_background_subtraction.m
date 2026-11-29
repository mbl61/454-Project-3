function out = simple_background_subtraction(im, B, abs_diff_threshold)
% Calculate absolute difference between input image and background

abs_diff = abs(double(im) - double(B));
out = abs_diff > abs_diff_threshold;

end