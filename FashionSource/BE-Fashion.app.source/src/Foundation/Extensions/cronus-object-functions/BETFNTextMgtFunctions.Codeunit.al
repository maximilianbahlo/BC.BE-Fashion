/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079428 "BET FN Text Mgt Functions"
{
    Access = Public;
    Permissions = tabledata "Item" = r;

    /// <summary>
    /// CreateDateFilter_FN.
    /// </summary>
    /// <param name="DateFilterText_P">VAR Text[250].</param>
    procedure CreateDateFilter_FN(var DateFilterText_P: Text[250])
    var
        Item_LT: Record Item;
        FilterTokens_LC: Codeunit "Filter Tokens";
    begin
#pragma warning disable AA0139
        FilterTokens_LC.MakeDateFilter(DateFilterText_P);
#pragma warning restore AA0139
        Item_LT.SetFilter("Date Filter", DateFilterText_P);
        DateFilterText_P := CopyStr(Item_LT.GetFilter("Date Filter"), 1, MaxStrLen(DateFilterText_P));
    end;
}

