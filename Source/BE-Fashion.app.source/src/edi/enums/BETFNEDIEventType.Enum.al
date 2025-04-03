enum 5079338 "BET FN EDI Event Type"
{
    Caption = 'BET FN EDI Event Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Import")
    {
        Caption = 'Import';
    }
    value(2; "Export")
    {
        Caption = 'Export';
    }
}