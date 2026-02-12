namespace BeTerna.Fashion.Planning;

permissionset 5079419 "Gen-Plan - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General Planning, Edit';
    IncludedPermissionSets = "Gen-Plan - View";
    Permissions =
        tabledata "BET FN Fashion Statistic Entry" = Rimd,
        tabledata "BET FN OTB Statistic Line" = Rimd,
        tabledata "BET FN Planning Document" = Rimd,
        tabledata "BET FN Planning Document D Ref" = Rimd,
        tabledata "BET FN Planning Document Level" = Rimd,
        tabledata "BET FN Planning Doc Lvl Buf" = Rimd,
        tabledata "BET FN Planning Entry (DWH)" = Rimd,
        tabledata "BET FN Planning Value Cube" = Rimd,
        tabledata "BET FN Planning Statistic" = Rimd,
        tabledata "BET FN Planning Export Fld Ref" = Rimd,
        tabledata "BET FN Planning View" = Rimd,
        tabledata "BET FN Purchase Statistic Ent" = Rimd,
        tabledata "BET FN Reference Value Cube" = Rimd,
        tabledata "BET FN Plan. Dim. Assign." = Rimd;
}