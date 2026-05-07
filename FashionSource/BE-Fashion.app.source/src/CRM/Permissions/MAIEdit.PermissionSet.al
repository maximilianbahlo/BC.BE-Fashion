namespace BeTerna.Fashion.CRM;

permissionset 5079303 "MAI - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Mailing, Edit', MaxLength = 30;
    IncludedPermissionSets = "MAI - View";
    Permissions =
        tabledata "BET FN Email Document Entry" = Rimd;
}