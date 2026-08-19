namespace BeTerna.Fashion.OLAP;

permissionset 5138634 "OLAP - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OLAP Tool, View', MaxLength = 30;
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Permissions =
        tabledata "BET FN BI Test Tool Parameter" = R,
        tabledata "BET FN BI Test Tool Results" = R,
        tabledata "BET FN OLAP Setup" = R,
        tabledata "BET FN Param Brf Info By Mth" = R,
        tabledata "BET FN Param Chief Exectv Info" = R,
        tabledata "BET FN Param Dly Sales Cmpsn" = R,
        tabledata "BET FN Param Sales Analy Dyn" = R,
        tabledata "BET FN Param Sales Analy Item" = R,
        tabledata "BET FN Param Sales Ord Analy" = R,
        tabledata "BET FN Parameter Brf Info Dyn" = R,
        tabledata "BET FN Parameter Net Sales Dly" = R,
        tabledata "BET FN Parameter Order Analy" = R,
        tabledata "BET FN Parameter Pr Lvl Analy" = R,
        tabledata "BET FN Parameter Short Tm Pft" = R,
        tabledata "BET FN Results Brf Info By Mth" = R,
        tabledata "BET FN Results Brief Info Dyn" = R,
        tabledata "BET FN Results Dly Sales Cmpsn" = R,
        tabledata "BET FN Results Net Sales Daily" = R,
        tabledata "BET FN Results Order Analysis" = R,
        tabledata "BET FN Results Pr Lvl Analy" = R,
        tabledata "BET FN Results Sales Analy Dyn" = R,
        tabledata "BET FN Results Short Term Pft" = R,
        tabledata "BET FN Rslts Chief Exectv Info" = R,
        tabledata "BET FN Rslts Sales Analy Item" = R,
        tabledata "BET FN Rslts Sales Ord Analy" = R;
}