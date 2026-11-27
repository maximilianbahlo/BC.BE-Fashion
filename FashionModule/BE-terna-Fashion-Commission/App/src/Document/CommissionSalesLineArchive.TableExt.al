namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Archive;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

tableextension 5595139 CommissionSalesLineArchive extends "Sales Line Archive"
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
            CalcFormula = count(DocumentCommissionLnArch where(Type = const(Sale),
                                                                     "Source Document Type" = field("Document Type"),
                                                                     "Source Document No." = field("Document No."),
                                                                     "Source Document Line No." = field("Line No."),
                                                                     "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                                                                     "Version No." = field("Version No.")));
            Caption = 'No. of Commission Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of commission lines associated with this archived sales line.';
            AllowInCustomizations = AsReadOnly;
        }
    }
    keys
    {
        //TODO: Cannot add this key right now because of multiple table extensions, may be added in the future if possible
        // key("BETFN Key559450"; "BET FN Last Archived Version", "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Order Date", "BET FN Division", "BET FN Order Type Fix", "BET FN Agent No", "BET FN Cancel Date", "BET FN Canceled")
        // {
        //     IncludedFields = "BET FN Amount LCY", "BET FN Canceled Amount LCY", "BET FN Canceled Quantity";
        // }
    }
}