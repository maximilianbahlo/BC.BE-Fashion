/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594093 "BET FN Deficiency Tmplt Card"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Deficiency Template Card';
    SourceTable = "BET FN Deficiency Tmplt Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;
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
            part(Lines_Ctrl; "BET FN Deficiency Tmplt Subp")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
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

