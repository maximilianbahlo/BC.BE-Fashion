namespace BeTerna.Fashion.Warehouse;

permissionset 5079493 "WRC - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Deficiency, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Deficiency Header" = R,
        tabledata "BET FN Deficiency Line" = R,
        tabledata "BET FN Deficiency Task" = R,
        tabledata "BET FN Deficiency Tmplt Header" = R,
        tabledata "BET FN Deficiency Tmplt Line" = R;
}