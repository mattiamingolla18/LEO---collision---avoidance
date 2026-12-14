function [table_filtered] = filterSocrates(file_csv, norad, output_file)
    T=readtable(file_csv);
    m=T.NORAD_CAT_ID_1==norad | T.NORAD_CAT_ID_2==norad;
    table_filtered=T(m,:);
    writetable(table_filtered, output_file);
end


