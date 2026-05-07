namespace BeTerna.Fashion.Retail;

permissionset 5079377 "REI - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Restacking Instr., Edit', MaxLength = 30;
    Permissions =
        tabledata "BET FN Restacking Header" = RIMD,
        tabledata "BET FN Restacking Item Colour" = RIMD,
        tabledata "BET FN Restacking From-Loc." = RIMD,
        tabledata "BET FN Restacking Col. To-Loc." = RIMD,
        tabledata "BET FN Restacking Inbound" = RIMD,
        tabledata "BET FN Restacking Outbound" = RIMD,
        tabledata "BET FN Restacking To-Loc." = RIMD,
        tabledata "BET FN Restacking Scan Request" = RiMD,
        tabledata "BET FN Inventory Rstkg Lns" = RIMD,
        tabledata "BET FN Regd Invt Rstkg Lns" = Rimd,
        tabledata "BET FN Inventory Matrix Rstkg" = RIMD;
}