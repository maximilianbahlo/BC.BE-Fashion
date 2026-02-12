namespace BeTerna.Fashion.Consignment;

permissionset 5079242 "FN Consi - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'BE-terna Fashion Cosignment, View';
    Permissions =
        tabledata "BET FN Cons. Cleanup Entry" = R,
        tabledata "BET FN Consignment Invoice Ent" = R,
        tabledata "BET FN Vendor Consgt Condition" = R;
}