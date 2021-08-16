/// <summary>
/// [sales-price-export]
/// Modules: 
/// </summary>
codeunit 5079306 "BET FN Sales Price Export Mgt"
{

    trigger OnRun()
    begin
    end;

    procedure CalculateSalesPrices(var Item_PT: Record Item; Level_P: Option Item,"Item Colour","Item Variant"; CustPriceGroup1_P: Code[10]; CustPriceGroup2_P: Code[10]; Date_P: Date; Currency1_P: Code[10]; Currency2_P: Code[10])
    var
        TempSalesPriceExp_LTT: Record "BET FN Sales Price List Export" temporary;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        CustomerPriceGroup1_LT: Record "Customer Price Group";
        CustomerPriceGroup2_LT: Record "Customer Price Group";
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        SalesPriceList_LP: Page "BET FN Sales Price List Export";
        Currency1_L: Code[10];
        Currency2_L: Code[10];
        NextEntryNo_L: Integer;
        NoDateInsertedErr: Label 'Please insert a date.';
        NoPriceGroupErr: Label 'Please insert at least one price group.';
        GetItemsTxt: Label 'Get Items';
        CalculatePricesTxt: Label 'Calculate Prices';
    begin
        if Date_P = 0D then
            Error(NoDateInsertedErr);

        if (CustPriceGroup1_P = '') and (CustPriceGroup2_P = '') then
            Error(NoPriceGroupErr);

        Item_PT.SetRange("BET FN Ingredient", false);
        if Item_PT.FindSet(false, false) then begin
            DialogMgt_LC.OpenDialog(Item_PT.Count(), GetItemsTxt);
            repeat
                DialogMgt_LC.UpdateDialog(1);
                case Level_P of
                    Level_P::Item:
                        begin
                            NextEntryNo_L := NextEntryNo_L + 1;
                            TempSalesPriceExp_LTT.Init();
                            TempSalesPriceExp_LTT."Entry No." := NextEntryNo_L;
                            TempSalesPriceExp_LTT."Item No." := Item_PT."No.";
                            TempSalesPriceExp_LTT."Item No. 2" := Item_PT."No. 2";
                            TempSalesPriceExp_LTT."Item Description" := Item_PT.Description;
                            TempSalesPriceExp_LTT."Cust. Price Group 1" := CustPriceGroup1_P;
                            TempSalesPriceExp_LTT."Cust. Price Group 2" := CustPriceGroup2_P;
                            TempSalesPriceExp_LTT.Insert();
                        end;

                    Level_P::"Item Colour":
                        begin
                            ColoursAssigned_LT.Reset();
                            ColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
                            if ColoursAssigned_LT.FindSet(false, false) then
                                repeat
                                    NextEntryNo_L := NextEntryNo_L + 1;
                                    TempSalesPriceExp_LTT.Init();
                                    TempSalesPriceExp_LTT."Entry No." := NextEntryNo_L;
                                    TempSalesPriceExp_LTT."Item No." := Item_PT."No.";
                                    TempSalesPriceExp_LTT."Item No. 2" := Item_PT."No. 2";
                                    TempSalesPriceExp_LTT.Colour := ColoursAssigned_LT."Colour Code";
                                    TempSalesPriceExp_LTT."Colour Description" := ColoursAssigned_LT."Colour Description";
                                    TempSalesPriceExp_LTT."Item Description" := Item_PT.Description;
                                    TempSalesPriceExp_LTT."Cust. Price Group 1" := CustPriceGroup1_P;
                                    TempSalesPriceExp_LTT."Cust. Price Group 2" := CustPriceGroup2_P;
                                    TempSalesPriceExp_LTT.Insert();
                                until ColoursAssigned_LT.Next() = 0;
                        end;

                    Level_P::"Item Variant":
                        begin
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
                            if ItemVariant_LT.FindSet(false, false) then
                                repeat
                                    NextEntryNo_L := NextEntryNo_L + 1;
                                    TempSalesPriceExp_LTT.Init();
                                    TempSalesPriceExp_LTT."Entry No." := NextEntryNo_L;
                                    TempSalesPriceExp_LTT."Item No." := Item_PT."No.";
                                    TempSalesPriceExp_LTT."Item No. 2" := Item_PT."No. 2";
                                    TempSalesPriceExp_LTT."Item Description" := Item_PT.Description;
                                    TempSalesPriceExp_LTT."Variant Code" := ItemVariant_LT.Code;
                                    TempSalesPriceExp_LTT."Size Run" := ItemVariant_LT."BET FN Size Run";
                                    TempSalesPriceExp_LTT.Size := ItemVariant_LT."BET FN Size";
                                    TempSalesPriceExp_LTT.Colour := ItemVariant_LT."BET FN Colour";
                                    if ColoursAssigned_LT.Get(ItemVariant_LT."Item No.", ItemVariant_LT."BET FN Colour") then
                                        TempSalesPriceExp_LTT."Colour Description" := ColoursAssigned_LT."Colour Description";
                                    TempSalesPriceExp_LTT."Sequence Size" := ItemVariant_LT."BET FN Sequence Size";
                                    TempSalesPriceExp_LTT."EAN-Code" := GetEAN(ItemVariant_LT);
                                    TempSalesPriceExp_LTT."Cust. Price Group 1" := CustPriceGroup1_P;
                                    TempSalesPriceExp_LTT."Cust. Price Group 2" := CustPriceGroup2_P;
                                    TempSalesPriceExp_LTT.Insert();
                                until ItemVariant_LT.Next() = 0;
                        end;
                end;
            until Item_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        GeneralLedgerSetup_LT.Get();
        Clear(CustomerPriceGroup1_LT);
        if CustomerPriceGroup1_LT.Get(CustPriceGroup1_P) then begin
            Currency1_L := Currency1_P;
            if Currency1_L = '' then
                Currency1_L := GeneralLedgerSetup_LT."LCY Code";
        end;

        Clear(CustomerPriceGroup2_LT);
        if CustomerPriceGroup2_LT.Get(CustPriceGroup2_P) then begin
            Currency2_L := Currency2_P;
            if Currency2_L = '' then
                Currency2_L := GeneralLedgerSetup_LT."LCY Code";
        end;

        TempSalesPriceExp_LTT.Reset();
        if TempSalesPriceExp_LTT.FindSet(true, false) then begin
            DialogMgt_LC.OpenDialog(TempSalesPriceExp_LTT.Count(), CalculatePricesTxt);
            repeat
                DialogMgt_LC.UpdateDialog(5);

                Clear(ItemVariant_LT);
                if ItemVariant_LT.Get(TempSalesPriceExp_LTT."Item No.", TempSalesPriceExp_LTT."Variant Code") then;

                // 1. Price Group
                if CustPriceGroup1_P <> '' then begin
                    Clear(TempSalesLine_LTT);
                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                          '',
                                                          TempSalesPriceExp_LTT."Item No.",
                                                          ItemVariant_LT,
                                                           '',
                                                          Currency1_P,
                                                          '', // Season
                                                          CustomerPriceGroup1_LT.Code,
                                                          Date_P);
                    TempSalesPriceExp_LTT."Cust. Price Group 1 Price" := TempSalesLine_LTT."Unit Price";
                end;

                // 2. Price Group
                if CustPriceGroup2_P <> '' then begin
                    Clear(TempSalesLine_LTT);
                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                          '',
                                                          TempSalesPriceExp_LTT."Item No.",
                                                          ItemVariant_LT,
                                                          '',
                                                          Currency2_P,
                                                          '', // Season
                                                          CustomerPriceGroup2_LT.Code,
                                                          Date_P);
                    TempSalesPriceExp_LTT."Cust. Price Group 2 Price" := TempSalesLine_LTT."Unit Price";
                end;

                TempSalesPriceExp_LTT."Cust. Price Group 1" := CustomerPriceGroup1_LT.Code;
                TempSalesPriceExp_LTT."Cust. Price Group 1 Currency" := Currency1_L;
                TempSalesPriceExp_LTT."Cust. Price Group 2" := CustomerPriceGroup2_LT.Code;
                TempSalesPriceExp_LTT."Cust. Price Group 2 Currency" := Currency2_L;
                TempSalesPriceExp_LTT.Modify();
            until TempSalesPriceExp_LTT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        // show Page
        TempSalesPriceExp_LTT.Reset();
        Clear(SalesPriceList_LP);
        SalesPriceList_LP.SetTmpRec(TempSalesPriceExp_LTT);
        SalesPriceList_LP.SetColumns(Level_P);
        SalesPriceList_LP.RunModal();
    end;

    procedure GetEAN(ItemVariant_PT: Record "Item Variant"): Code[20]
    var
        EAN_LT: Record "BET FN EAN";
    begin
        Clear(EAN_LT);
        EAN_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
        EAN_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        EAN_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        if EAN_LT.FindFirst() then
            exit(EAN_LT.Code);
    end;
}

