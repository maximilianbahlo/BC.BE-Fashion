namespace BeTerna.Fashion.Foundation;

permissionset 5138665 "FN Obsoleted Objects"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Obsoleted Objects Internal', MaxLength = 30;
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN EDI Ptnr ItemHrchy Conv" =,
        tabledata "BET FN EDI Ptnr Prod Gr Conv" =,
        tabledata "BET FN EAN" =,
        tabledata "BET FN Shipping Cost" =,
        tabledata "BET FN Barcode Key EAN" =,
        tabledata "BET FN Feature Data Update Sts" =,
        tabledata "BET FN Feature Key" =;
#pragma warning restore AL0432
}