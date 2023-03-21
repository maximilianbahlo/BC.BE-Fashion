table 5079343 "BET FN IN EDI Message Setup"
{
    DataClassification = CustomerContent;
    Caption = 'IN EDI Message Setup';

    fields
    {
        field(1; "IN EDI Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'IN EDI Message Name';
        }

        field(10; "IN EDI Message Implementation"; Enum "BET FN IN EDI Message")
        {
            DataClassification = CustomerContent;
            Caption = 'IN EDI Message Implementation';
        }
    }

    keys
    {
        key(Key1; "IN EDI Message Name")
        {
            Clustered = true;
        }
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

}