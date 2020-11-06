/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407899 "Sales Invoice Subform Ext" extends "Sales Invoice Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter("Return Reason Code")
        {
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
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
            action(DocCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                Tooltip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = Page "Document Commission Lines";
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

    //     // Fashion PROV ...
    //     if "Agent No." <> '' then begin
    //         CurrPage.SaveRecord();
    //         Clear(CommissionMgt_LC);
    //         CommissionMgt_LC.CreateSalesCommissionLines(Rec);
    //     end;
    //     // ... Fashion PROV

    //     if (Type = Type::"Charge (Item)") and ("No." <> xRec."No.") and (xRec."No." <> '') then
    //         CurrPage.SaveRecord();
    // end;

    [Scope('OnPrem')]
    procedure FindLastRecord_FN()
    begin
        CurrPage.SaveRecord();
        if FindLast() then;
        CurrPage.Update(false);
    end;
}
