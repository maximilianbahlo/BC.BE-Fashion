/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407668 "BET FN Sanction Template Card"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sanction Template Card';
    SourceTable = "BET FN Sanction Template Hdr";
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - page will be replaced by new table BET FN Deficiency Tmplt Card';
    ObsoleteTag = '20.2';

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

