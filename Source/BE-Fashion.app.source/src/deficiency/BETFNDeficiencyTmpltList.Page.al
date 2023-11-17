/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594096 "BET FN Deficiency Tmplt List"
{
    ApplicationArea = All;
    Caption = 'Deficiency Templates';
    CardPageId = "BET FN Deficiency Tmplt Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Deficiency Tmplt Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Default Template"; Rec."Default Template")
                {
                    ToolTip = 'Specifies the Default Template.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

