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
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit() then
                            CurrPage.Update();
                    end;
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
            part(Lines_Ctrl; "BET FN Deficiency Tmplt Subp")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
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

