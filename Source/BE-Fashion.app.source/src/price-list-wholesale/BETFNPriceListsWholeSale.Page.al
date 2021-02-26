/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
page 5079399 "BET FN Price Lists Whole Sale"
{
    ApplicationArea = All;
    Caption = 'Price Lists Whole Sale';
    CardPageID = "BET FN Price List Whole Sale";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price List Whole Sale";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Price List Code"; Rec."Price List Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price List Code.';
                }
                field(Collection; Rec.Collection)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection.';
                }
                field("Price Group"; Rec."Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

