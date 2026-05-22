namespace BeTerna.Fashion.Foundation;

permissionset 5079282 "Foundation - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Foundation, Edit', MaxLength = 30;
    IncludedPermissionSets = "Foundation - View";
    Permissions =
        tabledata "BET FN Advanced Text Mgt Hdr" = RIMD,
        tabledata "BET FN Advanced Text Mgt Ln" = RIMD,
        tabledata "BET FN Control Line" = Rimd,
        tabledata "BET FN Fashion Analy View Ent" = Rimd,
        tabledata "BET FN Fashion Analysis View" = Rimd,
        tabledata "BET FN Fashion Ansis View Txt" = Rimd,
        tabledata "BET FN Fashion Cue" = RIMD,
        tabledata "BET FN User Chart Period Setup" = Rimd;
}