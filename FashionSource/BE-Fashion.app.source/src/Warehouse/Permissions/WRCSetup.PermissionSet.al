namespace BeTerna.Fashion.Warehouse;

permissionset 5079495 "WRC - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Deficiency, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = Rimd,
        tabledata "BET FN Deficiency Task" = Rimd,
        tabledata "BET FN Deficiency Tmplt Header" = Rimd,
        tabledata "BET FN Deficiency Tmplt Line" = Rimd;
}