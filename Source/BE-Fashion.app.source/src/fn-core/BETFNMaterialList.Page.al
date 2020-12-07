/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138712 "BET FN Material List"
{
    ApplicationArea = All;
    Caption = 'Material List';
    CardPageID = "BET FN Material Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Material";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Nos. Description Lines"; "Nos. Description Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No of Description Lines.';
                    DrillDown = false;
                }
                field("Class of Material"; "Class of Material")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class of Material.';
                }
                field("Ingredient Content"; "Ingredient Content")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ingredient Content.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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

