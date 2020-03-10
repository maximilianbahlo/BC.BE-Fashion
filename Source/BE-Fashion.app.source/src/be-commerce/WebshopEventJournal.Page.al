page 5407568 "Webshop Event Journal"
{
    // BE.Commerce
    // BEDAV SF 16.02.16 markierte DS als geprüft setzen

    Caption = 'Webshop Event Journal';
    PageType = List;
    SourceTable = "Webshop Event Journal";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Event No."; "Event No.")
                {
                }
                field("Event Date"; "Event Date")
                {
                }
                field("Event Time"; "Event Time")
                {
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Event Type"; "Event Type")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Filter"; Filter)
                {
                }
                field("Error Checked"; "Error Checked")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Links)
            {
                Visible = false;
            }
            systempart(Control5079201; Notes)
            {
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
                Caption = 'Marked Record set as Checked';
                Image = Check;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopEventJournal_LT: Record "Webshop Event Journal";
                    WebshopMgt_LC: Codeunit "Webshop Mgt.";
                begin
                    Clear(WebshopMgt_LC);
                    CurrPage.SetSelectionFilter(WebshopEventJournal_LT);
                    WebshopMgt_LC.SetErrorCheckedOnWebshopJournal(WebshopEventJournal_LT, true);
                end;
            }
        }
    }
}

