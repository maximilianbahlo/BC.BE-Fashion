/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594096 "BET FN Deficiency Tmplt List"
{
    ApplicationArea = All;
    Caption = 'Deficiency Templates';
    CardPageID = "BET FN Deficiency Tmplt Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Deficiency Tmplt Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Default Template"; Rec."Default Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Template.';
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

