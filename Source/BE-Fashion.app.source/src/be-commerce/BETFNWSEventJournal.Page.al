/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407568 "BET FN WS Event Journal"
{
    // [be-commerce]
    // BEDAV SF 16.02.16 markierte DS als geprüft setzen

    ApplicationArea = All;
    Caption = 'Webshop Event Journal';
    PageType = List;
    SourceTable = "BET FN WS Event Journal";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Date.';
                }
                field("Event Time"; Rec."Event Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Time.';
                }
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Event Type"; Rec."Event Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Type.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Filter"; Rec.Filter)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filter.';
                }
                field("Error Checked"; Rec."Error Checked")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Checked.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Marked Record set as Checked")
            {
                ApplicationArea = All;
                Caption = 'Marked Record set as Checked';
                Tooltip = 'Marked Record set as Checked';
                Image = Check;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopEventJournal_LT: Record "BET FN WS Event Journal";
                    WebshopMgt_LC: Codeunit "BET FN WS Mgt";
                begin
                    Clear(WebshopMgt_LC);
                    CurrPage.SetSelectionFilter(WebshopEventJournal_LT);
                    WebshopMgt_LC.SetErrorCheckedOnWebshopJournal(WebshopEventJournal_LT, true);
                end;
            }
        }
    }
}

