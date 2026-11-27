namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Purchases.History;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

tableextension 5595134 CommissionPurchCrMemoLine extends "Purch. Cr. Memo Line"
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
            CalcFormula = count(PostedDocCommissionLine where(Type = const(Purchase),
                                                                    "Posted Document No." = field("Document No."),
                                                                    "Posted Document Line No." = field("Line No.")));
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of commission lines associated with this posted purchase credit memo line.';
            AllowInCustomizations = AsReadOnly;
        }
    }
}
