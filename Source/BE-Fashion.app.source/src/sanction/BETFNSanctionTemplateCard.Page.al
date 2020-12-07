/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407668 "BET FN Sanction Template Card"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Sanction Template Card';
    SourceTable = "BET FN Sanction Template Hdr";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit() then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Default Template"; "Default Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Template.';
                }
            }
            part(Lines_Ctrl; "BET FN Sanction Template Subp")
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

