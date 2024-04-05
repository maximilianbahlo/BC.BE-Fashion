/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
codeunit 5079252 "BET FN Price Mgt"
{


    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        HideDialog_G: Boolean;
        ReductionDate_G: Date;
        SourceParameter_G: Integer;

    procedure DeleteDetailLines(PriceManagementLine_PT: Record "BET FN Price Mgt Line")
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        PriceManagement_LT: Record "BET FN Price Mgt Header";
    begin
        // Delete existing price management details line for given price management line
        if PriceManagement_LT.Get(PriceManagementLine_PT."Document No.") then
            PriceManagement_LT.TestModStatus();

        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagementLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceManagementLine_PT."Line No.");
        PriceMgtDetailLine_LT.LockTable();
        if not PriceMgtDetailLine_LT.IsEmpty() then
            PriceMgtDetailLine_LT.DeleteAll(true);
    end;

    /// <summary>
    /// Insert price management detail lines for item variants. Filters are defined by the reduction method of the given price management line
    /// </summary>
    /// <param name="PriceManagementLine_PT"></param>
    /// <param name="Item_PT"></param>
    procedure InsertDetailLines(PriceManagementLine_PT: Record "BET FN Price Mgt Line"; var Item_PT: Record Item)
    var
        ItemVariant_LT: Record "Item Variant";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        LastEntryNo_L: Integer;
        CalculateTxt: Label 'Calculate';
    begin
        LastEntryNo_L := GetLastEntryNo(PriceManagementLine_PT);

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
        if Item_PT.GetFilter("Variant Filter") <> '' then
            ItemVariant_LT.SetFilter(Code, '%1', Item_PT.GetFilter("Variant Filter"));
        if Item_PT.GetFilter("BET FN Colour Filter") <> '' then
            ItemVariant_LT.SetFilter("BET FN Colour", '%1', Item_PT.GetFilter("BET FN Colour Filter"));
        if not HideDialog_G then
            DialogMgt_LC.OpenDialog(ItemVariant_LT.Count(), CalculateTxt);
        if ItemVariant_LT.FindSet() then
            repeat
                InsertItemVariant(ItemVariant_LT,
                                  PriceManagementLine_PT,
                                  LastEntryNo_L);
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);
            until ItemVariant_LT.Next() = 0;

        if not HideDialog_G then
            DialogMgt_LC.CloseDialog();
    end;

    /// <summary>
    /// Insert a single price management detail line for an item variant
    /// Check if item variant is already recorded in another document
    /// </summary>
    /// <param name="ItemVariant_PT"></param>
    /// <param name="PriceManagementLine_PT"></param>
    /// <param name="LastNo_P"></param>
    procedure InsertItemVariant(ItemVariant_PT: Record "Item Variant"; PriceManagementLine_PT: Record "BET FN Price Mgt Line"; var LastNo_P: Integer)
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        Item_LT: Record Item;
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        Notification_L: Notification;
        HideDialog_L: Boolean;
        ItemVariantAlreadyIncludedInOtherDocumentErr: Label 'Item Variant %1 %2 is already included in Price Management %3 line %4.', Comment = '%1 %2 %3 %4';
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetCurrentKey("Item No.", "Variant Code");
        PriceMgtDetailLine_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        PriceMgtDetailLine_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        PriceMgtDetailLine_LT.SetRange("Customer Price Group", PriceManagementLine_PT."Customer Price Group");

        if PriceMgtDetailLine_LT.FindFirst() then
            if not HideDialog_L then begin
                Notification_L.Message := StrSubstNo(ItemVariantAlreadyIncludedInOtherDocumentErr, ItemVariant_PT."Item No.", ItemVariant_PT.Code, PriceMgtDetailLine_LT."Document No.", PriceMgtDetailLine_LT."Line No.");
                Notification_L.Scope := NotificationScope::LocalScope;
                Notification_L.Send();
            end;

        Item_LT.Get(ItemVariant_PT."Item No.");
        PriceMgtDetailLine_LT.Init();
        PriceMgtDetailLine_LT."Document No." := PriceManagementLine_PT."Document No.";
        LastNo_P := LastNo_P + 10000;
        PriceMgtDetailLine_LT."Line No." := PriceManagementLine_PT."Line No.";
        PriceMgtDetailLine_LT."Entry No." := LastNo_P;
        PriceMgtDetailLine_LT.Prepared := PriceManagementLine_PT.Prepared;
        PriceMgtDetailLine_LT."Preparing Date" := PriceManagementLine_PT."Preparing Date";
        PriceMgtDetailLine_LT."Item No." := ItemVariant_PT."Item No.";
        PriceMgtDetailLine_LT."Variant Code" := ItemVariant_PT.Code;
        PriceMgtDetailLine_LT."Size Run" := ItemVariant_PT."BET FN Size Run";
        PriceMgtDetailLine_LT."Size Code" := ItemVariant_PT."BET FN Size";
        PriceMgtDetailLine_LT."Colour Code" := ItemVariant_PT."BET FN Colour";
        PriceMgtDetailLine_LT."Item Category Code" := Item_LT."Item Category Code";
        PriceMgtDetailLine_LT."Reduction Method" := PriceManagementLine_PT."Reduction Method";
        PriceMgtDetailLine_LT.Value := PriceManagementLine_PT.Value;
        PriceMgtDetailLine_LT."Use Rounded Prices Table" := PriceManagementLine_PT."Use Rounded Prices Table";
        PriceMgtDetailLine_LT."Ident Numbers Type" := Item_LT."BET FN Identification Nos Type";
        PriceMgtDetailLine_LT."Vendor No." := Item_LT."Vendor No.";
        PriceMgtDetailLine_LT.Season := Item_LT."BET FN Season";
#pragma warning disable AL0432
        PriceMgtDetailLine_LT."Vendor Item No." := CopyStr(Item_LT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
        PriceMgtDetailLine_LT."Vendor Item No. 50" := Item_LT."Vendor Item No.";

        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                              '',
                                              Item_LT."No.",
                                              ItemVariant_PT,
                                               '',
                                              '',
                                              '',
                                              PriceManagementLine_PT."Customer Price Group",
                                              WorkDate());

        PriceMgtDetailLine_LT."Curr. Gross Sales Price (LCY)" := TempSalesLine_LTT."Unit Price";
        // does not work this way, the label price must be constant until explicitly changed by the user
        // PriceMgtDetailLine_LT."Label Price (LCY)" := PriceMgtDetailLine_LT."Curr. Gross Sales Price (LCY)";
        PriceMgtDetailLine_LT."Label Price (LCY)" := TempSalesLine_LTT."BET FN Suggested Retail Price";
        PriceMgtDetailLine_LT."Reduction Date" := PriceManagementLine_PT."Reduction Date";

        if PriceManagementLine_PT.Value = 0 then
            PriceMgtDetailLine_LT.Value := TempSalesLine_LTT."Unit Price";

        PriceMgtDetailLine_LT."Customer Price Group" := PriceManagementLine_PT."Customer Price Group";
        RecalcDetailLine(PriceMgtDetailLine_LT, PriceManagementLine_PT);

#pragma warning disable AL0432
        OnBeforeInsertItemVariant(PriceManagementLine_PT, PriceMgtDetailLine_LT);
