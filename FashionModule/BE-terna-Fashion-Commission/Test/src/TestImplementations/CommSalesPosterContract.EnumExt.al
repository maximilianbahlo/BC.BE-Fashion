namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Posting;

enumextension 91034 "Comm Sales Poster Contract" extends CommSalesEntryPosterType
{
    value(101; "Test Contract")
    {
        Caption = 'Test Contract';
        Implementation = ICommissionEntryPoster = "Comm Contract Entry Poster";
    }
}