pageextension 5079392 "Purch. Invoice Subform Ext" extends "Purch. Invoice Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("Statistic Colour Code"; "Statistic Colour Code")
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter("Unit Cost (LCY)")
        {
            field("Component Price (LCY)"; "Component Price (LCY)")
            {
            }
            field("Overhead Rate"; "Overhead Rate")
            {
            }
        }

        modify("Qty. to Assign")
        {
            BlankZero = true;
        }
    }

    actions
    {
        addfirst("F&unctions")
        {
            action("Calculate &Invoice Discount")
            {
                Caption = 'Calculate &Invoice Discount';
                Image = CalculateInvoiceDiscount;

                trigger OnAction()
                begin
                    ApproveCalcInvDisc();
                end;
            }
        }

        addlast("Related Information")
        {
            action("Ident Reservation Entries")
            {
                Caption = 'Ident Reservation Entries';
                Image = ReservationLedger;

                trigger OnAction()
                begin
                    ShowIDNREntries();
                end;
            }
            action(DocCommissionLines)
            {
                Caption = 'Commission Lines';
                Image = WageLines;
                RunObject = Page "Document Commission Lines";
                RunPageLink = Type = CONST(Purchase),
                                    "Document Type" = FIELD("Document Type"),
                                    "Document No." = FIELD("Document No."),
                                    "Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }

    var
        DocumentTotals: Codeunit "Document Totals";

    procedure ShowIDNREntries()
    var
        RE_LT: Record "Reservation Entry";
    begin
        RE_LT.SetFilter("Source Type", '= %1', Database::"Purchase Line");
        RE_LT.SetFilter("Source ID", "Document No.");
        RE_LT.SetRange("Source Ref. No.", "Line No.");
        case "Document Type" of
            "Document Type"::Quote:
                RE_LT.SetRange("Reservation Status", RE_LT."Reservation Status"::Prospect);
            "Document Type"::Order:
                RE_LT.SetFilter("Reservation Status", '%1|%2', RE_LT."Reservation Status"::Surplus, RE_LT."Reservation Status"::Reservation);
            "Document Type"::Invoice:
                RE_LT.SetRange("Reservation Status", RE_LT."Reservation Status"::Prospect);
            "Document Type"::"Return Order":
                RE_LT.SetRange("Reservation Status", RE_LT."Reservation Status"::Surplus);
            "Document Type"::"Credit Memo":
                RE_LT.SetRange("Reservation Status", RE_LT."Reservation Status"::Prospect);
        end;
        Page.RunModal(Page::"Ident No. Reservation Entries", RE_LT);
    end;

    // beterna KWE 06.12.19 kopiert, da Originalfunktion LOCAL ist ...
    procedure GetReceipt()
    begin
        Codeunit.Run(Codeunit::"Purch.-Get Receipt", Rec);
        DocumentTotals.PurchaseDocTotalsNotUpToDate();
    end;
    // ... beterna KWE 06.12.19
}
