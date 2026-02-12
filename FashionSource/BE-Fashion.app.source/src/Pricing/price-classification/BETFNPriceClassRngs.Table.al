/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079240 "BET FN Price Class Rngs"
{
    Caption = 'Price Class Ranges';
    DataCaptionFields = "Price Class Code";
    DrillDownPageId = "BET FN Price Class Rngs";
    LookupPageId = "BET FN Price Class Rngs";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Price Class Code"; Code[10])
        {
            Caption = 'Price Class Code';
            TableRelation = "BET FN Price Classification";
            ToolTip = 'Specifies the Price Class Code.';
        }
        field(2; "Area"; Integer)
        {
            Caption = 'Area';
            ToolTip = 'Specifies the Area.';
        }
        field(3; "From Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'From Price';
            ToolTip = 'Specifies the start of the price range.';
        }
        field(4; "To Price"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'To Price';
            ToolTip = 'Specifies the end of the price range.';
        }
        field(5; "Price Class Sign"; Option)
        {
            Caption = 'Price Class Sign';
            OptionCaption = 'low,middle,high,exclusive';
            OptionMembers = low,middle,high,exclusive;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
        field(6; "Price Class Range Sign"; Enum "BET FN Price Class Rngs Sign")
        {
            Caption = 'Price Class Sign';
            ToolTip = 'Specifies the Price Class Sign.';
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
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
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

