/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5232570 "BET FN Posted Order Correction"
{
    Caption = 'Posted Order Correction';
    DeleteAllowed = true;
    Editable = false;
    PageType = Document;
    SourceTable = "BET FN Posting Order Cor Hdr";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Customer Filter"; Rec."Customer Filter")
                {
                }
                field("Shipment Date Filter"; Rec."Shipment Date Filter")
                {
                }
                field("Order Season"; Rec."Order Season")
                {
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("From Order No."; Rec."From Order No.")
                {
                }
                field("To Order No."; Rec."To Order No.")
                {
                }
                field("Location Filter"; Rec."Location Filter")
                {
                }
                field("Agent Filter"; Rec."Agent Filter")
                {
                }
                field("By Substitute Save Price/Disc"; Rec."By Substitute Save Price/Disc")
                {
                }
            }
            part(DocLines; "BET FN Posted Order Cor Subp")
            {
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
        area(Navigation)
        {
            action("E&ntries")
            {
                Caption = 'Entries';
                ToolTip = 'Entries';
                Image = Entries;
                RunObject = page "BET FN Order Correction Entrs";
                RunPageLink = "Posted Corr. Document No." = field("No.");
                RunPageView = sorting("Posted Corr. Document No.", "Posted Corr. Document Line No.");
            }
        }
        area(Processing)
        {
            // action("&Print")
            // {
            //    ApplicationArea = All;
            //     Caption = 'Print';
            //     ToolTip = 'Print';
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("E&ntries_Promoted"; "E&ntries")
                {
                }
            }
        }
    }
}

