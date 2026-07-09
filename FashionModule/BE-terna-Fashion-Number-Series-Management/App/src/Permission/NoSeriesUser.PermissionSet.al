namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;

permissionset 5594893 "NoSeries - User"
{
    Caption = 'No. Series User', MaxLength = 30;
    Access = Public;
    Permissions =
        table "No. Series" = X,
        tabledata "No. Series" = R,
        table "No. Series Admin. Black List" = X,
        tabledata "No. Series Admin. Black List" = R,
        table "No. Series Administration" = X,
        tabledata "No. Series Administration" = R,
        table "No. Series Line" = X,
        tabledata "No. Series Line" = R,
        codeunit "No Series Admin Actions" = X,
        codeunit "No Series Admin Event Bridge" = X,
        codeunit "No Series Admin Error Helper" = X,
        codeunit "No Series Admin Initialization" = X,
        codeunit "No Series Admin Management" = X,
        codeunit "No Series Admin Metadata Mgt" = X,
        codeunit "No Series Admin Nos Builder" = X,
        codeunit "No Series Admin Processing" = X,
        page "Company View" = X,
        page "No. Series Admin. Black List" = X,
        page "No. Series Administrations" = X;
}
