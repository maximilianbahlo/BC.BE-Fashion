namespace BeTerna.Fashion.Commission.Posting;

enum 5595085 CommSalesEntryPosterType implements ICommissionEntryPoster
{
    Extensible = true;
    Access = Public;
    Caption = 'Commission Sales Entry Poster Type';

    DefaultImplementation = ICommissionEntryPoster = SalesCommEntryPosterDef;
    UnknownValueImplementation = ICommissionEntryPoster = SalesCommEntryPosterDef;

    value(0; "Sales Default")
    {
        Caption = 'Sales Default';
        Implementation = ICommissionEntryPoster = SalesCommEntryPosterDef;
    }
}