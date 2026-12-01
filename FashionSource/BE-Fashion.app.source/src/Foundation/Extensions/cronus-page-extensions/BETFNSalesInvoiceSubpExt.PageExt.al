/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407899 "BET FN Sales Invoice Subp Ext" extends "Sales Invoice Subform"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
            }
        }

        addafter("Return Reason Code")
        {
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast("F&unctions")
        {
            action("BET FN Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                ToolTip = 'Matrix Input';
                Image = CalculateLines;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    SalesLineFunctions_LC.BETFNCallSalesLineMatrix(Rec, false, true);
                end;
            }
        }

        addafter("Item &Tracking Lines")
        {
#pragma warning disable AL0432
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = page "BET FN Document Commission Lns";
                RunPageLink = Type = const(Sale),
                                      "Document Type" = field("Document Type"),
                                      "Document No." = field("Document No."),
                                      "Document Line No." = field("Line No.");
                RunPageMode = View;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
#pragma warning restore AL0432
        }
    }

    // procedure NoOnAfterValidate()
    // var
    //     CommissionMgt_LC: Codeunit "Commission Mgt.";
    // begin
    //     InsertExtendedText(false);

    //     if "Agent No." <> '' then begin
    //         CurrPage.SaveRecord();
    //         Clear(CommissionMgt_LC);
    //         CommissionMgt_LC.CreateSalesCommissionLines(Rec);
    //     end;

    //     if (Type = Type::"Charge (Item)") and ("No." <> xRec."No.") and (xRec."No." <> '') then
    //         CurrPage.SaveRecord();
    // end;

    /// <summary>Shows the scanned sales line on the subpage.</summary>
    /// <param name="SalesLine">The scanned sales line.</param>
    internal procedure BETFNShowScannedLine(SalesLine: Record "Sales Line")
    begin
        CurrPage.SetRecord(SalesLine);
        CurrPage.Update(false);
    end;

    /// <summary>
    /// BETFNFindLastRecord.
    /// </summary>
    procedure BETFNFindLastRecord()
    begin
        CurrPage.SaveRecord();
        if Rec.FindLast() then;
        CurrPage.Update(false);
    end;
}
