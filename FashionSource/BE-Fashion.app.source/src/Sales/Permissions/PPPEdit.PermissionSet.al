namespace BeTerna.Fashion.Sales;

permissionset 5079461 "PPP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Picking Proposal, Edit';
    IncludedPermissionSets = "PPP - View";
    Permissions =
        tabledata "BET FN Picking Proposal Header" = Rimd,
        tabledata "BET FN Picking Proposal Line" = Rimd,
        tabledata "BET FN Picking Proposal Agg" = Rimd,
        tabledata "BET FN Picking Proposal Presel" = Rimd,
        tabledata "BET FN Picking Prpsl Pres Fltr" = Rimd,
        tabledata "BET FN Pickg Prpsl Item Presel" = Rimd,
        tabledata "BET FN Pickg Prpsl Presel Dtl" = Rimd,
        tabledata "BET FN Picking Prpsl Ln Arch" = Rimd;
}