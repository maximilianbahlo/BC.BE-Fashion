namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Archive;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

tableextension 5595131 CommissionPurchLineArchive extends "Purchase Line Archive"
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
            CalcFormula = count(DocumentCommissionLnArch where(Type = const(Purchase),
                                                                     "Source Document Type" = field("Document Type"),
                                                                     "Source Document No." = field("Document No."),
                                                                     "Source Document Line No." = field("Line No."),
                                                                     "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                                                                     "Version No." = field("Version No.")));
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of commission lines associated with this archived purchase line.';
            AllowInCustomizations = AsReadOnly;
        }
    }
}
