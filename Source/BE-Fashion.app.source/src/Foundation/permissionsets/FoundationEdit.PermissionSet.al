namespace BeTerna.Fashion.Foundation;

permissionset 5079282 "Foundation - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Foundation, Edit';
    IncludedPermissionSets = "Foundation - View";
    Permissions =
        tabledata "BET FN Fashion Cue" = RIMD,
        tabledata "BET FN Advanced Text Mgt Hdr" = RIMD,
        tabledata "BET FN Advanced Text Mgt Ln" = RIMD,
        tabledata "BET FN Fashion Analy View Ent" = rim,
        tabledata "BET FN Fashion Analysis View" = rim,
        tabledata "BET FN Fashion Ansis View Txt" = rim,
        tabledata "BET FN User Chart Period Setup" = RIMD,
        tabledata "BET FN Control Line" = RIMD;
}