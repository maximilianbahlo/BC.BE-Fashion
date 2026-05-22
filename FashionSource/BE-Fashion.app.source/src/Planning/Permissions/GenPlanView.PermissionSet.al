namespace BeTerna.Fashion.Planning;

permissionset 5079417 "Gen-Plan - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General Planning, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Statistic Entry" = R,
        tabledata "BET FN OTB Statistic Line" = R,
        tabledata "BET FN Plan. Dim. Assign." = R,
        tabledata "BET FN Planning Doc Lvl Buf" = R,
        tabledata "BET FN Planning Document" = R,
        tabledata "BET FN Planning Document D Ref" = R,
        tabledata "BET FN Planning Document Level" = R,
        tabledata "BET FN Planning Entry (DWH)" = R,
        tabledata "BET FN Planning Export Fld Ref" = R,
        tabledata "BET FN Planning Setup" = R,
        tabledata "BET FN Planning Statistic" = R,
        tabledata "BET FN Planning Value Cube" = R,
        tabledata "BET FN Planning View" = R,
        tabledata "BET FN Purchase Statistic Ent" = R,
        tabledata "BET FN Reference Value Cube" = R;
}