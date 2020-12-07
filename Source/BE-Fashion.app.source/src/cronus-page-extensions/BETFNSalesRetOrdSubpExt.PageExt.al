/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079210 "BET FN Sales Ret Ord Subp Ext" extends "Sales Return Order Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field("EAN-Code"; "BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';

                trigger OnValidate()
                var
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                begin
                    InsertExtendedText(false);

                    if "BET FN Agent No" <> '' then begin
                        CurrPage.SaveRecord();
                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.CreateSalesCommissionLines(Rec);
                    end;

                    if (Type = Type::"Charge (Item)") and ("BET FN EAN Code" <> xRec."BET FN EAN Code") and
                       (xRec."BET FN EAN Code" <> '')
                    then
                        CurrPage.SaveRecord();

                    if (Reserve = Reserve::Always) and
                       ("Outstanding Qty. (Base)" <> 0) and
                       ("BET FN EAN Code" <> xRec."BET FN EAN Code")
                    then begin
                        CurrPage.SaveRecord();
                        AutoReserve();
                        CurrPage.Update(false);
                    end;
                end;
            }
        }

        addafter(Description)
        {
            field("Lot Code"; "BET FN Lot Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Lot Code.';
                Visible = false;
            }
            field("Lot Quantity"; "BET FN Lot Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Lot Quantity.';
                Visible = false;
            }
            field("Lot Quantity (Base)"; "BET FN Lot Quantity Base")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Lot Quantity (Base).';
                Visible = false;
            }
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }

        addafter("Return Reason Code")
        {
            field("Return Reason Description"; "BET FN Return Reason Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Reason Description.';
            }
        }

        addafter(Quantity)
        {
            field("Gross Sales Price (LCY)"; "BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
                Editable = false;
            }
        }
    }

    actions
    {
        addafter("Order &Tracking")
        {
            action("BET FN Create Substitute Order (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Create Substitute Order (Selection)';
                Tooltip = 'Create Substitute Order (Selection)';
                Image = ItemSubstitution;

                trigger OnAction()
                var
                    SalesHeader_LT: Record "Sales Header";
                    SalesLine_LT: Record "Sales Line";
                    SubstituteOrderMgt_LC: Codeunit "BET FN Substitute Order Mgt";
                begin
                    SalesLine_LT.Reset();
                    GetSelectionFilter_FN(SalesLine_LT);
                    SalesHeader_LT.Get("Document Type", "Document No.");
                    Clear(SubstituteOrderMgt_LC);
                    SubstituteOrderMgt_LC.CreateSubstOrderFromReturnOrd(SalesHeader_LT, SalesLine_LT, false);
                end;
            }
            action("BET FN Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                Tooltip = 'Matrix Input';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    SalesLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
            action("BET FN Change Return Reason")
            {
                ApplicationArea = All;
                Caption = 'Change Return Reason';
                Tooltip = 'Change Return Reason';
                Image = ReturnShipment;

                trigger OnAction()
                var
                    SalesLine_LT: Record "Sales Line";
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    CurrPage.SetSelectionFilter(SalesLine_LT);
                    if SalesLine_LT.FindSet() then
                        SalesLineFunctions_LC.ChangeReturnReason_FN(SalesLine_LT);
                end;
            }
        }
    }

    // local procedure NoOnAfterValidate()
    // var
    //     CommissionMgt_LC: Codeunit "Commission Mgt.";
    // begin
    //     InsertExtendedText(false);
    //     if "Agent No." <> '' then begin
    //         CurrPage.SaveRecord();
    //         Clear(CommissionMgt_LC);
    //         CommissionMgt_LC.CreateSalesCommissionLines(Rec);
    //     end;
    //     if (Type = Type::"Charge (Item)") and ("No." <> xRec."No.") and
    //        (xRec."No." <> '')
    //     then
    //         CurrPage.SaveRecord();
    // end;

    [Scope('OnPrem')]
    procedure GetSelectionFilter_FN(var SalesLine_PT: Record "Sales Line")
    begin
        Clear(SalesLine_PT);
        CurrPage.SetSelectionFilter(SalesLine_PT);
    end;

    [Scope('OnPrem')]
    procedure FindLastRecord_FN()
    begin
        CurrPage.SaveRecord();
        if FindLast() then;
        CurrPage.Update(false);
    end;
}
