namespace BeTerna.Fashion.Sales;

permissionset 5079460 "PPP - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Picking Proposal, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Picking Prpsl Bat Setup" = R,
        tabledata "BET FN Picking Proposal Header" = R,
        tabledata "BET FN Picking Proposal Line" = R,
        tabledata "BET FN Picking Proposal Agg" = R,
        tabledata "BET FN Picking Proposal Presel" = R,
        tabledata "BET FN Picking Prpsl Pres Fltr" = R,
        tabledata "BET FN Pickg Prpsl Item Presel" = R,
        tabledata "BET FN Pickg Prpsl Presel Dtl" = R,
        tabledata "BET FN Picking Prpsl Ln Arch" = R;
}