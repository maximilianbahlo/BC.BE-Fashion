namespace BeTerna.Fashion.CRM;

permissionset 5079302 "MAI - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Mailing, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Email Document Entry" = R,
        tabledata "BET FN Type Of Send Document" = R;
}