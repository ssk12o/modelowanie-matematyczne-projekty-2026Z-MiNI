function [] = showSpeedsParam()
    clc;
    close all;
    clearvars;

    car = "04";

    fprintf("pokazuje wartości bez spline");
    plotSpeeds(car, false);
    input("");

    fprintf("pokazuje wartości z spline");

    paramsm = [0.9, 0.5, 0.3, 0.1, 0.01];

    for k = 1:length(paramsm)
        close all;
        fprintf("auto vs %d", paramsm(k));
        plotSpeeds(car, false);
        plotSpeeds("04", true, paramsm(k));
        input("");
    end
    %
    % fprintf("auto:");
    % plotSpeeds("04", true)
    % input("")
    %
    % fprintf("0.9");
    % plotSpeeds("04", true, 0.9)
    % input("")
    %
    % fprintf("0.3:");
    % plotSpeeds("04", true, 0.3)
    % input("")
    %
    % fprintf("0.1:");
    % plotSpeeds("04", true, 0.1)
    % input("")
    %
    % fprintf("0.01:");
    % plotSpeeds("04", true, 0.01)
    % input("")
end
