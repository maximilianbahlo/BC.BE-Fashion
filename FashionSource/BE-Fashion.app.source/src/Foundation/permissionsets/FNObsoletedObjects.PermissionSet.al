namespace BeTerna.Fashion.Foundation;

permissionset 5138665 "FN Obsoleted Objects"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Obsoleted Objects Internal', MaxLength = 30;
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN BE Warehouse Cue" =,
        tabledata "BET FN Commission Line" =,
        tabledata "BET FN EAN" =,
        tabledata "BET FN EDI Ptnr ItemHrchy Conv" =,
        tabledata "BET FN EDI Ptnr Prod Gr Conv" =,
        tabledata "BET FN Item Inventory Built" =,
        tabledata "BET FN OUT RECADV Line" =,
        tabledata "BET FN RECADV Diff IN Qty Cse" =,
        tabledata "BET FN RECADV Diff IN Qty Rsn" =,
        tabledata "BET FN RECADV Diff IN Qty Typ" =,
        tabledata "BET FN Sales Line Matrix" =,
        tabledata "BET FN Shipping Cost" =,
        tabledata "BET FN Standard Unit Cost" =,
        tabledata "BET FN Temporary Dim Mgt Buf" =,
        tabledata "BET FN Transfer Order Stats" =,
        tabledata "BET FN Transport Medium" =,
        tabledata "BET FN Barcode Key EAN" =;
#pragma warning restore AL0432
}