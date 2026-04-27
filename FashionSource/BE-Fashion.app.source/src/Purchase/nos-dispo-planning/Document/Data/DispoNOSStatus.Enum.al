namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

enum 5079277 "Dispo NOS Status"
{
    Extensible = true;
    Access = Public;
    Caption = 'Dispo NOS Status';

    value(0; Open)
    {
        Caption = 'Open';
    }
    value(1; Released)
    {
        Caption = 'Released';
    }
    value(2; Closed)
    {
        Caption = 'Closed';
    }
}