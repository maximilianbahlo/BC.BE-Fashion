/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079392 "BET FN Purchase Inv Subp Ext" extends "Purch. Invoice Subform"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Statistic Colour Code.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
            }
        }

        addafter("Unit Cost (LCY)")
        {
            field("BET FN Component Price LCY"; Rec."BET FN Component Price LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Component Price (LCY).';
            }
            field("BET FN Overhead Rate"; Rec."Overhead Rate")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Overhead Rate.';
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
            action("BET FN Calculate &Invoice Discount")
            {
                ApplicationArea = All;
                Caption = 'Calculate Invoice Discount';
                ToolTip = 'Calculate Invoice Discount';
                Image = CalculateInvoiceDiscount;

                trigger OnAction()
                begin
                    ApproveCalcInvDisc();
                end;
            }
        }

        addlast("Related Information")
        {
            action("BET FN Identification Reservation Entries")
            {
                ApplicationArea = All;
                Caption = 'Ident Reservation Entries';
                ToolTip = 'Ident Reservation Entries';
                Image = ReservationLedger;

                trigger OnAction()
                begin
                    BETFNShowIDNREntries();
                end;
            }
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = WageLines;
                RunObject = page "BET FN Document Commission Lns";
                RunPageLink = Type = const(Purchase),
                                    "Document Type" = field("Document Type"),
                                    "Document No." = field("Document No."),
                                    "Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }

    /// <summary>
    /// BETFNShowIDNREntries.
    /// </summary>
    procedure BETFNShowIDNREntries()
    var
        RE_LT: Record "Reservation Entry";
    begin
        RE_LT.SetFilter("Source Type", '= %1', Database::"Purchase Line");
        RE_LT.SetFilter("Source ID", Rec."Document No.");
        RE_LT.SetRange("Source Ref. No.", Rec."Line No.");
        case Rec."Document Type" of
            Rec."Document Type"::Quote:
                RE_LT.SetRange("Reservation Status", RE_LT."Reservation Status"::Prospect);
            Rec."Document Type"::Order:
                RE_LT.SetFilter("Reservation Status", '%1|%2', RE_LT."Reservation Status"::Surplus, RE_LT."Reservation Status"::Reservation);
            Rec."Document Type"::Invoice:
                RE_LT.SetRange("Reservation Status", RE_LT."Reservation Status"::Prospect);
            Rec."Document Type"::"Return Order":
                RE_LT.SetRange("Reservation Status", RE_LT."Reservation Status"::Surplus);
            Rec."Document Type"::"Credit Memo":
                RE_LT.SetRange("Reservation Status", RE_LT."Reservation Status"::Prospect);
        end;
        Page.RunModal(Page::"BET FN ID No Reserv Entrs", RE_LT);
    end;
}
