/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5232570 "BET FN Posted Order Correction"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Posted Order Correction';
    DeleteAllowed = true;
    Editable = false;
    PageType = Document;
    SourceTable = "BET FN Posting Order Cor Hdr";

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
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Cancel Reason Code"; "Cancel Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason Code.';
                }
                field("New Shipment Date"; "New Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Shipment Date.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Customer Filter"; "Customer Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Filter.';
                }
                field("Shipment Date Filter"; "Shipment Date Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date Filter.';
                }
                field("Order Season"; "Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("From Order No."; "From Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From Order No.';
                }
                field("To Order No."; "To Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the To Order No.';
                }
                field("Location Filter"; "Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                }
                field("Agent Filter"; "Agent Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Filter.';
                }
                field("By Substitute Save Price/Disc"; "By Substitute Save Price/Disc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the By Substitute Save Price/Disc.';
                }
            }
            part(DocLines; "BET FN Posted Order Cor Subp")
            {
                ApplicationArea = All;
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
        area(navigation)
        {
            action("E&ntries")
            {
                ApplicationArea = All;
                Caption = 'E&ntries';
                Tooltip = 'E&ntries';
                Image = Entries;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "BET FN Order Correction Entrs";
                RunPageLink = "Posted Corr. Document No." = FIELD("No.");
                RunPageView = SORTING("Posted Corr. Document No.", "Posted Corr. Document Line No.");
            }
        }
        area(processing)
        {
            // action("&Print")
            // {
            //    ApplicationArea = All;
            //     Caption = '&Print';
            //     Tooltip = '&Print';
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

