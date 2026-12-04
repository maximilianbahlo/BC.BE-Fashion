namespace BeTerna.Fashion.CRM;

permissionset 5581099 "Salut Info - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'Salutation Info, Edit', MaxLength = 30;
    IncludedPermissionSets = "Salut Info - View";
    Permissions =
        tabledata "Title" = RIMD,
        tabledata "Salutation Assigned" = RIMD;
}