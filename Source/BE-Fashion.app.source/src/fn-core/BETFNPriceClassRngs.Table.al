/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079240 "BET FN Price Class Rngs"
{
    Caption = 'Price Class Ranges';
    DataCaptionFields = "Price Class Code";
    DrillDownPageID = "BET FN Price Class Rngs";
    LookupPageID = "BET FN Price Class Rngs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Price Class Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Class Code';
            TableRelation = "BET FN Price Classification";
        }
        field(2; "Area"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Area';
        }
        field(3; "From Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'From Price';
        }
        field(4; "To Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'To Price';
        }
        field(5; "Price Class Sign"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Price Class Sign';
            OptionCaption = 'low,middle,high,exclusive';
            OptionMembers = low,middle,high,exclusive;
            ObsoleteState = Pending;
            ObsoleteReason = 'v20 #18474 field wil be replaced by new field Price Class Range Sign';
            ObsoleteTag = '20.2';
        }
        field(6; "Price Class Range Sign"; Enum "BET FN Price Class Rngs Sign")
        {
            DataClassification = CustomerContent;
            Caption = 'Price Class Sign';
        }
    }

    keys
    {
        key(Key1; "Price Class Code", "Area")
        {
            Clustered = true;
        }
        key(Key2; "Price Class Sign")
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'v20 #18474 field wil be replaced by new field Price Class Range Sign';
            ObsoleteTag = '20.2';
        }
        key(Key3; "Price Class Range Sign")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

