namespace BeTerna.Fashion.Commission.Document;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Adds the Document implementation selectors to Commission Setup.
/// </summary>
tableextension 5595066 CommSetupDocument extends CommissionSetup
{
    fields
    {
        field(101; "Sales Line Mgr Type"; Enum CommissionSalesLineMgrType)
        {
            Caption = 'Sales Line Mgr Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies which implementation of "I Commission Line Mgr" manages commission lines for Sales documents.';
        }
        field(102; "Purchase Line Mgr Type"; Enum CommissionPurchLineMgrType)
        {
            Caption = 'Purchase Line Mgr Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies which implementation of "I Commission Line Mgr" manages commission lines for Purchase documents.';
        }
    }
}
