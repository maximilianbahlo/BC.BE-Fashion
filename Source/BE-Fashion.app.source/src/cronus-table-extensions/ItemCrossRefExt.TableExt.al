tableextension 5407860 "Item Cross Ref. Ext" extends "Item Cross Reference"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    fields
    {
        field(5079200; "Size Run tmp."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run tmp.';
            Description = 'FN';
        }
        field(5079201; "Size tmp."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size tmp.';
            Description = 'FN';
        }
        field(5079202; "Colour tmp."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour tmp.';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
        }
    }
}
