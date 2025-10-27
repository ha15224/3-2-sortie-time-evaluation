jsonText = fileread('fastest.json');

data = jsondecode(jsonText);

for i = 1:length(data)
    if length(data(i).battles) ~= 2
        data(i).time = NaN;
    else
    
    count_shelling = 0;
    
    count_otorp = 0;
    
    count_ctorp = 0;
    
    % count shelling attacks
    for j = [1,2]
        count_shelling = count_shelling + length(data(i).battles(j).data.api_hougeki1.api_cl_list);
    end
    
    % count otorp
    for j = [1,2]
        if isempty(data(i).battles(j).data.api_opening_atack) == 0
            count_otorp = count_otorp + 1;
        end
    end
    
    % count ctorp
    for j = [1,2]
        if data(i).battles(j).data.api_hourai_flag(4) == 1
            count_ctorp = count_ctorp + 1;
        end
    end

    data(i).shell = count_shelling;
    data(i).otorp = count_otorp;
    data(i).ctorp = count_ctorp;
    % fast+ comps
    % data(i).time = 149*0.6 + 145.3*0.4 + 1.7*(count_shelling - 17) + 5.3*(count_ctorp - 1) + 3.5*(count_otorp - 2);
    % fastest comps
    data(i).time = 149*0.0 + 145.3*1.0 + 1.7*(count_shelling - 17) + 5.3*(count_ctorp - 1) + 3.5*(count_otorp - 2);

    % storm formula = 149s storm 2x otorp 17x shelling 1x ctorp 0x chuuha
    % nostorm formula = 147s nostorm 2x otorp 18x shelling 1x ctorp 0x chuuha 
    % equiv to 145.3s 2x otorp 17x shelling 1x ctorp 0x chuuha 
    end
end


nnancount = 0;
timesum = 0;
ctorpsum = 0;
shellingsum = 0;
for i = 1:length(data)
    if isnan(data(i).time)
        %
    else
        timesum = timesum + data(i).time;
        ctorpsum = ctorpsum + data(i).ctorp;
        shellingsum = shellingsum + data(i).shell;
        nnancount = nnancount + 1;
    end
end



runtime_avg = timesum/nnancount
ctorp_avg = ctorpsum/nnancount
shell_avg = shellingsum/nnancount

