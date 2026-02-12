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
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
            ToolTip = 'Specifies the Type.';
        }
        field(2; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(3; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Check Availability"; Boolean)
        {
            Caption = 'Check Availability';
            ToolTip = 'Specifies if the item availability will be for sales orders with this order type.';
        }
        field(5; "Check Season Colours"; Boolean)
        {
            Caption = 'Check Season Colours';
            ToolTip = 'Specifies if Season Colours are checked.';
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
            begin
                FashionSetup_LT.Get();
                if "Check Season Colours" then
                    if not FashionSetup_LT."Use Colour Seasons" then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Use Colour Seasons"));
            end;
        }
        field(6; "Deactivate Component Providing"; Boolean)
        {
            Caption = 'Deactivate Component Providing';
            ToolTip = 'Specifies if component providing is deactivated for this order type.';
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

