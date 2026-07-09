namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;

permissionset 5594894 "NoSeries - Admin"
{
    Access = Public;
    Caption = 'No. Series Admin', MaxLength = 30;
    IncludedPermissionSets = "NoSeries - User";
    Permissions =
        table "No. Series" = X,
        tabledata "No. Series" = RIMD,
        table "No. Series Admin. Black List" = X,
        tabledata "No. Series Admin. Black List" = RIMD,
        table "No. Series Administration" = X,
        tabledata "No. Series Administration" = RIMD,
        table "No. Series Line" = X,
        tabledata "No. Series Line" = RIMD,
        page "No. Series Admin. Black List" = X,
        page "No. Series Administrations" = X;
}
