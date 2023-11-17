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
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Property; Rec.Property)
                {
                    ToolTip = 'Specifies the Property.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Property Class"; Rec."Property Class")
                {
                    ToolTip = 'Specifies the Property Class.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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

