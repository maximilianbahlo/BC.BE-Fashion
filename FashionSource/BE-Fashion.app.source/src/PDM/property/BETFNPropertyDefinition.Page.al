/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138714 "BET FN Property Definition"
{
    AccessByPermission = tabledata "BET FN Property Definition" = R;
    ApplicationArea = All;
    Caption = 'Property Definitions';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Property Definition";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Property; Rec.Property)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Property Class"; Rec."Property Class")
                {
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

