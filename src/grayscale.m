function output_img = grayscale(img)
% Convert the input image to grayscale using weighted sum

r = img(:,:,1);
g = img(:,:,2);
b = img(:,:,3);

output_img = 0.2989 * r + 0.5870 * g + 0.1140 * b;

end
