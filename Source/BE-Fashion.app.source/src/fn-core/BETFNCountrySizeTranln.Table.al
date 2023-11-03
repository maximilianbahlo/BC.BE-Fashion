/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079499 "BET FN Country Size Tranln"
{
    Caption = 'Sizes (Country) Assigned';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            NotBlank = true;
            TableRelation = "BET FN Size Runs Total";
        }
        field(2; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            NotBlank = true;
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = field("Size Run"));
        }
        field(3; "Country Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country Code';
            NotBlank = true;
            TableRelation = "Country/Region".Code where("BET FN Reference Size" = const(true));
        }
        field(4; "Reference Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference Size';
        }
        field(5; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Size Run", Size, "Country Code")
        {
            Clustered = true;
        }
        key(Key2; "Country Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You cannot rename a %1.', Comment = '%1';
    begin
        Error(RenameNotAllowedErr, TableCaption());
    end;
}

