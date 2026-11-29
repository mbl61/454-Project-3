function [outputArg1,outputArg2] = proj3main(dirstring, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter)
% dirstring = directory where numbered input image files are read from
% maxframenum = integer which is the frame number of the last image file in the sequence
% abs_diff_threshold = number between 0 and 255 responsible for converting absolute intensity difference values
% alpha_parameter = floating point number between 0 and 1 used in adaptive background subtraction algorithm
% gamma_parameter = number between 0 and 255 used in the pseudocode for persistent frame differencing


for i = 1:maxframenum
    % load image
    im = imread(sprintf('%s/f%04d.jpg', dirstring, i));
    gray_im = grayscale(im);
    
    % Simple Background Subtraction

    % Simple Frame Differencing

    % Adaptive Background Subtraction

    % Persistent Frame Differencing

    % output

end

end