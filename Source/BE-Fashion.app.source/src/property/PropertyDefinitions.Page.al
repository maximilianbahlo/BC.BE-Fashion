page 5138714 "Property Definitions"
{
    Caption = 'Property Definitions';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Property Definitions";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Property; Property)
                {
                }
                field(Description; Description)
                {
                }
                field(Type; Type)
                {
                }
                field("Property Class"; "Property Class")
                {
                }
            }
        }
        area(factboxes)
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

