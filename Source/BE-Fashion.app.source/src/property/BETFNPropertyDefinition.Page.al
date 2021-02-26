/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138714 "BET FN Property Definition"
{
    ApplicationArea = All;
    Caption = 'Property Definitions';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Property Definition";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Property; Rec.Property)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Property.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Property Class"; Rec."Property Class")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Property Class.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

