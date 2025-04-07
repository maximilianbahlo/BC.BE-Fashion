/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
page 5232543 "BET FN Purchase Lines Stats"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Purchase Lines Statistic';
    PageType = Card;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field(Quantity; Quantity_G)
            {
                ToolTip = 'Specifies the Quantity.';
                BlankZero = true;
                Caption = 'Quantity';
                DecimalPlaces = 0 : 5;
                Editable = false;
            }
            field("Outstanding Quantity"; OutstandingQuantity_G)
            {
                ToolTip = 'Specifies the Outstanding Quantity.';
                BlankZero = true;
                Caption = 'Outstanding Quantity';
                DecimalPlaces = 0 : 5;
                Editable = false;
            }
            field("Received Quantity"; ReceivedQuantity_G)
            {
                ToolTip = 'Specifies the Received Quantity.';
                BlankZero = true;
                Caption = 'Quantity Received';
                DecimalPlaces = 0 : 5;
                Editable = false;
            }
            field("Received Not Inv. Quantity"; ReceivedNotInvQuantity_G)
            {
                ToolTip = 'Specifies the Received Not Inv. Quantity.';
                BlankZero = true;
                Caption = 'Quantity Received not Invoiced';
                DecimalPlaces = 0 : 5;
                Editable = false;
            }
            field("Overshipped Quantity"; OvershippedQuantity_G)
            {
                ToolTip = 'Specifies the Overshipped Quantity.';
                BlankZero = true;
                Caption = 'Quantity overship';
                DecimalPlaces = 0 : 5;
                Editable = false;
            }
            field("Amount (LCY)"; AmountLCY_G)
            {
                ToolTip = 'Specifies the Amount (LCY).';
                BlankZero = true;
                Caption = 'Amount (LCY)';
                Editable = false;
            }
            field("Outstanding Amount (LCY)"; OutstandingAmountLCY_G)
            {
                ToolTip = 'Specifies the Outstanding Amount (LCY).';
                BlankZero = true;
                Caption = 'Amount Outstanding (LCY)';
                Editable = false;
            }
            field("Received Amount (LCY)"; ReceivedAmountLCY_G)
            {
                ToolTip = 'Specifies the Received Amount (LCY).';
                BlankZero = true;
                Caption = 'Amount (LCY) received';
                Editable = false;
            }
            field("Received Not Invoiced Amount (LCY)"; ReceivedNotInvoicedAmountLCY_G)
            {
                ToolTip = 'Specifies the Received Not Invoiced Amount (LCY).';
                BlankZero = true;
                Caption = 'Amount (LCY) received not invoiced';
                Editable = false;
            }
            field("Overshipped Amount (LCY)"; OvershippedAmountLCY_G)
            {
                ToolTip = 'Specifies the Overshipped Amount (LCY).';
                BlankZero = true;
                Caption = 'Amount (LCY) overship';
                Editable = false;
            }
        }
    }

    actions
    {
    }

    var
        AmountLCY_G: Decimal;
        OutstandingAmountLCY_G: Decimal;
        OutstandingQuantity_G: Decimal;
        OvershippedAmountLCY_G: Decimal;
        OvershippedQuantity_G: Decimal;
        Quantity_G: Decimal;
        ReceivedAmountLCY_G: Decimal;
        ReceivedNotInvoicedAmountLCY_G: Decimal;
        ReceivedNotInvQuantity_G: Decimal;
        ReceivedQuantity_G: Decimal;

    procedure CalculateTotals(var PurchaseLine_PT: Record "Purchase Line"): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        Price_L: Decimal;
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        LineCount_L: Integer;
        ContinueQst: Label 'You have filtered %1 lines.Calcualtion can need a few minutes. Continue?', Comment = '%1';
    begin
        Quantity_G := 0;
        OutstandingQuantity_G := 0;
        ReceivedQuantity_G := 0;
        ReceivedNotInvQuantity_G := 0;
        OvershippedQuantity_G := 0;
        AmountLCY_G := 0;
        OutstandingAmountLCY_G := 0;
        ReceivedAmountLCY_G := 0;
        ReceivedNotInvoicedAmountLCY_G := 0;
        OvershippedAmountLCY_G := 0;

        LineCount_L := PurchaseLine_PT.Count();
        if LineCount_L > 10000 then
            if not ConfirmManagement.GetResponse(StrSubstNo(ContinueQst, LineCount_L), true) then
                exit(false);

        if PurchaseLine_PT.Find('-') then begin
            Count_L := PurchaseLine_PT.Count();
            Window_L.Open('@1@@@@@@@@@@@@@@@@@@@@');
            repeat
                Quantity_G := Quantity_G + PurchaseLine_PT.Quantity;
                OutstandingQuantity_G := OutstandingQuantity_G + PurchaseLine_PT."Outstanding Quantity";
                ReceivedQuantity_G := ReceivedQuantity_G + PurchaseLine_PT."Quantity Received";
                ReceivedNotInvQuantity_G := ReceivedNotInvQuantity_G + PurchaseLine_PT."Qty. Rcd. Not Invoiced";

                if BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
                    OvershippedQuantity_G := OvershippedQuantity_G + PurchaseLine_PT."Over-Receipt Quantity"
                else
#pragma warning disable AL0432
                    OvershippedQuantity_G := OvershippedQuantity_G + PurchaseLine_PT."BET FN Quantity Overshipped";
#pragma warning restore AL0432

                if PurchaseLine_PT.Quantity <> 0 then
                    Price_L := PurchaseLine_PT."BET FN Amount LCY" / PurchaseLine_PT.Quantity
                else
                    Price_L := 0;

                AmountLCY_G := AmountLCY_G + Price_L * PurchaseLine_PT.Quantity;
                OutstandingAmountLCY_G := OutstandingAmountLCY_G + Price_L * PurchaseLine_PT."Outstanding Quantity";
                ReceivedAmountLCY_G := ReceivedAmountLCY_G + Price_L * PurchaseLine_PT."Quantity Received";
                ReceivedNotInvoicedAmountLCY_G := ReceivedNotInvoicedAmountLCY_G + Price_L * PurchaseLine_PT."Qty. Rcd. Not Invoiced";

                if BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
                    OvershippedAmountLCY_G := OvershippedAmountLCY_G + Price_L * PurchaseLine_PT."Over-Receipt Quantity"
                else
#pragma warning disable AL0432
                    OvershippedAmountLCY_G := OvershippedAmountLCY_G + Price_L * PurchaseLine_PT."BET FN Quantity Overshipped";
#pragma warning restore AL0432

                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
            until PurchaseLine_PT.Next() = 0;
        end;

        exit(true);
    end;
}

