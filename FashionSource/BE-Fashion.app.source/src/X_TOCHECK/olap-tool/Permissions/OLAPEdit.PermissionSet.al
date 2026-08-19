namespace BeTerna.Fashion.OLAP;

permissionset 5138635 "OLAP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OLAP Tool, Edit', MaxLength = 30;
    IncludedPermissionSets = "OLAP - View";
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Permissions =
        tabledata "BET FN BI Test Tool Parameter" = RIMD,
        tabledata "BET FN BI Test Tool Results" = RIMD,
        tabledata "BET FN Param Brf Info By Mth" = RIMD,
        tabledata "BET FN Param Chief Exectv Info" = RIMD,
        tabledata "BET FN Param Dly Sales Cmpsn" = RIMD,
        tabledata "BET FN Param Sales Analy Dyn" = RIMD,
        tabledata "BET FN Param Sales Analy Item" = RIMD,
        tabledata "BET FN Param Sales Ord Analy" = RIMD,
        tabledata "BET FN Parameter Brf Info Dyn" = RIMD,
        tabledata "BET FN Parameter Net Sales Dly" = RIMD,
        tabledata "BET FN Parameter Order Analy" = RIMD,
        tabledata "BET FN Parameter Pr Lvl Analy" = RIMD,
        tabledata "BET FN Parameter Short Tm Pft" = RIMD,
        tabledata "BET FN Results Brf Info By Mth" = RIMD,
        tabledata "BET FN Results Brief Info Dyn" = RIMD,
        tabledata "BET FN Results Dly Sales Cmpsn" = RIMD,
        tabledata "BET FN Results Net Sales Daily" = RIMD,
        tabledata "BET FN Results Order Analysis" = RIMD,
        tabledata "BET FN Results Pr Lvl Analy" = RIMD,
        tabledata "BET FN Results Sales Analy Dyn" = RIMD,
        tabledata "BET FN Results Short Term Pft" = RIMD,
        tabledata "BET FN Rslts Chief Exectv Info" = RIMD,
        tabledata "BET FN Rslts Sales Analy Item" = RIMD,
        tabledata "BET FN Rslts Sales Ord Analy" = RIMD;
}