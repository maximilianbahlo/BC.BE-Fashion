namespace BeTerna.Fashion.Warehouse;

permissionset 5079495 "WRC - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Deficiency, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Deficiency Task" = RIMD,
        tabledata "BET FN Deficiency Tmplt Header" = RIMD,
        tabledata "BET FN Deficiency Tmplt Line" = RIMD,
        tabledata "BET FN Fashion Setup" = RIMd;
}