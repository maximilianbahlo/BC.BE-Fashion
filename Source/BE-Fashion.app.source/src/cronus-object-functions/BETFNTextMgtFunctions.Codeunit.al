/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079428 "BET FN Text Mgt Functions"
{


    procedure CreateDateFilter_FN(var DateFilterText_P: Text[250])
    var
        Item_LT: Record Item;
        FilterTokens_LC: Codeunit "Filter Tokens";
    begin
        // beterna CLI 11.03.19
        FilterTokens_LC.MakeDateFilter(DateFilterText_P);
        Item_LT.SetFilter("Date Filter", DateFilterText_P);
        DateFilterText_P := Item_LT.GetFilter("Date Filter");
    end;
}

