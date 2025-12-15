namespace BeTerna.Fashion.OLAP;

permissionset 5138635 "OLAP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OLAP Tool, Edit';
    IncludedPermissionSets = "OLAP - View";
    Permissions =
        tabledata "BET FN BI Test Tool Parameter" = Rimd,
        tabledata "BET FN BI Test Tool Results" = Rimd,
        tabledata "BET FN Param Brf Info By Mth" = Rimd,
        tabledata "BET FN Param Chief Exectv Info" = Rimd,
        tabledata "BET FN Param Dly Sales Cmpsn" = Rimd,
        tabledata "BET FN Parameter Brf Info Dyn" = Rimd,
        tabledata "BET FN Parameter Net Sales Dly" = Rimd,
        tabledata "BET FN Param Sales Analy Dyn" = Rimd,
        tabledata "BET FN Param Sales Analy Item" = Rimd,
        tabledata "BET FN Param Sales Ord Analy" = Rimd,
        tabledata "BET FN Parameter Order Analy" = Rimd,
        tabledata "BET FN Parameter Pr Lvl Analy" = Rimd,
        tabledata "BET FN Parameter Short Tm Pft" = Rimd,
        tabledata "BET FN Results Brf Info By Mth" = Rimd,
        tabledata "BET FN Results Brief Info Dyn" = Rimd,
        tabledata "BET FN Results Dly Sales Cmpsn" = Rimd,
        tabledata "BET FN Results Net Sales Daily" = Rimd,
        tabledata "BET FN Results Order Analysis" = Rimd,
        tabledata "BET FN Results Pr Lvl Analy" = Rimd,
        tabledata "BET FN Results Sales Analy Dyn" = Rimd,
        tabledata "BET FN Results Short Term Pft" = Rimd,
        tabledata "BET FN Rslts Chief Exectv Info" = Rimd,
        tabledata "BET FN Rslts Sales Analy Item" = Rimd,
        tabledata "BET FN Rslts Sales Ord Analy" = Rimd;
}