namespace BeTerna.Fashion.Commission.Posting;

enum 5595086 CommPurchEntryPosterType implements ICommissionEntryPoster
{
    Extensible = true;
    Access = Public;
    Caption = 'Commission Purchase Entry Poster Type';

    DefaultImplementation = ICommissionEntryPoster = PurchCommEntryPosterDef;
    UnknownValueImplementation = ICommissionEntryPoster = PurchCommEntryPosterDef;

    value(0; "Purchase Default")
    {
        Caption = 'Purchase Default';
        Implementation = ICommissionEntryPoster = PurchCommEntryPosterDef;
    }
}