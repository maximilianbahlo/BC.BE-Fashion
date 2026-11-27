namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Posting;

enumextension 91035 "Comm Purch Poster Contract" extends CommPurchEntryPosterType
{
    value(101; "Test Contract")
    {
        Caption = 'Test Contract';
        Implementation = ICommissionEntryPoster = "Comm Contract Entry Poster";
    }
}