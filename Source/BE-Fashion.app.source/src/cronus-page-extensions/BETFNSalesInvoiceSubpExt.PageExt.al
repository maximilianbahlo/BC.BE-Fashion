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
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter("Return Reason Code")
        {
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }
    }

    actions
    {
        addafter("Item &Tracking Lines")
        {
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                Tooltip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = Page "BET FN Document Commission Lns";
                RunPageLink = Type = CONST(Sale),
                                      "Document Type" = FIELD("Document Type"),
                                      "Document No." = FIELD("Document No."),
                                      "Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }

    // procedure NoOnAfterValidate()
    // var
    //     CommissionMgt_LC: Codeunit "Commission Mgt.";
    // begin
    //     InsertExtendedText(false);

    //     // [commission] ...
    //     if "Agent No." <> '' then begin
    //         CurrPage.SaveRecord();
    //         Clear(CommissionMgt_LC);
    //         CommissionMgt_LC.CreateSalesCommissionLines(Rec);
    //     end;
    //     // ... [commission]

    //     if (Type = Type::"Charge (Item)") and ("No." <> xRec."No.") and (xRec."No." <> '') then
    //         CurrPage.SaveRecord();
    // end;

    procedure BETFNFindLastRecord()
    begin
        CurrPage.SaveRecord();
        if Rec.FindLast() then;
        CurrPage.Update(false);
    end;
}