#pragma warning restore AL0432
        OnBeforeInsertItemVariantVar(PriceManagementLine_PT, PriceMgtDetailLine_LT);
        PriceMgtDetailLine_LT.Insert();
    end;

    /// <summary>
    /// Calculcate quantities, amounts and sales prices for existing price management detail line
    /// </summary>
    /// <param name="PriceMgtDetailLine_PT"></param>
    /// <param name="PriceManagementLine_PT"></param>
    procedure RecalcDetailLine(var PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; PriceManagementLine_PT: Record "BET FN Price Mgt Line")
    var
        ItemInventoryQuantPriceGroup_LQ: Query "BET FN Item Invt Qty Pr Grp";
        ItemInventoryStockVPriceGroup_LQ: Query "BET FN Item Invt Stk Pr Grp";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeRecalcDetailLine(PriceMgtDetailLine_PT, PriceManagementLine_PT, IsHandled);
        if IsHandled then
            exit;
        // Calculate "Expected Quantity"
        PriceMgtDetailLine_PT."Expected Quantity" := 0;
        ItemInventoryQuantPriceGroup_LQ.SetRange(Item_No, PriceMgtDetailLine_PT."Item No.");
        ItemInventoryQuantPriceGroup_LQ.SetRange(Variant_Code, PriceMgtDetailLine_PT."Variant Code");
        ItemInventoryQuantPriceGroup_LQ.SetRange(Location_Price_Group, PriceMgtDetailLine_PT."Customer Price Group");
        ItemInventoryQuantPriceGroup_LQ.Open();
        while ItemInventoryQuantPriceGroup_LQ.Read() do
            PriceMgtDetailLine_PT."Expected Quantity" += ItemInventoryQuantPriceGroup_LQ.Sum_Quantity;
        ItemInventoryQuantPriceGroup_LQ.Close();
        // Calculate "Exp. Inventory Sales Value"
        PriceMgtDetailLine_PT."Exp. Inventory Sales Value" := 0;
        ItemInventoryStockVPriceGroup_LQ.SetRange(Item_No, PriceMgtDetailLine_PT."Item No.");
        ItemInventoryStockVPriceGroup_LQ.SetRange(Variant_Code, PriceMgtDetailLine_PT."Variant Code");
        ItemInventoryStockVPriceGroup_LQ.SetRange(Location_Price_Group, PriceMgtDetailLine_PT."Customer Price Group");
        ItemInventoryStockVPriceGroup_LQ.Open();
        while ItemInventoryStockVPriceGroup_LQ.Read() do
            PriceMgtDetailLine_PT."Exp. Inventory Sales Value" += ItemInventoryStockVPriceGroup_LQ.Sum_Sales_Stock_Value;
        ItemInventoryStockVPriceGroup_LQ.Close();

        PriceMgtDetailLine_PT."Change Gross Sales Prices" := PriceManagementLine_PT."Change Gross Sales Prices";
        PriceMgtDetailLine_PT."Change Sales Price Table" := PriceManagementLine_PT."Change Sales Price Table";
        PriceMgtDetailLine_PT."Change Item Cards" := PriceManagementLine_PT."Change Item Cards";
        PriceMgtDetailLine_PT."Change Label Prices" := PriceManagementLine_PT."Change Label Prices";
        // Calculate "Inventory Sales Value Price"
        if PriceMgtDetailLine_PT."Expected Quantity" <> 0 then
            PriceMgtDetailLine_PT."Inventory Sales Value Price" := PriceMgtDetailLine_PT."Exp. Inventory Sales Value" / PriceMgtDetailLine_PT."Expected Quantity"
        else
            PriceMgtDetailLine_PT."Inventory Sales Value Price" := 0;
        // Calculate "New Gross Sales Price (LCY)"
        case PriceMgtDetailLine_PT."Reduction Method" of
            PriceMgtDetailLine_PT."Reduction Method"::"New Gross Sales Price":
                PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" := PriceMgtDetailLine_PT.Value;
            PriceMgtDetailLine_PT."Reduction Method"::"Reduction %":
                PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)" * ((100 - PriceMgtDetailLine_PT.Value) / 100);
            PriceMgtDetailLine_PT."Reduction Method"::"Reduction Amount":
                if PriceMgtDetailLine_PT."Expected Quantity" <> 0 then
                    PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" := (PriceMgtDetailLine_PT."Exp. Inventory Sales Value" - PriceMgtDetailLine_PT.Value) / PriceMgtDetailLine_PT."Expected Quantity"
                else
                    PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" := 0;
        end;

        if PriceMgtDetailLine_PT."Use Rounded Prices Table" then
            PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" := GetRoundedPrice(PriceMgtDetailLine_PT."New Gross Sales Price (LCY)", PriceMgtDetailLine_PT, PriceManagementLine_PT);

        PriceMgtDetailLine_PT."Exp. New Inventory Sales Value" := PriceMgtDetailLine_PT."Expected Quantity" * PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";
        PriceMgtDetailLine_PT."Exp. Reduction Amount" := PriceMgtDetailLine_PT."Exp. New Inventory Sales Value" - PriceMgtDetailLine_PT."Exp. Inventory Sales Value";

        // if the item variant has a label price, this price must not be changed
        if PriceMgtDetailLine_PT."Label Price (LCY)" = 0 then
            PriceMgtDetailLine_PT."New Label Price (LCY)" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)"
        else
            PriceMgtDetailLine_PT."New Label Price (LCY)" := PriceMgtDetailLine_PT."Label Price (LCY)";


    end;

    /// <summary>
    /// Get rounded price for new sales price
    /// </summary>
    /// <param name="Price_P"></param>
    /// <param name="PriceMgtDetailLine_PT"></param>
    /// <param name="PriceManagementLine_PT"></param>
    /// <returns></returns>
    procedure GetRoundedPrice(Price_P: Decimal; PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; PriceManagementLine_PT: Record "BET FN Price Mgt Line"): Decimal
    var
        RoundedPricesLine_LT: Record "BET FN Rounded Prices Line";
    begin
        RoundedPricesLine_LT.Reset();
        RoundedPricesLine_LT.SetCurrentKey("Rounded Price Code", "Price To");
        RoundedPricesLine_LT.SetRange("Rounded Price Code", PriceManagementLine_PT."Rounded Price Code");
        RoundedPricesLine_LT.SetFilter("Price To", '>=%1', Price_P);
        if RoundedPricesLine_LT.Find('-') then
            exit(RoundedPricesLine_LT."Price On Label")
        else
            exit(Price_P);
    end;


    /// <summary>
    /// Update detail lines for price management line
    /// </summary>
    /// <param name="PriceManagementLine_PT"></param>
    /// <param name="FieldNo_P"></param>
    procedure UpdateDetailLines(PriceManagementLine_PT: Record "BET FN Price Mgt Line"; FieldNo_P: Integer)
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        PriceManagement_LT: Record "BET FN Price Mgt Header";
    begin
        if PriceManagement_LT.Get(PriceManagementLine_PT."Document No.") then
            PriceManagement_LT.TestField(Status, PriceManagement_LT.Status::Open);

        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagementLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceManagementLine_PT."Line No.");
        if not PriceMgtDetailLine_LT.IsEmpty() then
            case FieldNo_P of
                PriceManagementLine_PT.FieldNo(Value),
                PriceManagementLine_PT.FieldNo("Use Rounded Prices Table"):
                    if PriceMgtDetailLine_LT.FindSet(true) then
                        repeat
                            case FieldNo_P of
                                PriceManagementLine_PT.FieldNo(Value):
                                    PriceMgtDetailLine_LT.Value := PriceManagementLine_PT.Value;
                                PriceManagementLine_PT.FieldNo("Use Rounded Prices Table"):
                                    PriceMgtDetailLine_LT."Use Rounded Prices Table" := PriceManagementLine_PT."Use Rounded Prices Table";
                            end;
                            RecalcDetailLine(PriceMgtDetailLine_LT, PriceManagementLine_PT);

                            OnBeforeModifyDetailLine(PriceManagementLine_PT, PriceMgtDetailLine_LT);

                            PriceMgtDetailLine_LT.Modify();
                        until PriceMgtDetailLine_LT.Next() = 0;
                PriceManagementLine_PT.FieldNo("New Label Price (LCY)"):
                    PriceMgtDetailLine_LT.ModifyAll("New Label Price (LCY)", PriceManagementLine_PT."New Label Price (LCY)", true);
                PriceManagementLine_PT.FieldNo("Reduction Date"):
                    PriceMgtDetailLine_LT.ModifyAll("Reduction Date",
                                                         PriceManagementLine_PT."Reduction Date", true);
                PriceManagementLine_PT.FieldNo("Change Item Cards"):
                    PriceMgtDetailLine_LT.ModifyAll("Change Item Cards", PriceManagementLine_PT."Change Item Cards", true);
            end;

        OnAfterUpdateDetailLines(PriceManagementLine_PT, PriceMgtDetailLine_LT, FieldNo_P);
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure UpdateStatisticTable(PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line")
    var
        PriceManagementDate_LT: Record "BET FN Price Mgt Date";
        NewEntryNo_L: Integer;
    begin
        PriceManagementDate_LT.Reset();
        PriceManagementDate_LT.LockTable();
        PriceManagementDate_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        PriceManagementDate_LT.SetRange("Colour Code", PriceMgtDetailLine_PT."Colour Code");
        if not PriceManagementDate_LT.FindLast() then begin
            PriceManagementDate_LT.Init();
            PriceManagementDate_LT."Item No." := PriceMgtDetailLine_PT."Item No.";
            PriceManagementDate_LT."Colour Code" := PriceMgtDetailLine_PT."Colour Code";
            PriceManagementDate_LT."Reduction Date" := PriceMgtDetailLine_PT."Reduction Date";
            PriceManagementDate_LT."New Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";
            PriceManagementDate_LT."Old Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)";
            PriceManagementDate_LT."Entry No." := 1;
            PriceManagementDate_LT."First Reduction" := true;
            PriceManagementDate_LT."Document No." := PriceMgtDetailLine_PT."Document No.";
            PriceManagementDate_LT.Insert();
        end else
            if (PriceMgtDetailLine_PT."Document No." <> PriceManagementDate_LT."Document No.") then begin
                NewEntryNo_L := PriceManagementDate_LT."Entry No." + 1;

                PriceManagementDate_LT.Init();
                PriceManagementDate_LT."Item No." := PriceMgtDetailLine_PT."Item No.";
                PriceManagementDate_LT."Colour Code" := PriceMgtDetailLine_PT."Colour Code";
                PriceManagementDate_LT."Entry No." := NewEntryNo_L;
                PriceManagementDate_LT."Reduction Date" := PriceMgtDetailLine_PT."Reduction Date";
                PriceManagementDate_LT."New Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";
                PriceManagementDate_LT."Old Gross Sales Price (LCY)" := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)";
                PriceManagementDate_LT."Document No." := PriceMgtDetailLine_PT."Document No.";
                PriceManagementDate_LT.Insert();
            end;
    end;

    /// <summary>
    /// Release price management
    /// </summary>
    /// <param name="PriceManagement_PT"></param>
    procedure ReleasePriceManagement(var PriceManagement_PT: Record "BET FN Price Mgt Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        VATPostingSetup: Record "VAT Posting Setup";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        NextEntryNo: Integer;
        AlreadyReleasedMsg: Label '%1 %2 is already released.', Comment = '%1, %2';
        CalculateTxt: Label 'Calculate: ';
        DoYouWantToReleaseQst: Label 'Do you really want to release %1 %2?', Comment = '%1, %2';
        NothingToReleaseErr: Label 'There is nothing to release.';
        ProcessingHasToBeFinishedMsg: Label 'Processing of %1 %2 has to be finished.', Comment = '%1, %2';
    begin
        IsHandled := false;
        OnBeforeReleasePriceManagement(PriceManagement_PT, IsHandled);
        if IsHandled then
            exit;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        CustomerPriceGroup.Get(PriceManagement_PT."Customer Price Group");

        NextEntryNo := 0;

        if BETFNFashionSetup."Use Price Notif. Entry" then begin
            BETFNPriceNotifEntry.Reset();
            BETFNPriceNotifEntry.LockTable();

            if BETFNPriceNotifEntry.FindLast() then
                NextEntryNo := BETFNPriceNotifEntry."Entry No." + 1;
        end;

        case PriceManagement_PT.Status of
            PriceManagement_PT.Status::Open:
                Message(ProcessingHasToBeFinishedMsg, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");

            PriceManagement_PT.Status::Processed:
                begin
                    if not HideDialog_G then
                        if not ConfirmManagement.GetResponse(StrSubstNo(DoYouWantToReleaseQst, PriceManagement_PT.TableCaption(), PriceManagement_PT."No."), false) then
                            exit;

                    // Check if new sales price = 0 for item exists 
                    if not CheckIfZeroPosting(PriceManagement_PT) then
                        exit;

                    // Check if price management contains at least one item to reduce
                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
                    PriceManagementLine_LT.SetRange("Perform Reduction", true);
                    if PriceManagementLine_LT.IsEmpty() then
                        Error(NothingToReleaseErr);

                    PriceManagement_PT.Status := PriceManagement_PT.Status::Released;
                    PriceManagement_PT.Modify();

                    PriceMgtDetailLine_LT.Reset();
                    PriceMgtDetailLine_LT.SetCurrentKey("Document No.");
                    PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
                    if PriceMgtDetailLine_LT.FindSet() then begin
                        DialogMgt_LC.OpenDialog(PriceMgtDetailLine_LT.Count(), CalculateTxt);
                        repeat
                            CheckStockValueEntryPriceMgtDetailLine(PriceManagement_PT, PriceMgtDetailLine_LT);
                            // Create location notifications
                            if BETFNFashionSetup."Use Price Notif. Entry" then
                                CreatePriceNotificationForDetailLine(PriceMgtDetailLine_LT, NextEntryNo)
                            else
#pragma warning disable AL0432
                                CreatePriceMgtLocationForDetailLine(PriceMgtDetailLine_LT);
#pragma warning restore AL0432
                            // Create sales prices
                            UpdatePriceTable(PriceMgtDetailLine_LT, Item, VATPostingSetup, BETFNPriceMgtLine, BETFNFashionSetup."Price Mgt Sales Price List", CustomerPriceGroup);
                            DialogMgt_LC.UpdateDialog(10);
                        until PriceMgtDetailLine_LT.Next() = 0;
                        DialogMgt_LC.CloseDialog();
                    end;
                end;

            PriceManagement_PT.Status::Released:
                Message(AlreadyReleasedMsg, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");
        end;
    end;

    /// <summary>
    /// Reopen price management
    /// </summary>
    /// <param name="PriceManagement_PT"></param>
    procedure ReopenPriceManagement(var PriceManagement_PT: Record "BET FN Price Mgt Header")
    var
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        ChangeStatusQst: Label 'Do you really want to change the status from %1 to %2?', Comment = '%1 %2';
        IsAlreadyReleasedErr: Label '%1 %2 is already released.', Comment = '%1 %2';
    begin
        IsHandled := false;
        OnBeforeReopenPricemanagement(PriceManagement_PT, IsHandled);
        if IsHandled then
            exit;

        case PriceManagement_PT.Status of
            PriceManagement_PT.Status::Processed:
                begin
                    if not HideDialog_G then
                        if not ConfirmManagement.GetResponse(StrSubstNo(ChangeStatusQst, PriceManagement_PT.TableCaption(), PriceManagement_PT."No."), false) then
                            exit;

                    PriceManagement_PT.Status := PriceManagement_PT.Status::Open;
                    PriceManagement_PT.Modify();

                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
                    PriceManagementLine_LT.SetRange("All Variants Included", true);
                    PriceManagementLine_LT.LockTable();
                    if not PriceManagementLine_LT.IsEmpty() then
                        PriceManagementLine_LT.ModifyAll("All Variants Included", false);
                end;
            PriceManagement_PT.Status::Released:
                Error(IsAlreadyReleasedErr, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");
        end;
    end;

    /// <summary>
    /// Finish price management
    /// </summary>
    /// <param name="PriceManagement_PT"></param>
    procedure FinishProcessing(var PriceManagement_PT: Record "BET FN Price Mgt Header")
    var
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        AlreadyReleasedErr: Label '%1 %2 is already released.', Comment = '%1 %2';
        FinishProcessingQst: Label 'Do you really want to finish the processing of %1 %2?', Comment = '%1 %2';
    begin
        IsHandled := false;
        OnBeforeFinishProcessing(PriceManagement_PT, IsHandled);
        if IsHandled then
            exit;

        case PriceManagement_PT.Status of
            PriceManagement_PT.Status::Open:
                begin
                    if not HideDialog_G then
                        if not ConfirmManagement.GetResponse(StrSubstNo(FinishProcessingQst, PriceManagement_PT.TableCaption(), PriceManagement_PT."No."), false) then
                            exit;

                    // Check if new sales price = 0 for item exists 
                    if not CheckIfZeroPosting(PriceManagement_PT) then
                        exit;

                    PriceManagement_PT.Status := PriceManagement_PT.Status::Processed;
                    PriceManagement_PT.Modify();

                    // Set "All Variants Included" if price management contains all variants of an item variant
                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
                    PriceManagementLine_LT.SetRange("Perform Reduction", true);
                    if PriceManagementLine_LT.FindSet(true) then
                        repeat
                            if CheckVariantsIncluded(PriceManagementLine_LT) then begin
                                PriceManagementLine_LT."All Variants Included" := true;
                                PriceManagementLine_LT.Modify();
                            end;
                        until PriceManagementLine_LT.Next() = 0;
                    CheckStockValueEntryPriceMgtLine(PriceManagement_PT, PriceManagementLine_LT);
                end;
            PriceManagement_PT.Status::Processed:
                Message(AlreadyReleasedErr, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");
            PriceManagement_PT.Status::Released:
                Message(AlreadyReleasedErr, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");
        end;

        OnAfterFinishProcessing(PriceManagement_PT);
    end;


    procedure CheckStockValueEntryPriceMgtDetailLine(BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
        if not BETFNPriceMgtHeader."Price Correction" then
            exit;
        CheckStockValueEntry(BETFNPriceMgtDetailLine."Item No.", BETFNPriceMgtDetailLine."Variant Code");
    end;

    procedure CheckStockValueEntryPriceMgtLine(BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; BETFNPriceMgtLine: Record "BET FN Price Mgt Line")
    var
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
    begin
        if not BETFNPriceMgtHeader."Price Correction" then
            exit;
        BETFNPriceMgtDetailLine.Reset();
        BETFNPriceMgtDetailLine.SetRange("Document No.", BETFNPriceMgtLine."Document No.");
        BETFNPriceMgtDetailLine.SetRange("Line No.", BETFNPriceMgtLine."Line No.");
        if BETFNPriceMgtDetailLine.FindSet() then
            repeat
                CheckStockValueEntry(BETFNPriceMgtDetailLine."Item No.", BETFNPriceMgtDetailLine."Variant Code");
            until BETFNPriceMgtDetailLine.Next() = 0;
    end;

    local procedure CheckStockValueEntry(ItemNo: Code[20]; VariantCode: Code[10])
    var
        BETFNStockValueEntry: Record "BET FN Stock Value Entry";
        ReductionErr: Label 'There is an expected reduction amount for item %1 in variant %2. In this case, you will not be able to make the price correction until you have canceled the reduction.', Comment = '%1 - item no. %2 - item variant';
    begin
        if ItemNo = '' then
            exit;
        BETFNStockValueEntry.Reset();
        BETFNStockValueEntry.SetCurrentKey("Item No.");
        BETFNStockValueEntry.SetRange("Item No.", ItemNo);
        BETFNStockValueEntry.SetRange("Variant Code", VariantCode);
        BETFNStockValueEntry.CalcSums(BETFNStockValueEntry."Reduction (Expected)");
        if BETFNStockValueEntry."Reduction (Expected)" <> 0 then
            Error(ReductionErr, ItemNo, VariantCode);
    end;

    [Obsolete('Use CreatePriceMgtLocationForDetailLine(PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; var NextEntryNo: Integer) instead. This method will be removed.', '21.4')]
    procedure CreatePriceMgtLocationForDetailLine(PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        TransferRoute_LT: Record "Transfer Route";
#pragma warning disable AL0432
        PriceMgtLocation_LT: Record "BET FN Price Mgt Location";
#pragma warning restore AL0432
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        Inventory_L: Decimal;
        TransferInventory_L: Decimal;
        IsHandled: Boolean;
    begin
        // Fill location notifications (shop notifications). Creates a notifications for each location that is a shop
        // Each notification contains information about current inventory, old price, new price etc. for a single item
        IsHandled := false;
        OnBeforeFillLocationsPerPriceMgtDetailLine(PriceMgtDetailLine_PT, IsHandled);
        if IsHandled then
            exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Central Warehouse Retail" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Central Warehouse Retail"));

        Location_LT.Reset();
        Location_LT.SetRange("Use As In-Transit", false);
        Location_LT.SetRange("BET FN Advice Location", false);
        Location_LT.SetRange("BET FN Main Warehouse", false);
        Location_LT.SetRange("BET FN Shop", true);
        if Location_LT.FindSet() then begin
            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item No.", "Location Code", "Item Ledger Entry Type", "BET FN Colour", "BET FN Season", "Posting Date");
            ValueEntry_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
            ValueEntry_LT.SetRange("BET FN Colour", PriceMgtDetailLine_PT."Colour Code");

            repeat
                if not PriceMgtLocation_LT.Get(PriceMgtDetailLine_PT."Document No.",
                                               Location_LT.Code,
                                               PriceMgtDetailLine_PT."Item No.",
                                               PriceMgtDetailLine_PT."Colour Code")
                then begin
                    // Calculate inventory for location
                    Clear(Inventory_L);
                    ValueEntry_LT.SetRange("Location Code", Location_LT.Code);
                    if not ValueEntry_LT.IsEmpty() then begin
                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                        Inventory_L := ValueEntry_LT."Item Ledger Entry Quantity";
                    end;

                    // Check if transfer inventory exists
                    Clear(TransferInventory_L);
                    if TransferRoute_LT.Get(FashionSetup_LT."Central Warehouse Retail", Location_LT.Code) and
                       (TransferRoute_LT."In-Transit Code" <> '')
                    then begin
                        ValueEntry_LT.SetRange("Location Code");
                        ValueEntry_LT.SetRange("Location Code", TransferRoute_LT."In-Transit Code");
                        if not ValueEntry_LT.IsEmpty() then begin
                            ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                            TransferInventory_L := ValueEntry_LT."Item Ledger Entry Quantity";
                        end;
                    end;

                    // Create notification row if (transfer-) inventory exists
                    if (Inventory_L > 0) or (TransferInventory_L > 0) then begin
                        PriceMgtLocation_LT.Init();
                        PriceMgtLocation_LT."Document No." := PriceMgtDetailLine_PT."Document No.";
                        PriceMgtLocation_LT."Location Code" := Location_LT.Code;
                        PriceMgtLocation_LT."Item No." := PriceMgtDetailLine_PT."Item No.";
                        PriceMgtLocation_LT."Colour Code" := PriceMgtDetailLine_PT."Colour Code";
                        PriceMgtLocation_LT.Inventory := Inventory_L;
                        PriceMgtLocation_LT."Transfer Inventory" := TransferInventory_L;
                        PriceMgtLocation_LT."Current Gross Sales Price" := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)";
                        PriceMgtLocation_LT."New Gross Sales Price" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";

#pragma warning disable AL0432
                        OnBeforePriceMgtLocationInsert(PriceMgtLocation_LT, PriceMgtDetailLine_PT);
#pragma warning restore AL0432
                        PriceMgtLocation_LT.Insert();
                    end;
                end;
            until Location_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// Fill location notifications (shop notifications). Creates a notifications for each location that is a shop
    /// Each notification contains information about current inventory, old price, new price etc. for a single item
    /// </summary>
    /// <param name="PriceMgtDetailLine_PT"></param>
    /// <param name="NextEntryNo"></param>
    procedure CreatePriceNotificationForDetailLine(PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; var NextEntryNo: Integer)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PriceNotifEntry_LT: Record "BET FN Price Notif. Entry";
        Location_LT: Record Location;
        TransferRoute_LT: Record "Transfer Route";
        ValueEntry_LT: Record "Value Entry";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
        Inventory_L: Decimal;
        TransferInventory_L: Decimal;
    begin
        IsHandled := false;
        OnBeforeFillLocationsPerPriceMgtDetailLine(PriceMgtDetailLine_PT, IsHandled);

        if IsHandled then
            exit;

        IsHandled := false;

        OnBeforeFillPriceNotificationLocationsPerPriceMgtDetailLine(PriceMgtDetailLine_PT, NextEntryNo, IsHandled);

        if IsHandled then
            exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Central Warehouse Retail" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Central Warehouse Retail"));

        Location_LT.Reset();
        Location_LT.SetRange("Use As In-Transit", false);
        Location_LT.SetRange("BET FN Advice Location", false);
        Location_LT.SetRange("BET FN Main Warehouse", false);
        Location_LT.SetRange("BET FN Shop", true);
        if PriceMgtDetailLine_PT."Customer Price Group" <> '' then
            Location_LT.SetRange("BET FN Location Price Group", PriceMgtDetailLine_PT."Customer Price Group");
        if Location_LT.FindSet() then begin
            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item No.", "Location Code", "Item Ledger Entry Type", "BET FN Colour", "BET FN Season", "Posting Date");
            ValueEntry_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
            ValueEntry_LT.SetRange("BET FN Colour", PriceMgtDetailLine_PT."Colour Code");

            repeat
                PriceNotifEntry_LT.SetRange("Location Code", Location_LT.Code);
                PriceNotifEntry_LT.SetRange("Document No.", PriceMgtDetailLine_PT."Document No.");
                PriceNotifEntry_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
                PriceNotifEntry_LT.SetRange("Colour Code", PriceMgtDetailLine_PT."Colour Code");
                if PriceNotifEntry_LT.IsEmpty()
                then begin
                    // Calculate inventory for location
                    Clear(Inventory_L);
                    ValueEntry_LT.SetRange("Location Code", Location_LT.Code);
                    if not ValueEntry_LT.IsEmpty() then begin
                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                        Inventory_L := ValueEntry_LT."Item Ledger Entry Quantity";
                    end;

                    // Check if transfer inventory exists
                    Clear(TransferInventory_L);
                    if TransferRoute_LT.Get(FashionSetup_LT."Central Warehouse Retail", Location_LT.Code) and
                       (TransferRoute_LT."In-Transit Code" <> '')
                    then begin
                        ValueEntry_LT.SetRange("Location Code");
                        ValueEntry_LT.SetRange("Location Code", TransferRoute_LT."In-Transit Code");
                        if not ValueEntry_LT.IsEmpty() then begin
                            ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                            TransferInventory_L := ValueEntry_LT."Item Ledger Entry Quantity";
                        end;
                    end;

                    // Create notification row if (transfer-) inventory exists
                    if (Inventory_L > 0) or (TransferInventory_L > 0) then begin
                        PriceNotifEntry_LT.Init();
                        PriceNotifEntry_LT."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        PriceNotifEntry_LT."Document No." := PriceMgtDetailLine_PT."Document No.";
                        PriceNotifEntry_LT."Location Code" := Location_LT.Code;
                        PriceNotifEntry_LT."Item No." := PriceMgtDetailLine_PT."Item No.";
                        PriceNotifEntry_LT."Colour Code" := PriceMgtDetailLine_PT."Colour Code";
                        PriceNotifEntry_LT.Inventory := Inventory_L;
                        PriceNotifEntry_LT."Transfer Inventory" := TransferInventory_L;
                        PriceNotifEntry_LT."Current Gross Sales Price" := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)";
                        PriceNotifEntry_LT."New Gross Sales Price" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";
                        PriceNotifEntry_LT.Status := PriceNotifEntry_LT.Status::Open;
                        PriceNotifEntry_LT."Reduction Date" := PriceMgtDetailLine_PT."Reduction Date";
                        OnBeforePriceNotifEntryInsert(PriceNotifEntry_LT, PriceMgtDetailLine_PT);
                        PriceNotifEntry_LT.Insert();
                    end;
                end;
            until Location_LT.Next() = 0;
        end;
    end;

    procedure CheckIfZeroPosting(PriceManagement_PT: Record "BET FN Price Mgt Header"): Boolean
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        ConfirmManagement: Codeunit "Confirm Management";
        PerformItemReductionQst: Label 'This document contain items which will be reduced to 0.\\Is this correct and shall the reduction be performed?';
    begin
        // Check if new sales price = 0 for item exists 
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        PriceMgtDetailLine_LT.SetRange(Value, 0);
        if not PriceMgtDetailLine_LT.IsEmpty() then
            if not HideDialog_G then
                if not ConfirmManagement.GetResponse(PerformItemReductionQst, false) then
                    exit(false)
                else
                    exit(true)
            else
                exit(false)
        else
            exit(true);
    end;

    procedure SetHideValidationDialog(Set_P: Boolean)
    begin
        HideDialog_G := Set_P;
    end;

    /// <summary>
    /// Create price management for item
    /// </summary>
    /// <param name="Item_PT"></param>
    procedure CreatePriceMgtFromItem(Item_PT: Record Item)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        PriceManagement_LT: Record "BET FN Price Mgt Header";
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        CreateRedLines_LR: Report "BET FN Create Price Mgt Lns";
        ItemIsAlreadyInAnotherPriceManagementDocumentMsg: Label 'Item %1 is already recorded in Price Management document %2 line %3.', Comment = '%1 %2 %3';
    begin
        Item_PT.SetRecFilter();
        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetCurrentKey("Item No.", "Colour Code");
        PriceManagementLine_LT.SetRange("Item No.", Item_PT."No.");

        // Check if item is alread in another price management documnent
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
        if ColoursAssigned_LT.FindSet() then
            repeat
                PriceManagementLine_LT.SetRange("Colour Code", ColoursAssigned_LT."Colour Code");
                if PriceManagementLine_LT.FindFirst() then
                    Error(ItemIsAlreadyInAnotherPriceManagementDocumentMsg, Item_PT."No.", PriceManagementLine_LT."Document No.", PriceManagementLine_LT."Line No.");

            until ColoursAssigned_LT.Next() = 0
        else
            if PriceManagementLine_LT.FindFirst() then
                Error(ItemIsAlreadyInAnotherPriceManagementDocumentMsg, Item_PT."No.", PriceManagementLine_LT."Document No.", PriceManagementLine_LT."Line No.");

        // Create header
        PriceManagement_LT.Reset();
        PriceManagement_LT.Init();
        PriceManagement_LT."No." := '';
        PriceManagement_LT.Insert(true);

        PriceManagement_LT.Find();
        PriceManagement_LT.SetRecFilter();

        // Create lines
        CreateRedLines_LR.SetTableView(PriceManagement_LT);
        CreateRedLines_LR.SetTableView(Item_PT);
        CreateRedLines_LR.UseRequestPage(false);
        CreateRedLines_LR.RunModal();

        Page.Run(Page::"BET FN Price Mgt", PriceManagement_LT);
    end;

    local procedure UpdatePriceTable(var PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; var Item: Record Item; var VATPostingSetup: Record "VAT Posting Setup"; var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CustomerPriceGroup: Record "Customer Price Group")
    begin
        UpdatePriceTableV16(PriceMgtDetailLine, Item, VATPostingSetup, BETFNPriceMgtLine, PriceMgtSalesPriceList, CustomerPriceGroup)
    end;

    local procedure UpdatePriceTableV16(var BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; var Item: Record Item; var VATPostingSetup: Record "VAT Posting Setup"; var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CustomerPriceGroup: Record "Customer Price Group")
    begin
        if not BETFNPriceMgtDetailLine."Change Sales Price Table" then
            exit;

        // Set Ending Date for Customer Price Group
        if (BETFNPriceMgtLine."Document No." <> BETFNPriceMgtDetailLine."Document No.") and (BETFNPriceMgtLine."Line No." <> BETFNPriceMgtDetailLine."Line No.") then
            BETFNPriceMgtLine.Get(BETFNPriceMgtDetailLine."Document No.", BETFNPriceMgtDetailLine."Line No.");
        SetEndingDateOnExistingPriceListLines(BETFNPriceMgtDetailLine, BETFNPriceMgtLine);

        // Create or modify Sales Price lines
        if Item."No." <> BETFNPriceMgtDetailLine."Item No." then
            Item.Get(BETFNPriceMgtDetailLine."Item No.");
        CreateOrUpdatePriceListLines(BETFNPriceMgtDetailLine, BETFNPriceMgtLine, Item, VATPostingSetup, PriceMgtSalesPriceList, CustomerPriceGroup);
    end;

    local procedure CreateOrUpdatePriceListLines(BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; Item: Record Item; VATPostingSetup: Record "VAT Posting Setup"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CustomerPriceGroup: Record "Customer Price Group")
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        IsHandled: Boolean;
        VariantCode: Code[10];
    begin
        OnBeforeCreateOrUpdatePriceListLines(BETFNPriceMgtDetailLine, BETFNPriceMgtLine, Item, VATPostingSetup, PriceMgtSalesPriceList, CustomerPriceGroup, IsHandled);
        if IsHandled then
            exit;

        // Get variant code for creation
        if BETFNPriceMgtLine."All Variants Included" then
            if not CheckNewVariantPrices(BETFNPriceMgtDetailLine) then
                VariantCode := BETFNPriceMgtDetailLine."Variant Code"
            else
                VariantCode := ''
        else
            VariantCode := BETFNPriceMgtDetailLine."Variant Code";

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", Enum::"Price Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNPriceMgtDetailLine."Customer Price Group");
        PriceListLine.SetRange("Currency Code", CustomerPriceGroup."BET FN Currency Code");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", BETFNPriceMgtDetailLine."Item No.");
        PriceListLine.SetFilter("Variant Code", '%1|%2', '', BETFNPriceMgtDetailLine."Variant Code");
        PriceListLine.SetRange("Starting Date", 0D, BETFNPriceMgtDetailLine."Reduction Date");
        PriceListLine.SetFilter("Ending Date", '%1|>=%2', 0D, BETFNPriceMgtDetailLine."Reduction Date");
        OnBeforePriceLineExists(PriceListLine, BETFNPriceMgtDetailLine, BETFNPriceMgtLine, Item, VATPostingSetup, PriceMgtSalesPriceList, CustomerPriceGroup);
        if not PriceListLine.FindLast() then begin
            // Price not existing -> create price line
            CreateSalesPriceListHeader(PriceListHeader,
                                        PriceMgtSalesPriceList,
                                        CustomerPriceGroup."BET FN Currency Code",
                                        Enum::"Price Source Type"::"Customer Price Group",
                                        BETFNPriceMgtDetailLine."Customer Price Group",
                                        BETFNPriceMgtDetailLine."Reduction Date",
                                        Enum::"BET FN Price List Source Type"::"Price Management", // BET FN Source Type
                                        BETFNPriceMgtDetailLine."Document No.", // BET FN Source No
                                        BETFNPriceMgtDetailLine."Line No.", // BET FN Source Line No
                                        BETFNPriceMgtDetailLine.SystemId // BET FN Source ID
                                        );
            CreateSalesPriceListLine(PriceListHeader,
                                        BETFNPriceMgtDetailLine."Item No.",
                                        VariantCode, Item."Base Unit of Measure",
                                        CustomerPriceGroup."BET FN Currency Code",
                                        PriceListHeader."Source Type"::"Customer Price Group",
                                        BETFNPriceMgtDetailLine."Customer Price Group",
                                        BETFNPriceMgtDetailLine."Reduction Date",
                                        BETFNPriceMgtDetailLine."New Gross Sales Price (LCY)",
                                        BETFNPriceMgtDetailLine."New Label Price (LCY)",
                                        CustomerPriceGroup."Price Includes VAT",
                                        Enum::"BET FN Price List Source Type"::"Price Management", // BET FN Source Type
                                        BETFNPriceMgtDetailLine."Document No.", // BET FN Source No
                                        BETFNPriceMgtDetailLine."Line No.", // BET FN Source Line No
                                        BETFNPriceMgtDetailLine.SystemId // BET FN Source ID
                                        );

        end else
            if (PriceListLine."Starting Date" = BETFNPriceMgtDetailLine."Reduction Date") then begin
                // CAUTION: the function CheckNewVariantPrices returns true if there are no different variant prices
                if not CheckNewVariantPrices(BETFNPriceMgtDetailLine) then begin
                    // Keep & update existing price line if variant-specific prices have not been defined. Calculate VAT if neccessary.
                    if not PriceListLine."Price Includes VAT" then begin
                        if (VATPostingSetup."VAT Bus. Posting Group" <> Item."VAT Bus. Posting Gr. (Price)") and (VATPostingSetup."VAT Prod. Posting Group" <> Item."VAT Prod. Posting Group") then
                            VATPostingSetup.Get(Item."VAT Bus. Posting Gr. (Price)", Item."VAT Prod. Posting Group");

                        if VATPostingSetup."VAT Calculation Type" = VATPostingSetup."VAT Calculation Type"::"Normal VAT" then
                            PriceListLine."Unit Price" := Round(BETFNPriceMgtDetailLine."New Gross Sales Price (LCY)" /
                                                            (1 + VATPostingSetup."VAT %" / 100), 0.00001);
                    end else
                        PriceListLine."Unit Price" := BETFNPriceMgtDetailLine."New Gross Sales Price (LCY)";
                    OnBeforeModifyPriceListLine(PriceListLine, BETFNPriceMgtLine, BETFNPriceMgtDetailLine, VATPostingSetup, CustomerPriceGroup, PriceMgtSalesPriceList, Item);
                    PriceListLine.Modify(true);
                end;
            end else begin
                // Individual variant price existing -> create new price line
                CreateSalesPriceListHeader(PriceListHeader,
                                            PriceMgtSalesPriceList,
                                            CustomerPriceGroup."BET FN Currency Code",
                                            Enum::"Price Source Type"::"Customer Price Group",
                                            BETFNPriceMgtDetailLine."Customer Price Group",
                                            BETFNPriceMgtDetailLine."Reduction Date",
                                            Enum::"BET FN Price List Source Type"::"Price Management", // BET FN Source Type
                                            BETFNPriceMgtDetailLine."Document No.", // BET FN Source No
                                            BETFNPriceMgtDetailLine."Line No.", // BET FN Source Line No
                                            BETFNPriceMgtDetailLine.SystemId // BET FN Source ID
                                            );
                CreateSalesPriceListLine(PriceListHeader,
                                            BETFNPriceMgtDetailLine."Item No.",
                                            VariantCode,
                                            Item."Base Unit of Measure",
                                            CustomerPriceGroup."BET FN Currency Code",
                                            Enum::"Price Source Type"::"Customer Price Group",
                                            CustomerPriceGroup.Code,
                                            BETFNPriceMgtDetailLine."Reduction Date",
                                            BETFNPriceMgtDetailLine."New Gross Sales Price (LCY)",
                                            BETFNPriceMgtDetailLine."New Label Price (LCY)",
                                            CustomerPriceGroup."Price Includes VAT",
                                            Enum::"BET FN Price List Source Type"::"Price Management", // BET FN Source Type
                                                 BETFNPriceMgtDetailLine."Document No.", // BET FN Source No
                                            BETFNPriceMgtDetailLine."Line No.", // BET FN Source Line No
                                            BETFNPriceMgtDetailLine.SystemId // BET FN Source ID
                                            );
            end;
    end;

    local procedure CreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
    StartingDate: Date;
    GrSalesPrice: Decimal;
    SuggestedRetailPrice: Decimal; PriceIncludesVAT: Boolean; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    var
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        IsHandled: Boolean;
        NextLineNo: Integer;
    begin
        IsHandled := false;
        OnBeforeCreateSalesPriceListLine(PriceListHeader, ItemNo, VariantCode, UOMCode, CurrencyCode, PriceSourceType, SourceNo, StartingDate, GrSalesPrice, SuggestedRetailPrice, IsHandled, PriceIncludesVAT, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
        OnBeforeCreateSalesPriceListLineEx(PriceListHeader, ItemNo, VariantCode, UOMCode, CurrencyCode, PriceSourceType, SourceNo, StartingDate, GrSalesPrice, SuggestedRetailPrice, IsHandled, PriceIncludesVAT, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
        if IsHandled then
            exit;

        // use gross sales price if suggested retail price is zero
        if SuggestedRetailPrice <= 0 then
            SuggestedRetailPrice := GrSalesPrice;

        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                    NextLineNo, // LineNo = 0
                                    PriceListHeader.Code, // PriceListCode
                                    PriceListLine."Price Type"::Sale, // PriceType
                                    PriceSourceType, // SourceType
                                    '', // ParentSourceNo
                                    SourceNo, // SourceNo
                                    PriceListLine."Amount Type"::Price, // AmountType
                                    PriceListLine."Asset Type"::Item, // AssetType
                                    ItemNo, // AssetNo
                                    VariantCode, // VariantCode
                                    StartingDate, // StartingDate
                                    0D, // EndingDate
                                    GrSalesPrice, // PriceValue
                                    0, // DiscountValue
                                    PriceListHeader.Status,
                                    CurrencyCode, // CurrencyCode
                                    UOMCode, // Unit of Measure Code
                                    SuggestedRetailPrice, // Suggested Retail Price
                                    PriceIncludesVAT, // Price Including VAT
                                    BETFNSourceType, // BET FN Source Type
                                    BETFNSourceNo, // BET FN Source No
                                    BETFNSourceLineNo, // BET FN Source Line No
                                    BETFNSourceId // BET FN Source ID
                                    );
        OnAfterCreateSalesPriceListLine(PriceListHeader, PriceListLine);
    end;

    local procedure CreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20]; StartingDate: Date; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        Description: Text[250];
        IsHandled: Boolean;
    begin
        OnBeforeCreateSalesPriceListHeader(PriceListHeader, Description, PriceMgtSalesPriceList, CurrencyCode, PriceSourceType, SourceNo, StartingDate);
        OnBeforeCreateSalesPriceListHeaderEx(PriceListHeader, PriceMgtSalesPriceList, CurrencyCode, PriceSourceType, SourceNo, StartingDate, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId, IsHandled);
        if IsHandled then
            exit;

        case PriceMgtSalesPriceList of
            PriceMgtSalesPriceList::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceListHeader."Price Type"::Sale, PriceListHeader."Source Group"::Customer, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr, DefaultPriceListCode, SalesReceivablesSetup.TableCaption)
                end;
            PriceMgtSalesPriceList::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                            Description,
                                                            Enum::"Price Source Group"::Customer,
                                                            PriceSourceType,
                                                            SourceNo,
                                                            Enum::"Price Type"::Sale,
                                                            CurrencyCode,
                                                            StartingDate,
                                                            0D,
                                                            Enum::"Price Status"::Draft,
                                                            Enum::"Price Amount Type"::Price,
                                                            false,
                                                            BETFNSourceType, // BET FN Source Type
                                                            BETFNSourceNo, // BET FN Source No
                                                            BETFNSourceLineNo, // BET FN Source Line No
                                                            BETFNSourceId, // BET FN Source ID
                                                            false);
            PriceMgtSalesPriceList::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                        Enum::"Price Source Group"::Customer,
                                        PriceSourceType,
                                        SourceNo,
                                        Enum::"Price Type"::Sale,
                                        CurrencyCode,
                                        StartingDate,
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Customer,
                                                                PriceSourceType,
                                                                SourceNo,
                                                                Enum::"Price Type"::Sale,
                                                                CurrencyCode,
                                                                StartingDate,
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                BETFNSourceType, // BET FN Source Type
                                                                BETFNSourceNo, // BET FN Source No
                                                                BETFNSourceLineNo, // BET FN Source Line No
                                                                BETFNSourceId, // BET FN Source ID
                                                                false);
            else
                OnCreateSalesPriceListHeaderPriceListType(PriceListHeader, Description, PriceMgtSalesPriceList, CurrencyCode, PriceSourceType, SourceNo, StartingDate);
        end;

        OnAfterCreateSalesPriceListHeader(PriceListHeader, PriceMgtSalesPriceList, CurrencyCode, PriceSourceType, SourceNo, StartingDate);
    end;

    local procedure SetEndingDateOnExistingPriceListLines(BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; BETFNPriceMgtLine: Record "BET FN Price Mgt Line")
    var
        PriceListHeader: Record "Price List Header";
        TempPriceListHeader: Record "Price List Header" temporary;
        PriceListLine: Record "Price List Line";
        PriceListLine2: Record "Price List Line";
        BETFNC7017PrLiManagemManEH: Codeunit "BET FN C7017PrLiManagemManEH";
        PriceListManagement: Codeunit "Price List Management";
        EndingDate: Date;
        RecordNoTemporaryErr: Label 'The variable ''%1'' of record ''%2'' must be temporary.';
    begin
        PriceListLine.Reset();
        PriceListLine.SetCurrentKey("Price List Code", "Line No.");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", Enum::"Price Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNPriceMgtDetailLine."Customer Price Group");
        // PriceListLine.SetRange("Currency Code", CustomerPriceGroup."BET FN Currency Code");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", BETFNPriceMgtDetailLine."Item No.");
        if not BETFNPriceMgtLine."All Variants Included" then
            PriceListLine.SetRange("Variant Code", BETFNPriceMgtDetailLine."Variant Code")
        else
            PriceListLine.SetFilter("Variant Code", '%1|%2', '', BETFNPriceMgtDetailLine."Variant Code");
        PriceListLine.SetFilter("Starting Date", '<%1', BETFNPriceMgtDetailLine."Reduction Date");
        PriceListLine.SetFilter("Ending Date", '%1|>=%2', 0D, BETFNPriceMgtDetailLine."Reduction Date");
        if PriceListLine.FindSet(true) then begin
            if not TempPriceListHeader.IsTemporary then
                Error(RecordNoTemporaryErr, 'TempPriceListHeader', TempPriceListHeader.TableCaption);

            TempPriceListHeader.Reset();
            TempPriceListHeader.DeleteAll();

            repeat
                PriceListLine2 := PriceListLine;

                if PriceListLine."Price List Code" <> PriceListHeader.Code then
                    PriceListHeader.Get(PriceListLine."Price List Code");

                // update ending price if allowed
                EndingDate := CalcDate('<-1D>', BETFNPriceMgtDetailLine."Reduction Date");
                if (PriceListHeader."Ending Date" = EndingDate) or (PriceListHeader."Allow Updating Defaults") then begin
                    PriceListLine.Validate("Ending Date", EndingDate);
                    PriceListLine.Modify(true);

                    // CAUTION: if the current price is active, it must be kept active!! Otherwise the current price may not be valid until the new price gets valid
                    if not TempPriceListHeader.Get(PriceListHeader.Code) and (PriceListLine2.Status <> PriceListLine.Status) and (PriceListLine2.Status = PriceListLine2.Status::Active) then begin
                        TempPriceListHeader := PriceListHeader;
                        TempPriceListHeader.Insert();
                    end;
                end;
            until PriceListLine.Next() = 0;

            TempPriceListHeader.Reset();

            if TempPriceListHeader.Find('-') then begin
                BindSubscription(BETFNC7017PrLiManagemManEH);

                repeat
                    PriceListHeader.Get(TempPriceListHeader.Code);  // must exist
                    PriceListManagement.ActivateDraftLines(PriceListHeader);
                until TempPriceListHeader.Next() = 0;

                UnbindSubscription(BETFNC7017PrLiManagemManEH);
            end;
        end;
    end;

    procedure GetLastEntryNo(PriceManagementLine_PT: Record "BET FN Price Mgt Line"): Integer
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagementLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceManagementLine_PT."Line No.");
        if PriceMgtDetailLine_LT.FindLast() then
            exit(PriceMgtDetailLine_LT."Entry No.");
        exit(0);
    end;

    /// <summary>
    /// Check if all variants have the same sale price or individual variant prices exist.
    /// </summary>
    /// <param name="PriceManagementLine"></param>
    /// <returns>true if viariant-specifig prices exist</returns>
    procedure CheckVariantPrices(var PriceManagementLine: Record "BET FN Price Mgt Line"): Boolean
    var
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        TempSalesLine: Record "Sales Line" temporary;
        SalesPriceCalcFunctions: Codeunit "BET FN Sales Price Calc Funcs";
        IsHandled: Boolean;
        VariantPriceExists: Boolean;
    begin

        IsHandled := false;
        OnBeforeCheckVariantPrices(PriceManagementLine, VariantPriceExists, IsHandled);
        if IsHandled then
            exit(VariantPriceExists);

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", PriceManagementLine."Customer Price Group");
        PriceListLine.SetRange("Asset No.", PriceManagementLine."Item No.");
        PriceListLine.SetFilter("Starting Date", '<%1', PriceManagementLine."Reduction Date");
        PriceListLine.SetFilter("Ending Date", '%1|>=%2', 0D, PriceManagementLine."Reduction Date");
        PriceListLine.SetFilter("Variant Code", '<>%1', '');
        PriceListLine.SetRange(Status, PriceListLine.Status::Active);
        VariantPriceExists := not PriceListLine.IsEmpty();

        SalesPriceCalcFunctions.GetSalesPrice_FN(TempSalesLine, '', PriceManagementLine."Item No.", ItemVariant, '', '', '',
                                              PriceManagementLine."Customer Price Group", WorkDate());
        PriceManagementLine."Curr. Gross Sales Price (LCY)" := Round(TempSalesLine."Unit Price");

        exit(VariantPriceExists);
    end;

    procedure CheckNewVariantPrices(var PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"): Boolean
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
    begin
        // Check if all variants have the same new sale price or individual variant prices exist.
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceMgtDetailLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceMgtDetailLine_PT."Line No.");
        PriceMgtDetailLine_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        PriceMgtDetailLine_LT.SetFilter("Entry No.", '<>%1', PriceMgtDetailLine_PT."Entry No.");
        PriceMgtDetailLine_LT.SetFilter("New Gross Sales Price (LCY)", '<>%1', PriceMgtDetailLine_PT."New Gross Sales Price (LCY)");
        exit(PriceMgtDetailLine_LT.IsEmpty());
    end;

    procedure CheckVariantsIncluded(var PriceManagementLine_PT: Record "BET FN Price Mgt Line"): Boolean
    var
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        ItemVariant_LT: Record "Item Variant";
    begin
        // Check if all variants are included in price management
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", PriceManagementLine_PT."Item No.");
        if ItemVariant_LT.FindSet() then
            repeat
                PriceMgtDetailLine_LT.Reset();
                PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagementLine_PT."Document No.");
                PriceMgtDetailLine_LT.SetRange("Line No.", PriceManagementLine_PT."Line No.");
                PriceMgtDetailLine_LT.SetRange("Item No.", PriceManagementLine_PT."Item No.");
                PriceMgtDetailLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                if PriceMgtDetailLine_LT.IsEmpty() then
                    exit(false);
            until ItemVariant_LT.Next() = 0;
        exit(true);
    end;

    procedure CreatePriceMatrixFromPriceLine(PriceMgtLine_PT: Record "BET FN Price Mgt Line")
    var
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        PriceManagementMatrix_LP: Page "BET FN Price Mgt Matrix";
    begin
        CalcPriceMatrix(PriceMgtLine_PT, TempMatrixBuffer_LTT);

        PriceManagementMatrix_LP.SetTableView(TempMatrixBuffer_LTT);
        PriceManagementMatrix_LP.Run();
    end;

    procedure CalcPriceMatrix(PriceMgtLine_PT: Record "BET FN Price Mgt Line"; var MatrixBuffer_PTT: Record "BET FN Matrix Buffer" temporary)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        TempColoursAssigned_LTT: Record "BET FN Colours Assigned" temporary;
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        TempSizeRunsAssigned_LTT: Record "BET FN Size Runs Assigned" temporary;
        Item_LT: Record Item;
        EntryNo_L: Integer;
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceMgtLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceMgtLine_PT."Line No.");
        Item_LT.Get(PriceMgtLine_PT."Item No.");
        Clear(EntryNo_L);

        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", PriceMgtLine_PT."Item No.");
        if ColoursAssigned_LT.FindSet() then
            repeat
                PriceMgtDetailLine_LT.SetRange("Colour Code", ColoursAssigned_LT."Colour Code");
                if not PriceMgtDetailLine_LT.IsEmpty() then begin
                    TempColoursAssigned_LTT.Init();
                    TempColoursAssigned_LTT.TransferFields(ColoursAssigned_LT);
                    TempColoursAssigned_LTT.Insert();
                end;
            until ColoursAssigned_LT.Next() = 0;

        PriceMgtDetailLine_LT.SetRange("Colour Code");

        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", PriceMgtLine_PT."Item No.");
        if SizeRunsAssigned_LT.FindSet() then
            repeat
                PriceMgtDetailLine_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if not PriceMgtDetailLine_LT.IsEmpty() then begin
                    TempSizeRunsAssigned_LTT.Init();
                    TempSizeRunsAssigned_LTT.TransferFields(SizeRunsAssigned_LT);
                    TempSizeRunsAssigned_LTT.Insert();
                end;
            until SizeRunsAssigned_LT.Next() = 0;

        PriceMgtDetailLine_LT.SetRange("Size Run");

        EntryNo_L := 0;

        TempColoursAssigned_LTT.Reset();
        if TempColoursAssigned_LTT.FindSet() then
            repeat
                PriceMgtDetailLine_LT.SetRange("Colour Code", TempColoursAssigned_LTT."Colour Code");
                TempSizeRunsAssigned_LTT.Reset();
                TempSizeRunsAssigned_LTT.SetCurrentKey("Item No.", "Size Run Group Sequence");
                if TempSizeRunsAssigned_LTT.FindSet() then
                    repeat
                        PriceMgtDetailLine_LT.SetRange("Size Run", TempSizeRunsAssigned_LTT."Size Run");
                        if PriceMgtDetailLine_LT.FindSet() then
                            repeat
                                InsertHeaderIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_LT, EntryNo_L, TempSizeRunsAssigned_LTT."Size Run Group");
                                InsertOldPriceIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_LT, EntryNo_L, TempSizeRunsAssigned_LTT."Size Run Group");
                                InsertNewPriceIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_LT, EntryNo_L, TempSizeRunsAssigned_LTT."Size Run Group");
                                InsertFooterIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_LT, EntryNo_L, TempSizeRunsAssigned_LTT."Size Run Group");
                            until PriceMgtDetailLine_LT.Next() = 0;
                    until TempSizeRunsAssigned_LTT.Next() = 0;
            until TempColoursAssigned_LTT.Next() = 0;
    end;

    procedure InsertHeaderIntoPriceMatrix(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; var EntryNo_P: Integer; SizeRunGroup_P: Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ColourTxt: Label '        Colour: ';
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        MatrixBuffer_PTT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");
        MatrixBuffer_PTT.SetRange("Description 3", SizeRunGroup_P);
        MatrixBuffer_PTT.SetRange("Source Subtype", 2);
        if not MatrixBuffer_PTT.FindSet(true) then begin
            ColoursAssigned_LT.Get(PriceMgtDetailLine_PT."Item No.", PriceMgtDetailLine_PT."Colour Code");
            MatrixBuffer_PTT.Init();
            EntryNo_P := EntryNo_P + 1;
            MatrixBuffer_PTT."Entry No." := EntryNo_P;
            MatrixBuffer_PTT.Description := ColourTxt + ColoursAssigned_LT."Colour Description";
            MatrixBuffer_PTT."Description 3" := SizeRunGroup_P;
            MatrixBuffer_PTT."Source Subtype" := 2;
            MatrixBuffer_PTT."Line Type" := MatrixBuffer_PTT."Line Type"::Price;
            MatrixBuffer_PTT."Item No." := PriceMgtDetailLine_PT."Item No.";
            MatrixBuffer_PTT.Colour := PriceMgtDetailLine_PT."Colour Code";
            MatrixBuffer_PTT."Size Run" := PriceMgtDetailLine_PT."Size Run";

            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);

            MatrixBuffer_PTT.Insert();
        end;
    end;

    procedure InsertOldPriceIntoPriceMatrix(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; var EntryNo_P: Integer; SizeRunGroup_P: Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        OldPriceTxt: Label 'Old Price';
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        MatrixBuffer_PTT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");
        MatrixBuffer_PTT.SetRange("Description 3", SizeRunGroup_P);
        MatrixBuffer_PTT.SetRange("Size Run", PriceMgtDetailLine_PT."Size Run");
        MatrixBuffer_PTT.SetRange("Source Subtype", 0);
        if MatrixBuffer_PTT.FindSet(true) then begin
            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);
            MatrixBuffer_PTT.Modify();
        end else begin
            ColoursAssigned_LT.Get(PriceMgtDetailLine_PT."Item No.", PriceMgtDetailLine_PT."Colour Code");
            MatrixBuffer_PTT.Init();
            EntryNo_P := EntryNo_P + 1;
            MatrixBuffer_PTT."Entry No." := EntryNo_P;
            MatrixBuffer_PTT.Description := OldPriceTxt;
            MatrixBuffer_PTT."Description 2" := PriceMgtDetailLine_PT."Size Run";
            MatrixBuffer_PTT."Description 3" := SizeRunGroup_P;
            MatrixBuffer_PTT."Source Subtype" := 0;  // old price line
            MatrixBuffer_PTT."Line Type" := MatrixBuffer_PTT."Line Type"::Price;
            MatrixBuffer_PTT."Item No." := PriceMgtDetailLine_PT."Item No.";
            MatrixBuffer_PTT.Colour := PriceMgtDetailLine_PT."Colour Code";
            MatrixBuffer_PTT."Size Run" := PriceMgtDetailLine_PT."Size Run";
            MatrixBuffer_PTT.Price := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)";

            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);

            MatrixBuffer_PTT.Insert();
        end;
    end;

    procedure InsertNewPriceIntoPriceMatrix(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; var EntryNo_P: Integer; SizeRunGroup_P: Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        NewPriceTxt: Label 'New Price';
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        MatrixBuffer_PTT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");
        MatrixBuffer_PTT.SetRange("Description 3", SizeRunGroup_P);
        MatrixBuffer_PTT.SetRange("Size Run", PriceMgtDetailLine_PT."Size Run");
        MatrixBuffer_PTT.SetRange("Source Subtype", 1);
        if MatrixBuffer_PTT.FindSet(true) then begin
            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);
            MatrixBuffer_PTT.Modify();
        end else begin
            ColoursAssigned_LT.Get(PriceMgtDetailLine_PT."Item No.", PriceMgtDetailLine_PT."Colour Code");
            MatrixBuffer_PTT.Init();
            EntryNo_P := EntryNo_P + 1;
            MatrixBuffer_PTT."Entry No." := EntryNo_P;
            MatrixBuffer_PTT.Description := NewPriceTxt;
            MatrixBuffer_PTT."Description 2" := PriceMgtDetailLine_PT."Size Run";
            MatrixBuffer_PTT."Description 3" := SizeRunGroup_P;
            MatrixBuffer_PTT."Source Subtype" := 1;  // new price line
            MatrixBuffer_PTT."Line Type" := MatrixBuffer_PTT."Line Type"::Price;
            MatrixBuffer_PTT."Item No." := PriceMgtDetailLine_PT."Item No.";
            MatrixBuffer_PTT.Colour := PriceMgtDetailLine_PT."Colour Code";
            MatrixBuffer_PTT."Size Run" := PriceMgtDetailLine_PT."Size Run";
            MatrixBuffer_PTT.Price := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";

            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);

            OnBeforeInsertNewPriceIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_PT);
            MatrixBuffer_PTT.Insert();
        end;
    end;

    procedure InsertFooterIntoPriceMatrix(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line"; var EntryNo_P: Integer; SizeRunGroup_P: Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        MatrixBuffer_PTT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");
        MatrixBuffer_PTT.SetRange("Description 3", SizeRunGroup_P);
        MatrixBuffer_PTT.SetRange("Size Run", PriceMgtDetailLine_PT."Size Run");
        MatrixBuffer_PTT.SetRange("Source Subtype", 3);
        if not MatrixBuffer_PTT.FindSet(true) then begin
            ColoursAssigned_LT.Get(PriceMgtDetailLine_PT."Item No.", PriceMgtDetailLine_PT."Colour Code");
            MatrixBuffer_PTT.Init();
            EntryNo_P := EntryNo_P + 1;
            MatrixBuffer_PTT."Entry No." := EntryNo_P;
            MatrixBuffer_PTT.Description := '';
            MatrixBuffer_PTT."Description 3" := SizeRunGroup_P;
            MatrixBuffer_PTT."Source Subtype" := 3;  // Footer
            MatrixBuffer_PTT."Line Type" := MatrixBuffer_PTT."Line Type"::Price;
            MatrixBuffer_PTT."Item No." := PriceMgtDetailLine_PT."Item No.";
            MatrixBuffer_PTT.Colour := PriceMgtDetailLine_PT."Colour Code";
            MatrixBuffer_PTT."Size Run" := PriceMgtDetailLine_PT."Size Run";

            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);

            MatrixBuffer_PTT.Insert();
        end;
    end;

    procedure SetSizePrice(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "BET FN Price Mgt Detail Line")
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        IsHandled: Boolean;
        Value_L: Code[10];
        FieldNo_L: Integer;
    begin
        IsHandled := false;
        OnBeforeSetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT, IsHandled);
        if IsHandled then
            exit;

        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", PriceMgtDetailLine_PT."Size Run");
        if SizesAssigned_LT.FindSet() then begin
            RecRef_LTR.GetTable(MatrixBuffer_PTT);
            Clear(FieldNo_L);
            FieldNo_L := MatrixBuffer_PTT.FieldNo("Field 1");
            repeat
                if SizesAssigned_LT.Size = PriceMgtDetailLine_PT."Size Code" then begin
                    Clear(MatrixMgt_LC);
                    FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                    if MatrixBuffer_PTT."Source Subtype" = 0 then
                        Value_L := Format(PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)")
                    else
                        if MatrixBuffer_PTT."Source Subtype" = 1 then
                            Value_L := Format(PriceMgtDetailLine_PT."New Gross Sales Price (LCY)");
                    MatrixMgt_LC.FormatValue(Value_L, false);
                    FieldRef_L.Value(Value_L);
                    RecRef_LTR.SetTable(MatrixBuffer_PTT);
                end;
                FieldNo_L := FieldNo_L + 1;
            until (SizesAssigned_LT.Size = PriceMgtDetailLine_PT."Size Code") or (SizesAssigned_LT.Next() = 0);
        end;

        OnAfterSetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);
    end;

    procedure DisbandPriceMatrixIntoDetLine(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer"; PriceMgtLine_PT: Record "BET FN Price Mgt Line")
    var
        PriceMgtDetailLine2_LT: Record "BET FN Price Mgt Detail Line";
        PriceMgtDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        IsHandled: Boolean;
        FieldNo_L: Integer;
        PercentageValue: Decimal;
        ItemVariantNotFoundErr: Label 'The Item Variant for Item %1 in %2 %3, %4 %5 and %6 %7 could not be found.', Comment = '%1 %2 %3 %4 %5 %6 %7';
    begin

        IsHandled := false;
        OnBeforeDisbandPriceMatrixIntoDetLine(MatrixBuffer_PTT, PriceMgtLine_PT, IsHandled);
        if IsHandled then
            exit;

        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Line Type", MatrixBuffer_PTT."Line Type"::Price);
        MatrixBuffer_PTT.SetRange("Line Modified", true);
        MatrixBuffer_PTT.SetRange("Source Subtype", 1);
        if MatrixBuffer_PTT.FindSet() then
            repeat
                RecRef_LTR.GetTable(MatrixBuffer_PTT);
                Clear(FieldNo_L);
                FieldNo_L := MatrixBuffer_PTT.FieldNo("Field 1");

                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
                SizesAssigned_LT.SetRange("Size Run", MatrixBuffer_PTT."Size Run");
                if SizesAssigned_LT.FindSet() then
                    repeat
                        if CheckIfOldPriceExist(MatrixBuffer_PTT, FieldNo_L) then begin
                            FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                            PriceMgtDetailLine_LT.Reset();
                            PriceMgtDetailLine_LT.SetRange("Document No.", PriceMgtLine_PT."Document No.");
                            PriceMgtDetailLine_LT.SetRange("Line No.", PriceMgtLine_PT."Line No.");
                            PriceMgtDetailLine_LT.SetRange("Item No.", MatrixBuffer_PTT."Item No.");
                            PriceMgtDetailLine_LT.SetRange("Size Run", MatrixBuffer_PTT."Size Run");
                            PriceMgtDetailLine_LT.SetRange("Size Code", SizesAssigned_LT.Size);
                            PriceMgtDetailLine_LT.SetRange("Colour Code", MatrixBuffer_PTT.Colour);
                            if PriceMgtDetailLine_LT.FindSet() then begin
                                PriceMgtDetailLine2_LT.Get(PriceMgtDetailLine_LT."Document No.", PriceMgtDetailLine_LT."Line No.", PriceMgtDetailLine_LT."Entry No.");
                                if PriceMgtLine_PT."Reduction Method" <> PriceMgtLine_PT."Reduction Method"::"Reduction %" then
                                    Evaluate(PriceMgtDetailLine2_LT.Value, Format(FieldRef_L))
                                else begin
                                    Evaluate(PercentageValue, Format(FieldRef_L));
                                    PriceMgtDetailLine2_LT.Value := (PriceMgtLine_PT."Curr. Gross Sales Price (LCY)" - PercentageValue) / PercentageValue * 100;
                                end;
                                RecalcDetailLine(PriceMgtDetailLine2_LT, PriceMgtLine_PT);

                                OnBeforeModifyDetailLine(PriceMgtLine_PT, PriceMgtDetailLine2_LT);

                                PriceMgtDetailLine2_LT.Modify();
                            end else
                                Error(ItemVariantNotFoundErr,
                                                 MatrixBuffer_PTT."Item No.",
                                                 SizesAssigned_LT.FieldCaption("Size Run"),
                                                 MatrixBuffer_PTT."Size Run",
                                                 SizesAssigned_LT.FieldCaption(Size),
                                                 SizesAssigned_LT.Size,
                                                 MatrixBuffer_PTT.FieldCaption(Colour),
                                                 MatrixBuffer_PTT.Colour);
                        end;
                        FieldNo_L := FieldNo_L + 1;
                    until SizesAssigned_LT.Next() = 0;

            until MatrixBuffer_PTT.Next() = 0;
    end;

    procedure CheckIfOldPriceExist(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer"; var FieldNo_P: Integer): Boolean
    var
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        IsHandled: Boolean;
        Result: Boolean;
        OldEntryNo_L: Integer;
    begin

        IsHandled := false;
        OnBeforeCheckIfOldPriceExist(MatrixBuffer_PTT, FieldNo_P, Result, IsHandled);
        if IsHandled then
            exit(Result);

        OldEntryNo_L := MatrixBuffer_PTT."Entry No.";
        MatrixBuffer_PTT.Get(OldEntryNo_L - 1);
        RecRef_LTR.GetTable(MatrixBuffer_PTT);
        FieldRef_L := RecRef_LTR.Field(FieldNo_P);
        MatrixBuffer_PTT.Get(OldEntryNo_L);
        exit(Format(FieldRef_L) <> '');
    end;

    procedure UpdateSizePricesFromColourPrice(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer")
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        Value_L: Code[10];
        FieldNo_L: Integer;
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", MatrixBuffer_PTT."Size Run");
        if SizesAssigned_LT.FindSet() then begin
            Value_L := Format(MatrixBuffer_PTT.Price);
            MatrixMgt_LC.FormatValue(Value_L, false);

            RecRef_LTR.GetTable(MatrixBuffer_PTT);
            Clear(FieldNo_L);
            FieldNo_L := MatrixBuffer_PTT.FieldNo("Field 1");
            repeat
                if CheckIfOldPriceExist(MatrixBuffer_PTT, FieldNo_L) then begin
                    Clear(MatrixMgt_LC);
                    FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                    FieldRef_L.Value(Value_L);
                    RecRef_LTR.SetTable(MatrixBuffer_PTT);
                    RecRef_LTR.Modify();
                end;
                FieldNo_L := FieldNo_L + 1;
            until SizesAssigned_LT.Next() = 0;
            Evaluate(MatrixBuffer_PTT.Price, Value_L);
        end;
    end;

    /// <summary>
    /// Generic function to create a price management document for an item.
    /// </summary>
    /// <param name="ItemNo_P"></param>
    /// <param name="VariantCode_P"></param>
    /// <param name="SalesPrice_P"></param>
    /// <param name="SourceType_P"></param>
    /// <param name="SourceSubType_P"></param>
    /// <param name="SourceNo_P"></param>
    /// <param name="FinishProcessing_P"></param>
    /// <param name="ReleaseDocument_P"></param>
    procedure CreatePriceMgtDoc(ItemNo_P: Code[20]; VariantCode_P: Code[10]; SalesPrice_P: Decimal; SourceType_P: Integer; SourceSubType_P: Option; SourceNo_P: Code[20]; FinishProcessing_P: Boolean; ReleaseDocument_P: Boolean)
    var
        PriceManagementDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        PriceManagement_LT: Record "BET FN Price Mgt Header";
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        IsHandled: Boolean;
        EntryNo_L: Integer;
        LineNo_L: Integer;
    begin
        IsHandled := false;
        OnBeforeCreatePriceMgtDoc(ItemNo_P, VariantCode_P, SalesPrice_P, SourceType_P, SourceSubType_P, SourceNo_P, FinishProcessing_P, ReleaseDocument_P, IsHandled);
        if IsHandled then
            exit;
        SetHideDialog(true);

        Item_LT.Get(ItemNo_P);

        PriceManagement_LT.Reset();
        PriceManagement_LT.SetCurrentKey("Source Type", "Source No.", "Source Subtype");
        PriceManagement_LT.SetRange("Source Type", SourceType_P);
        PriceManagement_LT.SetRange("Source Subtype", SourceSubType_P);
        PriceManagement_LT.SetRange("Source No.", SourceNo_P);
        PriceManagement_LT.SetFilter(Status, '%1|%2', PriceManagement_LT.Status::Open, PriceManagement_LT.Status::Processed);

        if (SourceParameter_G = Database::"BET FN IN PRICAT Header") and
           (ReductionDate_G <> 0D) and
           (ReductionDate_G > WorkDate())
        then
            PriceManagement_LT.SetRange("Reduction Date", ReductionDate_G);

        if not PriceManagement_LT.FindFirst() then begin
            PriceManagement_LT.Init();
            PriceManagement_LT."No." := '';

            PriceManagement_LT."Source Type" := SourceType_P;
            PriceManagement_LT."Source Subtype" := SourceSubType_P;
            PriceManagement_LT."Source No." := SourceNo_P;

            OnBeforePriceManagementInsert(PriceManagement_LT);
            OnBeforeInsertPriceManagementHeader(PriceManagement_LT);
            PriceManagement_LT.Insert(true);

            if (SourceParameter_G = Database::"BET FN IN PRICAT Header") and
               (ReductionDate_G <> 0D) and
               (ReductionDate_G > WorkDate())
            then
                PriceManagement_LT."Reduction Date" := ReductionDate_G;

            PriceManagement_LT.Modify();
        end;

        // Create document lines per item and colour

        ItemVariant_LT.Get(ItemNo_P, VariantCode_P);

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementLine_LT.SetRange("Item No.", ItemNo_P);
        PriceManagementLine_LT.SetRange("Colour Code", ItemVariant_LT."BET FN Colour");

        if not PriceManagementLine_LT.FindFirst() then begin
            if PriceManagement_LT.Status <> PriceManagement_LT.Status::Open then
                ReopenPriceManagement(PriceManagement_LT);
            PriceManagementLine_LT.Init();
            PriceManagementLine_LT."Document No." := PriceManagement_LT."No.";
            LineNo_L := GetLastLineNo(PriceManagement_LT);
            PriceManagementLine_LT."Line No." := LineNo_L + 10000;
            PriceManagementLine_LT.Validate("Item No.", ItemNo_P);
            PriceManagementLine_LT.Validate("Colour Code", ItemVariant_LT."BET FN Colour");
            PriceManagementLine_LT."Perform Reduction" := true;
            PriceManagementLine_LT."Customer Price Group" := PriceManagement_LT."Customer Price Group";

            OnBeforePriceManagementLine(PriceManagementLine_LT, PriceManagement_LT);
            OnBeforeInsertPriceManagementLine(PriceManagementLine_LT, PriceManagement_LT);
            PriceManagementLine_LT.Insert(true);
        end;


        PriceManagementDetailLine_LT.Reset();
        PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementDetailLine_LT.SetRange("Line No.", PriceManagementLine_LT."Line No.");
        PriceManagementDetailLine_LT.SetRange("Item No.", ItemNo_P);
        PriceManagementDetailLine_LT.SetRange("Variant Code", VariantCode_P);
        if PriceManagementDetailLine_LT.IsEmpty() then begin
            if PriceManagement_LT.Status <> PriceManagement_LT.Status::Open then
                ReopenPriceManagement(PriceManagement_LT);

            Clear(EntryNo_L);
            ItemVariant_LT.Get(ItemNo_P, VariantCode_P);
            EntryNo_L := GetLastEntryNo(PriceManagementLine_LT);
            InsertItemVariant(ItemVariant_LT, PriceManagementLine_LT, EntryNo_L);

            PriceManagementDetailLine_LT.Get(PriceManagementLine_LT."Document No.", PriceManagementLine_LT."Line No.", EntryNo_L);

            PriceManagementDetailLine_LT."New Label Price (LCY)" := SalesPrice_P;
            PriceManagementDetailLine_LT."New Gross Sales Price (LCY)" := SalesPrice_P;
            PriceManagementDetailLine_LT.Value := SalesPrice_P;
            RecalcDetailLine(PriceManagementDetailLine_LT, PriceManagementLine_LT);

            OnBeforeModifyDetailLine(PriceManagementLine_LT, PriceManagementDetailLine_LT);

            PriceManagementDetailLine_LT.Modify();

            if not PriceManagementLine_LT."Perform Reduction" then
                PriceManagementLine_LT."Perform Reduction" := true;

        end;

        if (PriceManagement_LT.Status = PriceManagement_LT.Status::Open)
            and FinishProcessing_P then
            FinishProcessing(PriceManagement_LT);

        if (PriceManagement_LT.Status = PriceManagement_LT.Status::Processed)
            and ReleaseDocument_P then
            ReleasePriceManagement(PriceManagement_LT);

        OnAfterCreatePriceMgtDoc(PriceManagement_LT);
    end;

    procedure SetCreatedFromParameter(SourceParameter_P: Integer)
    begin
        // BEDAV CZ 12.02.16
        SourceParameter_G := SourceParameter_P;
    end;

    procedure SetReductionDate(ReductionDate_P: Date)
    begin
        // BEDAV CZ 12.02.16
        ReductionDate_G := ReductionDate_P;
    end;

    procedure GetLastLineNo(PriceManagement_PT: Record "BET FN Price Mgt Header"): Integer
    var
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
    begin
        // BEDAV CZ 12.02.16
        BETFNPriceMgtLine.Reset();
        BETFNPriceMgtLine.SetRange("Document No.", PriceManagement_PT."No.");
        if BETFNPriceMgtLine.FindLast() then
            exit(BETFNPriceMgtLine."Line No.");
        exit(0);
    end;

    /// <summary>
    /// Changes the status in the overview page depending on the Line Type the action was called from.
    /// </summary>
    /// <param name="BETFNPriceNotifBuffer"></param>
    /// <param name="Complete">If true the status will be set to Completed, if false it will be set to Open</param>
    procedure CompleteOpenYesNo(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer"; Complete: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        Selection: Integer;
        CompleteAllLocationQst: Label 'Do you want to complete all Price Managements for Location %1?', Comment = '%1 = Location Code';
        OpenAllLocationQst: Label 'Do you want to open all Price Managements for Location %1?', Comment = '%1 = Location Code';
        SelectItemsToCompleteQst: Label ',Active Location,Active Price Management,Active Item';
        SelectPriceMgtsToCompleteQst: Label ',Active Location,Active Price Management';
        AllLocationQst: Text;
    begin
        if BETFNPriceNotifBuffer.IsEmpty() then
            exit;

        case BETFNPriceNotifBuffer."Line Type" of
            BETFNPriceNotifBuffer."Line Type"::Location:
                begin
                    if Complete then
                        AllLocationQst := CompleteAllLocationQst
                    else
                        AllLocationQst := OpenAllLocationQst;

                    // If the user confirms that they want to complete/open all Price Mgts for that Location then all Entries
                    // for that Location will be Completed/Open
                    if ConfirmManagement.GetResponse(StrSubstNo(AllLocationQst, BETFNPriceNotifBuffer."Location Code"), false) then begin
                        BETFNPriceNotifBuffer.SetRange("Location Code", BETFNPriceNotifBuffer."Location Code");
                        if Complete then begin
                            BETFNPriceNotifBuffer.ModifyAll(Status, BETFNPriceNotifBuffer.Status::Completed);
                            CompleteOpenPriceNotifEntry(BETFNPriceNotifBuffer, BETFNPriceNotifBuffer.Status::Completed);
                        end
                        else begin
                            BETFNPriceNotifBuffer.ModifyAll(Status, BETFNPriceNotifBuffer.Status::Open);
                            CompleteOpenPriceNotifEntry(BETFNPriceNotifBuffer, BETFNPriceNotifBuffer.Status::Open);
                        end;
                        BETFNPriceNotifBuffer.Reset();
                    end;
                end;
            BETFNPriceNotifBuffer."Line Type"::"Price Management":
                Selection := StrMenu(SelectPriceMgtsToCompleteQst, 3);
            BETFNPriceNotifBuffer."Line Type"::Item:
                Selection := StrMenu(SelectItemsToCompleteQst, 4);
        end;

        case Selection of
            0:
                exit;
            1:
                // If the user selects Active Location then all Price Mgts (and their respective Items) for that Location will be Completed/Open
                begin
                    BETFNPriceNotifBuffer.SetRange("Location Code", BETFNPriceNotifBuffer."Location Code");
                    if Complete then begin
                        BETFNPriceNotifBuffer.ModifyAll(Status, BETFNPriceNotifBuffer.Status::Completed);
                        CompleteOpenPriceNotifEntry(BETFNPriceNotifBuffer, BETFNPriceNotifBuffer.Status::Completed);
                    end
                    else begin
                        BETFNPriceNotifBuffer.ModifyAll(Status, BETFNPriceNotifBuffer.Status::Open);
                        CompleteOpenPriceNotifEntry(BETFNPriceNotifBuffer, BETFNPriceNotifBuffer.Status::Open);
                    end;
                    BETFNPriceNotifBuffer.Reset();
                end;
            2:
                // If the user selects Active Price Management then all Items for that PM will be Completed/Open
                begin
                    if Complete then begin
                        BETFNPriceNotifBuffer.Status := BETFNPriceNotifBuffer.Status::Completed;
                        BETFNPriceNotifBuffer.Modify();
                    end
                    else begin
                        BETFNPriceNotifBuffer.Status := BETFNPriceNotifBuffer.Status::Open;
                        BETFNPriceNotifBuffer.Modify();
                    end;
                    BETFNPriceNotifBuffer.SetRange("Line Type", BETFNPriceNotifBuffer."Line Type"::Item);
                    BETFNPriceNotifBuffer.SetRange("Document No.", BETFNPriceNotifBuffer."Document No.");
                    BETFNPriceNotifBuffer.SetRange("Location Code", BETFNPriceNotifBuffer."Location Code");
                    if Complete then begin
                        BETFNPriceNotifBuffer.ModifyAll(Status, BETFNPriceNotifBuffer.Status::Completed);
                        CompleteOpenPriceNotifEntry(BETFNPriceNotifBuffer, BETFNPriceNotifBuffer.Status::Completed);
                    end
                    else begin
                        BETFNPriceNotifBuffer.ModifyAll(Status, BETFNPriceNotifBuffer.Status::Open);
                        CompleteOpenPriceNotifEntry(BETFNPriceNotifBuffer, BETFNPriceNotifBuffer.Status::Open);
                    end;
                    BETFNPriceNotifBuffer.Reset();
                end;
            3:
                // If the user selects Active Item then just that Item will be Completed/Open
                begin
                    if Complete then begin
                        BETFNPriceNotifBuffer.Status := BETFNPriceNotifBuffer.Status::Completed;
                        CompleteOpenPriceNotifEntryItem(BETFNPriceNotifBuffer, BETFNPriceNotifBuffer.Status::Completed);
                    end
                    else begin
                        BETFNPriceNotifBuffer.Status := BETFNPriceNotifBuffer.Status::Open;
                        CompleteOpenPriceNotifEntryItem(BETFNPriceNotifBuffer, BETFNPriceNotifBuffer.Status::Open);
                    end;
                    BETFNPriceNotifBuffer.Modify();
                    CompleteOpenPriceMgt(BETFNPriceNotifBuffer, Complete);
                    BETFNPriceNotifBuffer.Reset();
                end;

        end;
    end;

    /// <summary>
    /// After an Item is Open/Completed this function rechecks if all other Items belonging to that Price Management are Completed/Open
    /// and changes the status for that Price Management. If all Items for the PM are completed the PM gets the status of Completed
    /// and vice versa.
    /// </summary>
    /// <param name="BETFNPriceNotifBuffer"></param>
    /// <param name="Complete">If true the status will be set to Completed, if false it will be set to Open</param>
    local procedure CompleteOpenPriceMgt(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer"; Complete: Boolean)
    begin
        BETFNPriceNotifBuffer.SetRange("Location Code", BETFNPriceNotifBuffer."Location Code");
        BETFNPriceNotifBuffer.SetRange("Document No.", BETFNPriceNotifBuffer."Document No.");
        BETFNPriceNotifBuffer.SetRange("Line Type", BETFNPriceNotifBuffer."Line Type"::Item);
        if Complete then
            BETFNPriceNotifBuffer.SetRange(Status, BETFNPriceNotifBuffer.Status::Open)
        else
            BETFNPriceNotifBuffer.SetRange(Status, BETFNPriceNotifBuffer.Status::Completed);
        if BETFNPriceNotifBuffer.IsEmpty() then begin
            BETFNPriceNotifBuffer.SetRange("Line Type", BETFNPriceNotifBuffer."Line Type"::"Price Management");
            if BETFNPriceNotifBuffer.FindLast() then begin
                if Complete then
                    BETFNPriceNotifBuffer.Status := BETFNPriceNotifBuffer.Status::Completed
                else
                    BETFNPriceNotifBuffer.Status := BETFNPriceNotifBuffer.Status::Open;
                BETFNPriceNotifBuffer.Modify();
                BETFNPriceNotifBuffer.Reset();
            end;
        end;
    end;

    /// <summary>
    /// Changes the status of all items belonging to the Location/Price Management in the
    /// real Price Notification Entry not only in the temporary Buffer table.
    /// </summary>
    /// <param name="BETFNPriceNotifBuffer"></param>
    /// <param name="Status">Completed or Open</param>
    local procedure CompleteOpenPriceNotifEntry(var BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer"; Status: Enum "BET FN Price Mgt Status")
    var
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
    begin
        BETFNPriceNotifBuffer.SetRange("Line Type", BETFNPriceNotifBuffer."Line Type"::Item);
        if BETFNPriceNotifBuffer.FindSet(true) then
            repeat
                BETFNPriceNotifEntry.LockTable();
                BETFNPriceNotifEntry.Get(BETFNPriceNotifBuffer."Source Entry No.");
                BETFNPriceNotifEntry.Status := Status;
                BETFNPriceNotifEntry.Modify();
            until BETFNPriceNotifBuffer.Next() = 0;
    end;

    /// <summary>
    /// Changes the status of the selected item in the real Price Notification Entry not only in the temporary Buffer table.
    /// </summary>
    /// <param name="BETFNPriceNotifBuffer"></param>
    /// <param name="Status">Completed or Open</param>
    local procedure CompleteOpenPriceNotifEntryItem(BETFNPriceNotifBuffer: Record "BET FN Price Notif. Buffer"; Status: Enum "BET FN Price Mgt Status")
    var
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
    begin
        BETFNPriceNotifEntry.LockTable();
        if BETFNPriceNotifEntry.Get(BETFNPriceNotifBuffer."Source Entry No.") then begin
            BETFNPriceNotifEntry.Status := Status;
            BETFNPriceNotifEntry.Modify();
        end
    end;

    /// <summary>
    /// Changes the status of the selected Item(s) in the Price Notif. Entries.
    /// </summary>
    /// <param name="BETFNPriceNotifEntry"></param>
    /// <param name="Complete">If true the status will be set to Completed, if false it will be set to Open</param>
    procedure CompleteOpenSelection(var BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry"; Complete: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CompleteQst: Label 'Do you want to complete labeling for %1 Price Notifications?', Comment = '%1 = number of Price Notifications';
        OpenQst: Label 'Do you want to open labeling for %1 Price Notifications?', Comment = '%1 = number of Price Notifications';
        Qst: Text;
    begin
        if Complete then
            Qst := CompleteQst
        else
            Qst := OpenQst;

        if ConfirmManagement.GetResponse(StrSubstNo(Qst, BETFNPriceNotifEntry.Count()), false) then begin
            BETFNPriceNotifEntry.LockTable();
            if not BETFNPriceNotifEntry.IsEmpty() then
                if Complete then
                    BETFNPriceNotifEntry.ModifyAll(Status, BETFNPriceNotifEntry.Status::Completed)
                else
                    BETFNPriceNotifEntry.ModifyAll(Status, BETFNPriceNotifEntry.Status::Open);
        end;
    end;

    /// <summary>
    /// delete existing entries - hotfix #22630
    /// </summary>
    procedure UpdatePriceMgtLocation()
    var
#pragma warning disable AL0432
        BETFNPriceMgtLocation: Record "BET FN Price Mgt Location";
#pragma warning restore AL0432
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        EntryNo: Integer;
    begin
        BETFNPriceNotifEntry.DeleteAll();

        EntryNo := 1;
        BETFNPriceMgtLocation.Reset();
        if BETFNPriceMgtLocation.FindSet(true) then
            repeat
                BETFNPriceNotifEntry.Init();
                BETFNPriceNotifEntry."Entry No." := EntryNo;
                EntryNo += 1;
                BETFNPriceNotifEntry."Document No." := BETFNPriceMgtLocation."Document No.";
                BETFNPriceNotifEntry."Location Code" := BETFNPriceMgtLocation."Location Code";
                BETFNPriceNotifEntry."Item No." := BETFNPriceMgtLocation."Item No.";
                BETFNPriceNotifEntry."Colour Code" := BETFNPriceMgtLocation."Colour Code";
                BETFNPriceNotifEntry.Inventory := BETFNPriceMgtLocation.Inventory;
                BETFNPriceNotifEntry."Transfer Inventory" := BETFNPriceMgtLocation."Transfer Inventory";
                BETFNPriceNotifEntry."Current Gross Sales Price" := BETFNPriceMgtLocation."Current Gross Sales Price";
                BETFNPriceNotifEntry."New Gross Sales Price" := BETFNPriceMgtLocation."New Gross Sales Price";
                BETFNPriceNotifEntry.Insert();
            until BETFNPriceMgtLocation.Next() = 0;
    end;

    [Obsolete('replaced by event OnBeforeInsertItemVariantVar', '21.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertItemVariant(PriceManagementLine: Record "BET FN Price Mgt Line"; PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertItemVariantVar(BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; var BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRecalcDetailLine(var PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; PriceManagementLine: Record "BET FN Price Mgt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateDetailLines(PriceManagementLine: Record "BET FN Price Mgt Line"; PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; FieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleasePriceManagement(var PriceManagement: Record "BET FN Price Mgt Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReopenPricemanagement(var PriceManagement: Record "BET FN Price Mgt Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishProcessing(var PriceManagement: Record "BET FN Price Mgt Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFinishProcessing(var PriceManagement: Record "BET FN Price Mgt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillLocationsPerPriceMgtDetailLine(PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillPriceNotificationLocationsPerPriceMgtDetailLine(PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; var NextEntryNo: Integer; var IsHandled: Boolean)
    begin
    end;

#pragma warning disable AL0432
    [Obsolete('Table BET FN Price Mgt Location will be replaced with table BET FN Price Notif. Entry', '21.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforePriceMgtLocationInsert(PriceMgtLocation: Record "BET FN Price Mgt Location"; PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;
#pragma warning restore AL0432

    [IntegrationEvent(false, false)]
    local procedure OnBeforePriceNotifEntryInsert(var PriceNotifEntry: Record "BET FN Price Notif. Entry"; PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;

#pragma warning disable AL0432
    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdatePriceTable(var PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;
#pragma warning restore AL0432

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewPriceIntoPriceMatrix(var MatrixBuffer: Record "BET FN Matrix Buffer" temporary; PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetSizePrice(var MatrixBuffer: Record "BET FN Matrix Buffer" temporary; PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetSizePrice(var MatrixBuffer: Record "BET FN Matrix Buffer" temporary; PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePriceMgtDoc(ItemNo: Code[20]; VariantCode: Code[10]; SalesPrice: Decimal; SourceType: Integer; SourceSubType: Option; SourceNo: Code[20]; FinishProcessing: Boolean; ReleaseDocument: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#31213 replaced by OnBeforeInsertPriceManagementLine', '23.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforePriceManagementInsert(PriceManagement: Record "BET FN Price Mgt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPriceManagementHeader(var BETFNPriceMgtHeader: Record "BET FN Price Mgt Header")
    begin
    end;

    [Obsolete('#31213 replaced by OnBeforeInsertPriceManagementLine', '23.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforePriceManagementLine(PriceManagementLine: Record "BET FN Price Mgt Line"; PriceManagement: Record "BET FN Price Mgt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPriceManagementLine(var BETFNPriceManagementLine: Record "BET FN Price Mgt Line"; BETFNPriceMgtHeader: Record "BET FN Price Mgt Header");
    begin
    end;

    [Obsolete('OnBeforeCreateSalesPriceListHeader will be replaced with OnBeforeCreateSalesPriceListHeaderExy', '23.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                           StartingDate: Date;
                                                                                                                                                                                                           GrSalesPrice: Decimal;
                                                                                                                                                                                                           SuggestedRetailPrice: Decimal; var IsHandled: Boolean;
                                                                                                                                                                                                           PriceIncludesVAT: Boolean; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid
                                                                                                                                                                                                           );
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListLineEx(var PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                           StartingDate: Date;
                                                                                                                                                                                                           GrSalesPrice: Decimal;
                                                                                                                                                                                                           SuggestedRetailPrice: Decimal; var IsHandled: Boolean;
                                                                                                                                                                                                           PriceIncludesVAT: Boolean; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid
                                                                                                                                                                                                           );
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePriceLineExists(var PriceListLine: Record "Price List Line"; BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; Item: Record Item; VATPostingSetup: Record "VAT Posting Setup"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CustomerPriceGroup: Record "Customer Price Group")
    begin

    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CurrencyCode: Code[10];
                                                                                                                                   PriceSourceType: Enum "Price Source Type";
                                                                                                                                   SourceNo: Code[20];
                                                                                                                                   StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesPriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; Description: Text[250]; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CurrencyCode: Code[10];
                                                                                                                                                                   PriceSourceType: Enum "Price Source Type";
                                                                                                                                                                   SourceNo: Code[20];
                                                                                                                                                                   StartingDate: Date);
    begin
    end;

    [Obsolete('OnBeforeCreateSalesPriceListHeader will be replaced with OnBeforeCreateSalesPriceListHeaderExy', '23.4')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; var Description: Text[250]; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20]; StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListHeaderEx(var PriceListHeader: Record "Price List Header"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20]; StartingDate: Date; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateOrUpdatePriceListLines(BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; Item: Record Item; VATPostingSetup: Record "VAT Posting Setup"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; CustomerPriceGroup: Record "Customer Price Group"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDisbandPriceMatrixIntoDetLine(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer"; PriceMgtLine_PT: Record "BET FN Price Mgt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfOldPriceExist(var MatrixBuffer_PTT: Record "BET FN Matrix Buffer"; var FieldNo_P: Integer; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckVariantPrices(var PriceManagementLine: Record "BET FN Price Mgt Line"; var VariantPriceExists: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePriceMgtDoc(var BETFNPriceMgtHeader: Record "BET FN Price Mgt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyDetailLine(BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; var BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesPriceListLine(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPriceListLine(var PriceListLine: Record "Price List Line"; BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"; VATPostingSetup: Record "VAT Posting Setup"; CustomerPriceGroup: Record "Customer Price Group"; PriceMgtSalesPriceList: Enum "BET FN Item Creation Pr Lt Typ"; Item: Record Item)
    begin
    end;
}

