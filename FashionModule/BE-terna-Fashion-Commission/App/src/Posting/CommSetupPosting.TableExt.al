namespace BeTerna.Fashion.Commission.Posting;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Adds the Posting implementation selectors to Commission Setup.
/// </summary>
tableextension 5595067 CommSetupPosting extends CommissionSetup
{
    fields
    {
        field(106; "Sales Entry Poster Type"; Enum CommSalesEntryPosterType)
        {
            Caption = 'Sales Entry Poster Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies which implementation of "I Commission Entry Poster" creates commission entries from posted Sales documents.';
        }
        field(107; "Purchase Entry Poster Type"; Enum CommPurchEntryPosterType)
        {
            Caption = 'Purchase Entry Poster Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies which implementation of "I Commission Entry Poster" creates commission entries from posted Purchase documents.';
        }
    }
}
