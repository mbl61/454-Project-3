function [outputArg1,outputArg2] = proj3main(dirstring, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter)
% dirstring = directory where numbered input image files are read from
% maxframenum = integer which is the frame number of the last image file in the sequence
% abs_diff_threshold = number between 0 and 255 responsible for converting absolute intensity difference values
% alpha_parameter = floating point number between 0 and 1 used in adaptive background subtraction algorithm
% gamma_parameter = number between 0 and 255 used in the pseudocode for persistent frame differencing

% generate output directory
[~, dirname, ~] = fileparts(regexprep(dirstring, '[\\/]+$', ''));
output_dir = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'output', dirname);
mkdir(output_dir);

% initialize 4 backgrounds
B1 = imread(sprintf('%s/f%04d.jpg', dirstring, 1));
B2 = imread(sprintf('%s/f%04d.jpg', dirstring, 1));
B3 = imread(sprintf('%s/f%04d.jpg', dirstring, 1));
B4 = imread(sprintf('%s/f%04d.jpg', dirstring, 1));

B1 = grayscale(B1);
B2 = grayscale(B2);
B3 = grayscale(B3);
B4 = grayscale(B4);
H = zeros(size(B1)); % history for persistent frame differencing

for i = 1:maxframenum
    % load image
    im = imread(sprintf('%s/f%04d.jpg', dirstring, i));
    gray_im = grayscale(im);
    
    % Simple Background Subtraction

    D1 = simple_background_subtraction(gray_im, B1, abs_diff_threshold);

    % Simple Frame Differencing

    [D2, B2] = simple_frame_differencing(gray_im, B2, abs_diff_threshold);

    % Adaptive Background Subtraction

    [D3, B3] = adaptive_background_subtraction(gray_im, B3, abs_diff_threshold, alpha_parameter);

    % Persistent Frame Differencing

    [D4, B4, H] = persistent_frame_differencing(gray_im, B4, H, abs_diff_threshold, gamma_parameter);

    % output
    outimg = [D1, D2; D3, D4];
    imwrite(outimg, sprintf('%s/out%04d.jpg', output_dir, i));
end

end