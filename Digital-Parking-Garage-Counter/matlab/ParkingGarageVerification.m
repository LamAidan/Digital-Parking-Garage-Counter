
clear;
clc;
close all;

capacity = 9;
count = 0;

actions = [
    "RESET"
    "EXIT"
    "ENTER"
    "ENTER"
    "ENTER"
    "EXIT"
    "ENTER"
    "ENTER"
    "ENTER"
    "ENTER"
    "ENTER"
    "ENTER"
    "ENTER"
    "ENTER"
    "EXIT"
    "BOTH"
    "RESET"
    "EXIT"
];

expected = [
    0
    0
    1
    2
    3
    2
    3
    4
    5
    6
    7
    8
    9
    9
    8
    8
    0
    0
];

occupied = zeros(length(actions),1);
remaining = zeros(length(actions),1);
full = zeros(length(actions),1);
available = zeros(length(actions),1);
result = strings(length(actions),1);

for i = 1:length(actions)

    switch actions(i)

        case "RESET"
            count = 0;

        case "ENTER"
            if count < capacity
                count = count + 1;
            end

        case "EXIT"
            if count > 0
                count = count - 1;
            end

        case "BOTH"
            count = count;

    end

    occupied(i) = count;
    remaining(i) = capacity - count;
    full(i) = (count == capacity);
    available(i) = (count < capacity);

    if occupied(i) == expected(i) && ...
       remaining(i) == capacity - expected(i) && ...
       full(i) == (expected(i) == capacity) && ...
       available(i) == (expected(i) < capacity)

        result(i) = "PASS";

    else

        result(i) = "FAIL";

    end

end

results = table( ...
    (1:length(actions))', ...
    actions, expected, occupied, ...
    remaining, full, available, result, ...
    'VariableNames', ...
    {'Step','Action','Expected','Actual', ...
     'Remaining','Full','Available','Result'});

disp(results);

fprintf('\nTotal Tests: %d\n', length(actions));
fprintf('Passed: %d\n', sum(result == "PASS"));
fprintf('Failed: %d\n', sum(result == "FAIL"));

if all(result == "PASS")
    disp('ALL MATLAB VERIFICATION TESTS PASSED');
else
    disp('MATLAB VERIFICATION FAILED');
end

figure('Color', 'w', ...
       'Position', [100 100 1100 650]);

h1 = stairs(1:length(actions), occupied, ...
    'Color', [0 0.4470 0.7410], ...
    'LineWidth', 2.5);

hold on;

h2 = plot(1:length(actions), expected, ...
    'ro', ...
    'MarkerSize', 8, ...
    'LineWidth', 1.5);

h3 = stairs(1:length(actions), remaining, ...
    'Color', [0.1 0.6 0.2], ...
    'LineWidth', 2.5);

h4 = yline(capacity, 'k--', ...
    'Maximum Capacity', ...
    'LineWidth', 1.5);

h4.LabelHorizontalAlignment = 'left';
h4.LabelVerticalAlignment = 'top';

xlabel('Simulation Step', ...
    'FontSize', 12, ...
    'Color', 'k');

ylabel('Number of Parking Spaces', ...
    'FontSize', 12, ...
    'Color', 'k');

title('Parking Garage MATLAB Verification', ...
    'FontSize', 16, ...
    'FontWeight', 'bold', ...
    'Color', 'k');

legend([h1 h2 h3], ...
    {'Actual Occupancy', ...
     'Expected Occupancy', ...
     'Remaining Spaces'}, ...
    'Location', 'southoutside', ...
    'Orientation', 'horizontal', ...
    'Color', 'w', ...
    'TextColor', 'k', ...
    'EdgeColor', 'k', ...
    'FontSize', 11);

ylim([0 10]);
xlim([0.5 length(actions) + 0.5]);

xticks(1:length(actions));
yticks(0:10);

set(gca, ...
    'Color', 'w', ...
    'XColor', 'k', ...
    'YColor', 'k', ...
    'GridColor', 'k', ...
    'GridAlpha', 0.15, ...
    'FontSize', 11, ...
    'LineWidth', 1);

grid on;
box on;

exportgraphics(gcf, ...
    'ParkingGarageVerification.png', ...
    'Resolution', 300);