/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079204 "BET FN Order Type"
{
    // beterna SFI 09.07.18 Feld 5 "Check Season Colours" hinzugefügt

    Caption = 'Order Type';
    DrillDownPageID = "BET FN Order Types";
    LookupPageID = "BET FN Order Types";
    DataClassification = CustomerContent;

    fields
    {
        field(1; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(2; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(3; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Check Availability"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Availability';
        }
        field(5; "Check Season Colours"; Boolean)
        {

            Caption = 'Check Season Colours';
            DataClassification = CustomerContent;
            Description = 'Fashion beterna SFI 09.07.18';

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                if "Check Season Colours" then
                    FashionSetup_LT.TestField("Use Colour Seasons");
            end;
        }
    }

    keys
    {
        key(Key1; Type, "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

