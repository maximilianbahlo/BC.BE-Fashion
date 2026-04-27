namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

enum 5079283 "Dispo NOS Period Type"
{
    Extensible = true;
    Access = Public;
    Caption = 'Dispo NOS Period Type';

    value(0; Month)
    {
        Caption = 'Month';
    }
    value(1; Decade)
    {
        Caption = 'Decade';
    }
    value(2; Week)
    {
        Caption = 'Week';
    }
}