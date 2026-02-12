namespace BeTerna.Fashion.Retail;

permissionset 5079377 "REI - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Restacking Instruction, Edit';
    Permissions =
        tabledata "BET FN Restacking Header" = Rimd,
        tabledata "BET FN Restacking Item Colour" = Rimd,
        tabledata "BET FN Restacking From-Loc." = Rimd,
        tabledata "BET FN Restacking Col. To-Loc." = Rimd,
        tabledata "BET FN Restacking Inbound" = Rimd,
        tabledata "BET FN Restacking Outbound" = Rimd,
        tabledata "BET FN Restacking To-Loc." = Rimd,
        tabledata "BET FN Restacking Scan Request" = Rimd,
        tabledata "BET FN Inventory Rstkg Lns" = Rimd,
        tabledata "BET FN Regd Invt Rstkg Lns" = Rimd,
        tabledata "BET FN Inventory Matrix Rstkg" = Rimd;
}