namespace BeTerna.Fashion.Retail;

permissionset 5079376 "REI - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Restacking Instr., View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Restacking Header" = R,
        tabledata "BET FN Restacking Item Colour" = R,
        tabledata "BET FN Restacking From-Loc." = R,
        tabledata "BET FN Restacking Col. To-Loc." = R,
        tabledata "BET FN Restacking Inbound" = R,
        tabledata "BET FN Restacking Outbound" = R,
        tabledata "BET FN Restacking To-Loc." = R,
        tabledata "BET FN Restacking Scan Request" = R,
        tabledata "BET FN Inventory Rstkg Lns" = R,
        tabledata "BET FN Regd Invt Rstkg Lns" = R;
}