namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

tableextension 5595130 CommissionPurchaseLine extends "Purchase Line"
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
        field(5595064; "BETFN No. of Commission Lines"; Integer)
        {
            BlankZero = true;
            CalcFormula = count(DocumentCommissionLine where(Type = const(Purchase),
                                                                  "Source Document Type" = field("Document Type"),
                                                                  "Source Document No." = field("Document No."),
                                                                  "Source Document Line No." = field("Line No.")));
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of commission lines associated with this purchase line.';
            AllowInCustomizations = AsReadOnly;
        }
    }
}
