namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Adds the Settlement implementation selectors to Commission Setup.
/// </summary>
tableextension 5595068 CommSetupSettlement extends CommissionSetup
{
    fields
    {
        field(108; "Sales Document Mgr Type"; Enum CommSalesDocumentMgrType)
        {
            Caption = 'Sales Document Mgr Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies which implementation of "I Commission Document Mgr" creates and manages Sales commission documents.';
        }
        field(109; "Purchase Document Mgr Type"; Enum CommPurchDocumentMgrType)
        {
            Caption = 'Purchase Document Mgr Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies which implementation of "I Commission Document Mgr" creates and manages Purchase commission documents.';
        }
    }
}
