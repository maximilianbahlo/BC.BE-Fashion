namespace BeTerna.Fashion.Sales;

permissionset 5079461 "PPP - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Picking Proposal, Edit';
    IncludedPermissionSets = "PPP - View";
    Permissions =
        tabledata "BET FN Picking Proposal Header" = RIMD,
        tabledata "BET FN Picking Proposal Line" = RIMD,
        tabledata "BET FN Picking Proposal Agg" = RIMD,
        tabledata "BET FN Picking Proposal Presel" = RIMD,
        tabledata "BET FN Picking Prpsl Pres Fltr" = RIMD,
        tabledata "BET FN Pickg Prpsl Item Presel" = RIMD,
        tabledata "BET FN Pickg Prpsl Presel Dtl" = RIMD,
        tabledata "BET FN Picking Prpsl Ln Arch" = Rimd;
}