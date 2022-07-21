/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407670 "BET FN Sanction Task"
{
    ApplicationArea = All;
    Caption = 'Sanction Task';
    PageType = List;
    SourceTable = "BET FN Sanction Task";
    UsageCategory = Lists;
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - page will be replaced by new table BET FN Deficiency Task';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Base Quantity"; Rec."Base Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Quantity.';
                }
                field("Price (LCY)"; Rec."Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price (LCY).';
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

