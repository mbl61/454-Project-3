root = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(root, 'src'));

% change parameters here
abs_diff_threshold = 10;
alpha_parameter = 0.5;
gamma_parameter = 10;

dataset = {'AAnts', 'ADeerBackyard', 'AVirat', 'AShipDeck'};
max_frame_numbers = [325, 901, 708, 368];

for dataset_index = 1:4
    dataset_name = dataset{dataset_index};
    input_dir = fullfile(root, 'DataSets', dataset_name);
    maxframenum = max_frame_numbers(dataset_index);

    fprintf('Running %s.\n', dataset_name);
    proj3main(input_dir, maxframenum, abs_diff_threshold, alpha_parameter, gamma_parameter);
end

fprintf('All datasets completed.\n');
