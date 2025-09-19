namespace BeTerna.Fashion.Warehouse;

permissionset 5079495 "WRC - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Deficiency, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD,
        tabledata "BET FN Deficiency Task" = RIMD,
        tabledata "BET FN Deficiency Tmplt Header" = RIMD,
        tabledata "BET FN Deficiency Tmplt Line" = RIMD;
}