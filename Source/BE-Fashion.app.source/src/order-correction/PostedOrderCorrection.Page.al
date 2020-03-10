page 5232570 "Posted Order Correction"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    Caption = 'Posted Order Correction';
    DeleteAllowed = true;
    Editable = false;
    PageType = Document;
    SourceTable = "Post. Order Correction Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                }
                field(Type; Type)
                {
                }
                field(Description; Description)
                {
                }
                field("Cancel Reason Code"; "Cancel Reason Code")
                {
                }
                field("New Shipment Date"; "New Shipment Date")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Customer Filter"; "Customer Filter")
                {
                }
                field("Shipment Date Filter"; "Shipment Date Filter")
                {
                }
                field("Order Season"; "Order Season")
                {
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                }
                field("From Order No."; "From Order No.")
                {
                }
                field("To Order No."; "To Order No.")
                {
                }
                field("Location Filter"; "Location Filter")
                {
                }
                field("Agent Filter"; "Agent Filter")
                {
                }
                field("By Substitute Save Price/Disc"; "By Substitute Save Price/Disc")
                {
                }
            }
            part(DocLines; "Posted Order Correction Subf.")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            action("E&ntries")
            {
                Caption = 'E&ntries';
                Image = Entries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Order Correction Entries";
                RunPageLink = "Posted Corr. Document No." = FIELD("No.");
                RunPageView = SORTING("Posted Corr. Document No.", "Posted Corr. Document Line No.");
            }
        }
        area(processing)
        {
            // action("&Print")
            // {
            //     Caption = '&Print';
            //     Ellipsis = true;
            //     Image = Print;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     Visible = false;

            //     trigger OnAction()
            //     begin
            //         // beterna CLI 21.10.19...
            //         // SetRecFilter;
            //         // Report.Run(Report::Report5079262, true, true, Rec);
            //         // Reset();
            //         // ...beterna CLI 21.10.19
            //     end;
            // }
        }
    }
}

