namespace BeTerna.Fashion.CRM;

using Microsoft.CRM.Setup;

permissionset 5581098 "Salut Info - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'Salutation Info, View', MaxLength = 30;
    Permissions =
        tabledata "Title" = R,
        tabledata "Salutation Assigned" = R,
        table "Title" = X,
        table "Salutation Assigned" = X,
        page "Titles" = X,
        page "Salutation Assigned" = X;
}