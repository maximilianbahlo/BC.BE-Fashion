namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Setup;

tableextension 5595135 CommissionReturnReceiptLine extends "Return Receipt Line"
{
    fields
    {
        field(5595063; "BETFN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            ToolTip = 'Specifies the Commission Code.';
            TableRelation = Commission;
            AllowInCustomizations = AsReadWrite;
        }
    }
}
