/// <summary>
/// [cronus-table-extensions]
/// Identification Numbers Type for Item classification
/// </summary>
enum 5079383 "BET FN Identification Nos Type"
{
    Extensible = true;
    Caption = 'Ident Numbers Type';
    Access = Public;

    value(0; Default)
    {
        Caption = 'Default';
    }
    value(1; "Single Ident")
    {
        Caption = 'Single Ident';
    }
    value(2; "Group Ident")
    {
        Caption = 'Group Ident';
    }
    value(3; GTIN)
    {
        Caption = 'GTIN', Locked = true;
    }
}
