namespace BeTerna.Fashion.Planning;

permissionset 5079419 "Gen-Plan - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN General Planning, Edit';
    IncludedPermissionSets = "Gen-Plan - View";
    Permissions =
        tabledata "BET FN Fashion Statistic Entry" = RIMD,
        tabledata "BET FN OTB Statistic Line" = RIMD,
        tabledata "BET FN Planning Document" = RIMD,
        tabledata "BET FN Planning Document D Ref" = RIMD,
        tabledata "BET FN Planning Document Level" = RIMD,
        tabledata "BET FN Planning Doc Lvl Buf" = RIMD,
        tabledata "BET FN Planning Entry (DWH)" = RIMD,
        tabledata "BET FN Planning Value Cube" = RIMD,
        tabledata "BET FN Planning Statistic" = RIMD,
        tabledata "BET FN Planning Export Fld Ref" = RIMD,
        tabledata "BET FN Planning View" = RIMD,
        tabledata "BET FN Purchase Statistic Ent" = RIMD,
        tabledata "BET FN Reference Value Cube" = RIMD,
        tabledata "BET FN Plan. Dim. Assign." = RIMD;
}