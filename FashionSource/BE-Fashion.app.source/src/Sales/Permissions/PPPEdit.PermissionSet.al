namespace BeTerna.Fashion.Sales;

permissionset 5079461 "PPP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Picking Proposal, Edit', MaxLength = 30;
    IncludedPermissionSets = "PPP - View";
    Permissions =
        tabledata "BET FN Picking Proposal Header" = RIMD,
        tabledata "BET FN Picking Proposal Line" = RiMd,
        tabledata "BET FN Picking Proposal Agg" = RiMd,
        tabledata "BET FN Picking Proposal Presel" = RiMd,
        tabledata "BET FN Picking Prpsl Pres Fltr" = RIMD,
        tabledata "BET FN Pickg Prpsl Item Presel" = RIMD,
        tabledata "BET FN Pickg Prpsl Presel Dtl" = RiMd,
        tabledata "BET FN Picking Prpsl Ln Arch" = Rimd;
}