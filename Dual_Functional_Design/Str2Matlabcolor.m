function  RGB2MatlabColor  = Str2Matlabcolor(str)
clist    = '0123456789ABCDEF';
nums     = zeros(1, 6);
for i = 1:6
    nums(i) = find(str(i + 1) == clist);
end
rgb = zeros(1, 3);
for i = 1:3
    rgb(i) = 16 * (nums(2*i-1) - 1) + (nums(2*i) - 1);
end
RGB2MatlabColor = round(100 * rgb/255) / 100;
end