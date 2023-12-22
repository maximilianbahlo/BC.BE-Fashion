/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079204 "BET FN Order Type"
{
    Caption = 'Order Type';
    DrillDownPageId = "BET FN Order Types";
    LookupPageId = "BET FN Order Types";
    DataClassification = CustomerContent;

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(2; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(3; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(4; "Check Availability"; Boolean)
        {
            Caption = 'Check Availability';
        }
        field(5; "Check Season Colours"; Boolean)
        {
            Caption = 'Check Season Colours';
            Description = 'Fashion beterna SFI 09.07.18';

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
            begin
                FashionSetup_LT.Get();
                if "Check Season Colours" then
                    if not FashionSetup_LT."Use Colour Seasons" then
                        BETFNHelpersSetup.TestFashionSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Use Colour Seasons"));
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

