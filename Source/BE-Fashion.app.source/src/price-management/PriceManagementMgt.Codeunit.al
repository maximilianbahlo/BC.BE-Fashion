codeunit 5079252 "Price Management Mgt."
{
    // BEDAV FD 18.12.15 Abschriften auf Farbebene --> Variante
    // 
    // BEDAV CZ 12.02.16 Erstellung Preisverwaltung aus IN PRICAT
    // beterna TK 13.09.2017 #1003 Preisverwaltung beachtet Preisgruppe nicht
    // beterna MTH 27.11.17 Preisanlage von Artikelkarte -> aus camano
    // beterna FN TB 04.01.18 #1072 Anpassung RecalcDetailLine: Berechnung neuer Preis bei Reduction %
    // beterna KWE 09.12.2019 - Fashion Publisher added


    trigger OnRun()
    begin
    end;

    var
        HideDialog_G: Boolean;
        SourceParameter_G: Integer;
        ReductionDate_G: Date;

    [Scope('OnPrem')]
    procedure DeleteDetailLines(PriceManagementLine_PT: Record "Price Management Line")
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        PriceManagement_LT: Record "Price Management";
    begin
        if PriceManagement_LT.Get(PriceManagementLine_PT."Document No.") then
            PriceManagement_LT.TestModStatus();

        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagementLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceManagementLine_PT."Line No.");
        if not PriceMgtDetailLine_LT.IsEmpty() then
            PriceMgtDetailLine_LT.DeleteAll(true);
    end;

    [Scope('OnPrem')]
    procedure InsertDetailLines(PriceManagementLine_PT: Record "Price Management Line"; var Item_PT: Record Item)
    var
        ItemVariant_LT: Record "Item Variant";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        LastNo_L: Integer;
        CalculateTxt: Label 'Calculate';
    begin
        Clear(DialogMgt_LC);

        LastNo_L := GetLastEntryNo(PriceManagementLine_PT);

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
        if Item_PT.GetFilter("Variant Filter") <> '' then
            ItemVariant_LT.SetFilter(Code, '%1', Item_PT.GetFilter("Variant Filter"));
        if Item_PT.GetFilter("Colour Filter") <> '' then
            ItemVariant_LT.SetFilter(Colour, '%1', Item_PT.GetFilter("Colour Filter"));
        if not HideDialog_G then
            DialogMgt_LC.OpenDialog(ItemVariant_LT.Count(), CalculateTxt);
        if ItemVariant_LT.FindSet() then
            repeat
                InsertItemVariant(ItemVariant_LT,
                                  PriceManagementLine_PT,
                                  LastNo_L);
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);
            until ItemVariant_LT.Next() = 0;

        if not HideDialog_G then
            DialogMgt_LC.CloseDialog();
    end;

    [Scope('OnPrem')]
    procedure InsertItemVariant(ItemVariant_PT: Record "Item Variant"; PriceManagementLine_PT: Record "Price Management Line"; var LastNo_P: Integer)
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        Item_LT: Record Item;
        SalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
        HideDialog_L: Boolean;
        ItemVariantAlreadyIncludedInOtherDocumentErr: Label 'Item Variant %1 %2 already included in other Document.', Comment = '%1 %2';
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetCurrentKey("Item No.", "Variant Code");
        PriceMgtDetailLine_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        PriceMgtDetailLine_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        if not PriceMgtDetailLine_LT.IsEmpty() then
            if not HideDialog_L then
                Message(ItemVariantAlreadyIncludedInOtherDocumentErr, ItemVariant_PT."Item No.", ItemVariant_PT.Code);

        Item_LT.Get(ItemVariant_PT."Item No.");
        LastNo_P := LastNo_P + 10000;
        PriceMgtDetailLine_LT.Init();
        PriceMgtDetailLine_LT."Document No." := PriceManagementLine_PT."Document No.";
        PriceMgtDetailLine_LT."Line No." := PriceManagementLine_PT."Line No.";
        PriceMgtDetailLine_LT."Entry No." := LastNo_P;
        PriceMgtDetailLine_LT.Prepared := PriceManagementLine_PT.Prepared;
        PriceMgtDetailLine_LT."Preparing Date" := PriceManagementLine_PT."Preparing Date";
        PriceMgtDetailLine_LT."Item No." := ItemVariant_PT."Item No.";
        PriceMgtDetailLine_LT."Variant Code" := ItemVariant_PT.Code;
        PriceMgtDetailLine_LT."Size Run" := ItemVariant_PT."Size Run";
        PriceMgtDetailLine_LT."Size Code" := ItemVariant_PT.Size;
        PriceMgtDetailLine_LT."Colour Code" := ItemVariant_PT.Colour;
        PriceMgtDetailLine_LT."Item Category Code" := Item_LT."Item Category Code";
        PriceMgtDetailLine_LT."Reduction Method" := PriceManagementLine_PT."Reduction Method";
        PriceMgtDetailLine_LT.Value := PriceManagementLine_PT.Value;
        PriceMgtDetailLine_LT."Use Rounded Prices Table" := PriceManagementLine_PT."Use Rounded Prices Table";
        PriceMgtDetailLine_LT."Ident Numbers Type" := Item_LT."Ident Numbers Type";
        PriceMgtDetailLine_LT."Vendor No." := Item_LT."Vendor No.";
        PriceMgtDetailLine_LT.Season := Item_LT.Season;
        PriceMgtDetailLine_LT."Vendor Item No." := Item_LT."Vendor Item No.";

        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LTT,
                                              '',
                                              Item_LT."No.",
                                              ItemVariant_PT,
                                              '',
                                              '',
                                              PriceManagementLine_PT."Customer Price Group",
                                              WorkDate());

        PriceMgtDetailLine_LT."Curr. Gross Sales Price (LCY)" := SalesLine_LTT."Unit Price";
        PriceMgtDetailLine_LT."Label Price (LCY)" := PriceMgtDetailLine_LT."Curr. Gross Sales Price (LCY)";
        PriceMgtDetailLine_LT."Reduction Date" := PriceManagementLine_PT."Reduction Date";

        if PriceManagementLine_PT.Value = 0 then
            PriceMgtDetailLine_LT.Value := SalesLine_LTT."Unit Price";

        PriceMgtDetailLine_LT."Customer Price Group" := PriceManagementLine_PT."Customer Price Group"; // beterna TK 13.09.2017 #1003
        RecalcDetailLine(PriceMgtDetailLine_LT, PriceManagementLine_PT);
        //PriceMgtDetailLine_LT."Customer Price Group" := PriceManagementLine_PT."Default Customer Price Group"; beterna TK 13.09.2017 #1003

        OnBeforeInsertItemVariant(PriceManagementLine_PT, PriceMgtDetailLine_LT);
        PriceMgtDetailLine_LT.Insert();
    end;

    [Scope('OnPrem')]
    procedure RecalcDetailLine(var PriceMgtDetailLine_PT: Record "Price Management Detail Line"; PriceManagementLine_PT: Record "Price Management Line")
    var
        ItemInventoryQuantPriceGroup_LQ: Query "Item InventoryQuantPriceGroup";
        ItemInventoryStockVPriceGroup_LQ: Query "Item InventoryStockVPriceGroup";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeRecalcDetailLine(PriceMgtDetailLine_PT, PriceManagementLine_PT, IsHandled);
        if IsHandled then
            exit;

        with PriceMgtDetailLine_PT do begin
            // beterna TK #1003 Preisverwaltung beachtet Preisgruppe nicht ...
            //Item_LT.GET("Item No.");
            //Item_LT.SETRANGE("Variant Filter","Variant Code");
            //Item_LT.CALCFIELDS(Inventory,"Warehouse Value Sale");
            //"Expected Quantity" := Item_LT.Inventory;
            //"Exp. Inventory Sales Value" := Item_LT."Warehouse Value Sale";
            "Expected Quantity" := 0;
            ItemInventoryQuantPriceGroup_LQ.SetRange(Item_No, "Item No.");
            ItemInventoryQuantPriceGroup_LQ.SetRange(Variant_Code, "Variant Code");
            ItemInventoryQuantPriceGroup_LQ.SetRange(Location_Price_Group, "Customer Price Group");
            ItemInventoryQuantPriceGroup_LQ.Open();
            while ItemInventoryQuantPriceGroup_LQ.Read() do
                "Expected Quantity" += ItemInventoryQuantPriceGroup_LQ.Sum_Quantity;
            ItemInventoryQuantPriceGroup_LQ.Close();

            "Exp. Inventory Sales Value" := 0;
            ItemInventoryStockVPriceGroup_LQ.SetRange(Item_No, "Item No.");
            ItemInventoryStockVPriceGroup_LQ.SetRange(Variant_Code, "Variant Code");
            ItemInventoryStockVPriceGroup_LQ.SetRange(Location_Price_Group, "Customer Price Group");
            ItemInventoryStockVPriceGroup_LQ.Open();
            while ItemInventoryStockVPriceGroup_LQ.Read() do
                "Exp. Inventory Sales Value" += ItemInventoryStockVPriceGroup_LQ.Sum_Sales_Stock_Value;
            ItemInventoryStockVPriceGroup_LQ.Close();
            //... beterna TK #1003 Preisverwaltung beachtet Preisgruppe nicht


            "Change Gross Sales Prices" := PriceManagementLine_PT."Change Gross Sales Prices";
            "Change Sales Price Table" := PriceManagementLine_PT."Change Sales Price Table";
            "Change Item Cards" := PriceManagementLine_PT."Change Item Cards";
            "Change Label Prices" := PriceManagementLine_PT."Change Label Prices";

            if "Expected Quantity" <> 0 then
                "Inventory Sales Value Price" := "Exp. Inventory Sales Value" / "Expected Quantity"
            else
                "Inventory Sales Value Price" := 0;

            case "Reduction Method" of
                "Reduction Method"::"New Gross Sales Price":
                    "New Gross Sales Price (LCY)" := Value;
                "Reduction Method"::"Reduction %":
                    // beterna FN TB 04.01.18 #1072 ...
                    //"New Gross Sales Price (LCY)" := "Curr. Gross Sales Price (LCY)" - ("Inventory Sales Value Price" * Value / 100);
                    "New Gross Sales Price (LCY)" := "Curr. Gross Sales Price (LCY)" * ((100 - Value) / 100);
                // ... beterna FN TB 04.01.18 #1072
                "Reduction Method"::"Reduction Amount":
                    if "Expected Quantity" <> 0 then
                        "New Gross Sales Price (LCY)" := ("Exp. Inventory Sales Value" - Value) / "Expected Quantity"
                    else
                        "New Gross Sales Price (LCY)" := 0;
            end;

            if "Use Rounded Prices Table" then
                "New Gross Sales Price (LCY)" := GetRoundedPrice("New Gross Sales Price (LCY)", PriceMgtDetailLine_PT);

            "Exp. New Inventory Sales Value" := "Expected Quantity" * "New Gross Sales Price (LCY)";
            "Exp. Reduction Amount" := "Exp. New Inventory Sales Value" - "Exp. Inventory Sales Value";
            "New Label Price (LCY)" := "New Gross Sales Price (LCY)";
        end;
    end;

    [Scope('OnPrem')]
    procedure GetRoundedPrice(Price_P: Decimal; PriceMgtDetailLine_PT: Record "Price Management Detail Line"): Decimal
    var
        RoundedPricesLine_LT: Record "Rounded Prices Line";
        Item_LT: Record Item;
    begin
        Item_LT.Get(PriceMgtDetailLine_PT."Item No.");

        RoundedPricesLine_LT.Reset();
        RoundedPricesLine_LT.SetCurrentKey("Rounded Price Code", "Price To");
        RoundedPricesLine_LT.SetFilter("Price To", '>=%1', Price_P);
        if RoundedPricesLine_LT.Find('-') then
            exit(RoundedPricesLine_LT."Price On Label")
        else
            exit(Price_P);
    end;

    [Scope('OnPrem')]
    procedure UpdateDetailLines(PriceManagementLine_PT: Record "Price Management Line"; FieldNo_P: Integer)
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        PriceManagement_LT: Record "Price Management";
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
                    if PriceMgtDetailLine_LT.FindSet(true, false) then
                        repeat
                            case FieldNo_P of
                                PriceManagementLine_PT.FieldNo(Value):
                                    PriceMgtDetailLine_LT.Value := PriceManagementLine_PT.Value;
                                PriceManagementLine_PT.FieldNo("Use Rounded Prices Table"):
                                    PriceMgtDetailLine_LT."Use Rounded Prices Table" := PriceManagementLine_PT."Use Rounded Prices Table";
                            end;
                            RecalcDetailLine(PriceMgtDetailLine_LT, PriceManagementLine_PT);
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

    [Scope('OnPrem')]
    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    [Scope('OnPrem')]
    procedure UpdateStatisticTable(PriceMgtDetailLine_PT: Record "Price Management Detail Line")
    var
        PriceManagementDate_LT: Record "Price Management Date";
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

    [Scope('OnPrem')]
    procedure ReleasePriceManagement(var PriceManagement_PT: Record "Price Management")
    var
        PriceManagementLine_LT: Record "Price Management Line";
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        IsHandled: Boolean;
        NothingToReleaseErr: Label 'There is nothing to release.';
        AlreadyReleasedMsg: Label '%1 %2 is already released.', Comment = '%1, %2';
        DoYouWantToReleaseQst: Label 'Do you really want to release %1 %2?', Comment = '%1, %2';
        ProcessingHasToBeFinishedMsg: Label 'Processing of %1 %2 has to be finished.', Comment = '%1, %2';
        CalculateTxt: Label 'Calculate: ';
    begin
        IsHandled := false;
        OnBeforeReleasePriceManagement(PriceManagement_PT, IsHandled);
        if IsHandled then
            exit;

        case PriceManagement_PT.Status of
            PriceManagement_PT.Status::Open:
                Message(ProcessingHasToBeFinishedMsg, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");

            PriceManagement_PT.Status::Processed:
                begin
                    if not HideDialog_G then
                        if not Confirm(StrSubstNo(DoYouWantToReleaseQst, PriceManagement_PT.TableCaption(), PriceManagement_PT."No."), false) then
                            exit;

                    if not CheckIfZeroPosting(PriceManagement_PT) then
                        exit;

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
                        Clear(DialogMgt_LC);
                        DialogMgt_LC.OpenDialog(PriceMgtDetailLine_LT.Count(), CalculateTxt);
                        repeat
                            FillLocationsPerPriceMgtDetailLine(PriceMgtDetailLine_LT);
                            UpdatePriceTable(PriceMgtDetailLine_LT);
                            DialogMgt_LC.UpdateDialog(0);
                        until PriceMgtDetailLine_LT.Next() = 0;
                        DialogMgt_LC.CloseDialog();
                    end;
                end;

            PriceManagement_PT.Status::Released:
                Message(AlreadyReleasedMsg, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");
        end;
    end;

    [Scope('OnPrem')]
    procedure ReopenPriceManagement(var PriceManagement_PT: Record "Price Management")
    var
        PriceManagementLine_LT: Record "Price Management Line";
        IsHandled: Boolean;
        IsAlreadyReleasedErr: Label '%1 %2 is already released.', Comment = '%1 %2';
        ChangeStatusQst: Label 'Do you really want to change the status from %1 to %2?', Comment = '%1 %2';
    begin
        IsHandled := false;
        OnBeforeReopenPriceManagement(PriceManagement_PT, IsHandled);
        if IsHandled then
            exit;

        case PriceManagement_PT.Status of
            PriceManagement_PT.Status::Processed:
                begin
                    if not Confirm(StrSubstNo(ChangeStatusQst, PriceManagement_PT.TableCaption(), PriceManagement_PT."No."), false) then
                        exit;

                    PriceManagement_PT.Status := PriceManagement_PT.Status::Open;
                    PriceManagement_PT.Modify();

                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
                    PriceManagementLine_LT.SetRange("All Variants Included", true);
                    if not PriceManagementLine_LT.IsEmpty() then
                        PriceManagementLine_LT.ModifyAll("All Variants Included", false);

                end;
            PriceManagement_PT.Status::Released:
                Error(IsAlreadyReleasedErr, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");
        end;
    end;

    [Scope('OnPrem')]
    procedure FinishProcessing(var PriceManagement_PT: Record "Price Management")
    var
        PriceManagementLine_LT: Record "Price Management Line";
        PriceManagementLine2_LT: Record "Price Management Line";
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
                    if not Confirm(StrSubstNo(FinishProcessingQst, PriceManagement_PT.TableCaption(), PriceManagement_PT."No."), false) then
                        exit;

                    if not CheckIfZeroPosting(PriceManagement_PT) then
                        exit;

                    PriceManagement_PT.Status := PriceManagement_PT.Status::Processed;
                    PriceManagement_PT.Modify();

                    PriceManagementLine_LT.Reset();
                    PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
                    PriceManagementLine_LT.SetRange("Perform Reduction", true);
                    if not PriceManagementLine_LT.IsEmpty() then begin
                        PriceManagementLine_LT.FindSet();
                        repeat
                            if CheckVariantsIncluded(PriceManagementLine_LT) then begin
                                PriceManagementLine2_LT.Reset();
                                PriceManagementLine2_LT.SetRange("Document No.", PriceManagementLine_LT."Document No.");
                                PriceManagementLine2_LT.SetRange("Line No.", PriceManagementLine_LT."Line No.");
                                if PriceManagementLine2_LT.FindSet(true, false) then
                                    repeat
                                        PriceManagementLine2_LT."All Variants Included" := true;
                                        PriceManagementLine2_LT.Modify();
                                    until PriceManagementLine2_LT.Next() = 0;
                            end;
                        until PriceManagementLine_LT.Next() = 0;
                    end;

                end;
            PriceManagement_PT.Status::Processed:
                Message(AlreadyReleasedErr, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");
            PriceManagement_PT.Status::Released:
                Message(AlreadyReleasedErr, PriceManagement_PT.TableCaption(), PriceManagement_PT."No.");
        end;

        OnAfterFinishProcessing(PriceManagement_PT);
    end;

    [Scope('OnPrem')]
    procedure FillLocationsPerPriceMgtDetailLine(PriceMgtDetailLine_PT: Record "Price Management Detail Line")
    var
        FashionSetup_LT: Record "Fashion Setup";
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        TransferRoute_LT: Record "Transfer Route";
        PriceMgtLocation_LT: Record "Price Management Location";
        Inventory_L: Decimal;
        TransferInventory_L: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeFillLocationsPerPriceMgtDetailLine(PriceMgtDetailLine_PT, IsHandled);
        if IsHandled then
            exit;

        Location_LT.Reset();
        Location_LT.SetRange("Use As In-Transit", false);
        Location_LT.SetRange("Advice Location", false);
        Location_LT.SetRange("Main Warehouse", false);
        Location_LT.SetRange(Shop, true);
        if Location_LT.FindSet() then begin
            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item No.", "Location Code", "Item Ledger Entry Type", Colour, Season, "Posting Date");
            ValueEntry_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
            ValueEntry_LT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");

            repeat
                if not PriceMgtLocation_LT.Get(PriceMgtDetailLine_PT."Document No.",
                                               Location_LT.Code,
                                               PriceMgtDetailLine_PT."Item No.",
                                               PriceMgtDetailLine_PT."Colour Code")
                then begin
                    // Bestand
                    Clear(Inventory_L);
                    ValueEntry_LT.SetRange("Location Code", Location_LT.Code);
                    if not ValueEntry_LT.IsEmpty() then begin
                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                        Inventory_L := ValueEntry_LT."Item Ledger Entry Quantity";
                    end;

                    // prüfe ob ggf. Transitbestand
                    Clear(TransferInventory_L);
                    FashionSetup_LT.Get();
                    FashionSetup_LT.TestField("Central Warehouse Retail");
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

                        OnBeforePriceMgtLocationInsert(PriceMgtLocation_LT, PriceMgtDetailLine_PT);
                        PriceMgtLocation_LT.Insert();
                    end;
                end;
            until Location_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfZeroPosting(PriceManagement_PT: Record "Price Management"): Boolean
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        PerformItemReductionQst: Label 'This document contain items which will be reduced to 0.\\Is this correct and shall the reduction be performed?';
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        PriceMgtDetailLine_LT.SetRange(Value, 0);
        if not PriceMgtDetailLine_LT.IsEmpty() then
            if not HideDialog_G then
                if not Confirm(PerformItemReductionQst, false) then
                    exit(false)
                else
                    exit(true)
            else
                exit(false)
        else
            exit(true);
    end;

    [Scope('OnPrem')]
    procedure SetHideValidationDialog(Set_P: Boolean)
    begin
        HideDialog_G := Set_P;
    end;

    [Scope('OnPrem')]
    procedure CreatePriceMgtFromItem(Item_PT: Record Item)
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        ColoursAssigned_LT: Record "Colours Assigned";
        CreateRedLines_LR: Report "Create Price Management Lines";
        ItemIsAlreadyInAnotherPriceManagementDocumentMsg: Label 'Item %1 is already in another Price Management Document.', Comment = '%1';
    begin
        Item_PT.SetRecFilter();

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetCurrentKey("Item No.", "Colour Code");
        PriceManagementLine_LT.SetRange("Item No.", Item_PT."No.");
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
        if ColoursAssigned_LT.Find('-') then
            repeat
                PriceManagementLine_LT.SetRange("Colour Code", ColoursAssigned_LT."Colour Code");
                if not PriceManagementLine_LT.IsEmpty() then begin
                    Message(ItemIsAlreadyInAnotherPriceManagementDocumentMsg, Item_PT."No.");
                    exit;
                end;
            until ColoursAssigned_LT.Next() = 0
        else
            if not PriceManagementLine_LT.IsEmpty() then begin
                Message(ItemIsAlreadyInAnotherPriceManagementDocumentMsg, Item_PT."No.");
                exit;
            end;

        PriceManagement_LT.Reset();
        PriceManagement_LT.Init();
        PriceManagement_LT."No." := '';
        PriceManagement_LT.Insert(true);

        Commit();

        PriceManagement_LT.Find();
        PriceManagement_LT.SetRecFilter();

        Clear(CreateRedLines_LR);
        CreateRedLines_LR.SetTableView(PriceManagement_LT);
        CreateRedLines_LR.SetTableView(Item_PT);
        CreateRedLines_LR.UseRequestPage(false);
        CreateRedLines_LR.RunModal();

        Page.Run(Page::"Price Management", PriceManagement_LT);
    end;

    [Scope('OnPrem')]
    procedure UpdatePriceTable(var PriceMgtDetailLine_PT: Record "Price Management Detail Line")
    var
        PriceMgtLine_LT: Record "Price Management Line";
        SalesPrice_LT: Record "Sales Price";
        VATPostingSetup_LT: Record "VAT Posting Setup";
        Item_LT: Record Item;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdatePriceTable(PriceMgtDetailLine_PT, IsHandled);
        if IsHandled then
            exit;

        if PriceMgtDetailLine_PT."Change Sales Price Table" then begin
            Item_LT.Get(PriceMgtDetailLine_PT."Item No.");
            PriceMgtLine_LT.Get(PriceMgtDetailLine_PT."Document No.", PriceMgtDetailLine_PT."Line No."); //BEDAV FD 18.12.15

            // Enddatum für Debitorenpreisgruppe setzen
            SalesPrice_LT.LockTable();
            SalesPrice_LT.Reset();
            SalesPrice_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
            SalesPrice_LT.SetFilter("Starting Date", '<%1', PriceMgtDetailLine_PT."Reduction Date");
            SalesPrice_LT.SetFilter("Ending Date", '%1|>=%2', 0D, PriceMgtDetailLine_PT."Reduction Date");
            //SalesPrice_LT.SETFILTER("Variant Code",'%1|%2','',PriceMgtDetailLine_PT."Variant Code"); //BEDAV FD 18.12.15
            if not PriceMgtLine_LT."All Variants Included" then                                        //BEDAV FD 18.12.15
                SalesPrice_LT.SetRange("Variant Code", PriceMgtDetailLine_PT."Variant Code")              //BEDAV FD 18.12.15
            else                                                                                       //BEDAV FD 18.12.15
                SalesPrice_LT.SetFilter("Variant Code", '%1|%2', '', PriceMgtDetailLine_PT."Variant Code"); //BEDAV FD 18.12.15
            SalesPrice_LT.SetRange("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
            SalesPrice_LT.SetRange("Sales Code", PriceMgtDetailLine_PT."Customer Price Group");
            if SalesPrice_LT.FindSet(true, false) then
                repeat
                    SalesPrice_LT.Validate("Ending Date", PriceMgtDetailLine_PT."Reduction Date" - 1);
                    SalesPrice_LT.Modify(true);
                until SalesPrice_LT.Next() = 0;

            // Preiszeilen einfügen
            SalesPrice_LT.LockTable();
            SalesPrice_LT.Reset();
            SalesPrice_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
            SalesPrice_LT.SetFilter("Variant Code", '%1|%2', '', PriceMgtDetailLine_PT."Variant Code");
            SalesPrice_LT.SetRange("Starting Date", 0D, PriceMgtDetailLine_PT."Reduction Date");
            SalesPrice_LT.SetFilter("Ending Date", '%1|>=%2', 0D, PriceMgtDetailLine_PT."Reduction Date");
            SalesPrice_LT.SetRange("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
            SalesPrice_LT.SetRange("Sales Code", PriceMgtDetailLine_PT."Customer Price Group");
            if not SalesPrice_LT.FindLast() then
                InsertPriceLine(SalesPrice_LT, Item_LT, PriceMgtDetailLine_PT)
            else
                if SalesPrice_LT."Starting Date" = PriceMgtDetailLine_PT."Reduction Date" then begin

                    if not SalesPrice_LT."Price Includes VAT" then begin
                        VATPostingSetup_LT.Get(Item_LT."VAT Bus. Posting Gr. (Price)", Item_LT."VAT Prod. Posting Group");
                        if VATPostingSetup_LT."VAT Calculation Type" = VATPostingSetup_LT."VAT Calculation Type"::"Normal VAT" then
                            SalesPrice_LT."Unit Price" := Round(PriceMgtDetailLine_PT."New Gross Sales Price (LCY)" /
                                                          (1 + VATPostingSetup_LT."VAT %" / 100), 0.00001);
                    end else
                        SalesPrice_LT."Unit Price" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";
                    SalesPrice_LT.Modify(true);
                end else
                    InsertPriceLine(SalesPrice_LT, Item_LT, PriceMgtDetailLine_PT);
        end;

        OnAfterUpdatePriceTable(PriceMgtDetailLine_PT);
    end;

    [Scope('OnPrem')]
    procedure GetLastEntryNo(PriceManagementLine_PT: Record "Price Management Line"): Integer
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceManagementLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceManagementLine_PT."Line No.");
        if PriceMgtDetailLine_LT.FindLast() then
            exit(PriceMgtDetailLine_LT."Entry No.");
        exit(0);
    end;

    [Scope('OnPrem')]
    procedure InsertPriceLine(var SalesPrice_PT: Record "Sales Price"; Item_PT: Record Item; PriceMgtDetailLine_PT: Record "Price Management Detail Line")
    var
        PriceManagementLine_LT: Record "Price Management Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeInsertPriceLine(SalesPrice_PT, Item_PT, PriceMgtDetailLine_PT, IsHandled);
        if IsHandled then
            exit;

        SalesPrice_PT.Init();
        SalesPrice_PT."Sales Type" := SalesPrice_PT."Sales Type"::"Customer Price Group";
        SalesPrice_PT.Validate("Sales Code", PriceMgtDetailLine_PT."Customer Price Group");
        SalesPrice_PT."Item No." := PriceMgtDetailLine_PT."Item No.";
        PriceManagementLine_LT.Get(PriceMgtDetailLine_PT."Document No.", PriceMgtDetailLine_PT."Line No.");

        if PriceManagementLine_LT."All Variants Included" then
            if not CheckNewVariantPrices(PriceMgtDetailLine_PT) then
                SalesPrice_PT."Variant Code" := PriceMgtDetailLine_PT."Variant Code"
            else
                SalesPrice_PT."Variant Code" := ''
        else
            SalesPrice_PT."Variant Code" := PriceMgtDetailLine_PT."Variant Code";

        SalesPrice_PT."Starting Date" := PriceMgtDetailLine_PT."Reduction Date";
        SalesPrice_PT."Unit Price" := PriceMgtDetailLine_PT."New Gross Sales Price (LCY)";
        SalesPrice_PT."Price Includes VAT" := Item_PT."Price Includes VAT";

        OnBeforeSalesPriceInsert(SalesPrice_PT, Item_PT, PriceMgtDetailLine_PT);
        SalesPrice_PT.Insert();
        OnAfterSalesPriceInsert(SalesPrice_PT, Item_PT, PriceMgtDetailLine_PT);
    end;

    [Scope('OnPrem')]
    procedure CheckVariantPrices(var PriceManagementLine_PT: Record "Price Management Line"): Boolean
    var
        SalesPrice_LT: Record "Sales Price";
        ItemVariant_LT: Record "Item Variant";
        SalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
        VariantPriceExists_L: Boolean;
    begin
        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Item No.", PriceManagementLine_PT."Item No.");
        SalesPrice_LT.SetFilter("Starting Date", '<%1', PriceManagementLine_PT."Reduction Date");
        SalesPrice_LT.SetFilter("Ending Date", '%1|>=%2', 0D, PriceManagementLine_PT."Reduction Date");
        SalesPrice_LT.SetFilter("Variant Code", '<>%1', '');
        SalesPrice_LT.SetRange("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
        SalesPrice_LT.SetRange("Sales Code", PriceManagementLine_PT."Customer Price Group");
        VariantPriceExists_L := not SalesPrice_LT.IsEmpty();


        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LTT, '', PriceManagementLine_PT."Item No.", ItemVariant_LT, '', '',
                                              PriceManagementLine_PT."Customer Price Group", WorkDate());
        PriceManagementLine_PT."Curr. Gross Sales Price (LCY)" := Round(SalesLine_LTT."Unit Price");

        exit(VariantPriceExists_L);
    end;

    [Scope('OnPrem')]
    procedure CheckNewVariantPrices(var PriceMgtDetailLine_PT: Record "Price Management Detail Line"): Boolean
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceMgtDetailLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceMgtDetailLine_PT."Line No.");
        PriceMgtDetailLine_LT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        PriceMgtDetailLine_LT.SetFilter("Entry No.", '<>%1', PriceMgtDetailLine_PT."Entry No.");
        PriceMgtDetailLine_LT.SetFilter("New Gross Sales Price (LCY)", '<>%1', PriceMgtDetailLine_PT."New Gross Sales Price (LCY)");
        exit(PriceMgtDetailLine_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure CheckVariantsIncluded(var PriceManagementLine_PT: Record "Price Management Line"): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
    begin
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

    [Scope('OnPrem')]
    procedure CreatePriceMatrixFromPriceLine(PriceMgtLine_PT: Record "Price Management Line")
    var
        MatrixBuffer_LTT: Record "Matrix Buffer" temporary;
        PriceManagementMatrix_LP: Page "Price Management Matrix";
    begin
        MatrixBuffer_LTT.Reset();
        MatrixBuffer_LTT.DeleteAll();

        CalcPriceMatrix(PriceMgtLine_PT, MatrixBuffer_LTT);

        Clear(PriceManagementMatrix_LP);
        PriceManagementMatrix_LP.SetTableView(MatrixBuffer_LTT);
        PriceManagementMatrix_LP.Run();
    end;

    [Scope('OnPrem')]
    procedure CalcPriceMatrix(PriceMgtLine_PT: Record "Price Management Line"; var MatrixBuffer_PTT: Record "Matrix Buffer" temporary)
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        Item_LT: Record Item;
        ColoursAssigned_LTT: Record "Colours Assigned" temporary;
        SizeRunsAssigned_LTT: Record "Size Runs Assigned" temporary;
        ColoursAssigned_LT: Record "Colours Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        EntryNo_L: Integer;
    begin
        PriceMgtDetailLine_LT.Reset();
        PriceMgtDetailLine_LT.SetRange("Document No.", PriceMgtLine_PT."Document No.");
        PriceMgtDetailLine_LT.SetRange("Line No.", PriceMgtLine_PT."Line No.");
        Item_LT.Get(PriceMgtLine_PT."Item No.");
        Clear(EntryNo_L);

        ColoursAssigned_LTT.Reset();
        ColoursAssigned_LTT.DeleteAll();
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", PriceMgtLine_PT."Item No.");
        if ColoursAssigned_LT.FindSet() then
            repeat
                PriceMgtDetailLine_LT.SetRange("Colour Code", ColoursAssigned_LT."Colour Code");
                if not PriceMgtDetailLine_LT.IsEmpty() then begin
                    ColoursAssigned_LTT.Init();
                    ColoursAssigned_LTT.TransferFields(ColoursAssigned_LT);
                    ColoursAssigned_LTT.Insert();
                end;
            until ColoursAssigned_LT.Next() = 0;

        PriceMgtDetailLine_LT.SetRange("Colour Code");

        SizeRunsAssigned_LTT.Reset();
        SizeRunsAssigned_LTT.DeleteAll();
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", PriceMgtLine_PT."Item No.");
        if SizeRunsAssigned_LT.FindSet() then
            repeat
                PriceMgtDetailLine_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if not PriceMgtDetailLine_LT.IsEmpty() then begin
                    SizeRunsAssigned_LTT.Init();
                    SizeRunsAssigned_LTT.TransferFields(SizeRunsAssigned_LT);
                    SizeRunsAssigned_LTT.Insert();
                end;
            until SizeRunsAssigned_LT.Next() = 0;

        PriceMgtDetailLine_LT.SetRange("Size Run");

        EntryNo_L := 0;

        ColoursAssigned_LTT.Reset();
        if ColoursAssigned_LTT.FindSet() then
            repeat
                PriceMgtDetailLine_LT.SetRange("Colour Code", ColoursAssigned_LTT."Colour Code");
                SizeRunsAssigned_LTT.Reset();
                SizeRunsAssigned_LTT.SetCurrentKey("Item No.", "Size Run Group Sequence");
                if SizeRunsAssigned_LTT.FindSet() then
                    repeat
                        PriceMgtDetailLine_LT.SetRange("Size Run", SizeRunsAssigned_LTT."Size Run");
                        if PriceMgtDetailLine_LT.FindSet() then
                            repeat
                                InsertHeaderIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_LT, EntryNo_L, SizeRunsAssigned_LTT."Size Run Group");
                                InsertOldPriceIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_LT, EntryNo_L, SizeRunsAssigned_LTT."Size Run Group");
                                InsertNewPriceIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_LT, EntryNo_L, SizeRunsAssigned_LTT."Size Run Group");
                                InsertFooterIntoPriceMatrix(MatrixBuffer_PTT, PriceMgtDetailLine_LT, EntryNo_L, SizeRunsAssigned_LTT."Size Run Group");
                            until PriceMgtDetailLine_LT.Next() = 0;
                    until SizeRunsAssigned_LTT.Next() = 0;
            until ColoursAssigned_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure InsertHeaderIntoPriceMatrix(var MatrixBuffer_PTT: Record "Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "Price Management Detail Line"; var EntryNo_P: Integer; SizeRunGroup_P: Code[10])
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        ColourTxt: Label '        Colour: ';
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        MatrixBuffer_PTT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");
        MatrixBuffer_PTT.SetRange("Description 3", SizeRunGroup_P);
        MatrixBuffer_PTT.SetRange("Source Subtype", MatrixBuffer_PTT."Source Subtype"::"2");
        if not MatrixBuffer_PTT.FindSet(true, false) then begin
            ColoursAssigned_LT.Get(PriceMgtDetailLine_PT."Item No.", PriceMgtDetailLine_PT."Colour Code");
            MatrixBuffer_PTT.Init();
            EntryNo_P := EntryNo_P + 1;
            MatrixBuffer_PTT."Entry No." := EntryNo_P;
            MatrixBuffer_PTT.Description := ColourTxt + ColoursAssigned_LT."Colour Description";
            MatrixBuffer_PTT."Description 3" := SizeRunGroup_P;
            MatrixBuffer_PTT."Source Subtype" := MatrixBuffer_PTT."Source Subtype"::"2";
            MatrixBuffer_PTT."Line Type" := MatrixBuffer_PTT."Line Type"::Price;
            MatrixBuffer_PTT."Item No." := PriceMgtDetailLine_PT."Item No.";
            MatrixBuffer_PTT.Colour := PriceMgtDetailLine_PT."Colour Code";
            MatrixBuffer_PTT."Size Run" := PriceMgtDetailLine_PT."Size Run";

            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);

            MatrixBuffer_PTT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertOldPriceIntoPriceMatrix(var MatrixBuffer_PTT: Record "Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "Price Management Detail Line"; var EntryNo_P: Integer; SizeRunGroup_P: Code[10])
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        OldPriceTxt: Label 'Old Price';
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        MatrixBuffer_PTT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");
        MatrixBuffer_PTT.SetRange("Description 3", SizeRunGroup_P);
        MatrixBuffer_PTT.SetRange("Size Run", PriceMgtDetailLine_PT."Size Run");
        MatrixBuffer_PTT.SetRange("Source Subtype", MatrixBuffer_PTT."Source Subtype"::"0");
        if MatrixBuffer_PTT.FindSet(true, false) then begin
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
            MatrixBuffer_PTT."Source Subtype" := MatrixBuffer_PTT."Source Subtype"::"0";  // alte Preiszeile
            MatrixBuffer_PTT."Line Type" := MatrixBuffer_PTT."Line Type"::Price;
            MatrixBuffer_PTT."Item No." := PriceMgtDetailLine_PT."Item No.";
            MatrixBuffer_PTT.Colour := PriceMgtDetailLine_PT."Colour Code";
            MatrixBuffer_PTT."Size Run" := PriceMgtDetailLine_PT."Size Run";
            MatrixBuffer_PTT.Price := PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)";

            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);

            MatrixBuffer_PTT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertNewPriceIntoPriceMatrix(var MatrixBuffer_PTT: Record "Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "Price Management Detail Line"; var EntryNo_P: Integer; SizeRunGroup_P: Code[10])
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        NewPriceTxt: Label 'New Price';
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        MatrixBuffer_PTT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");
        MatrixBuffer_PTT.SetRange("Description 3", SizeRunGroup_P);
        MatrixBuffer_PTT.SetRange("Size Run", PriceMgtDetailLine_PT."Size Run");
        MatrixBuffer_PTT.SetRange("Source Subtype", MatrixBuffer_PTT."Source Subtype"::"1");
        if MatrixBuffer_PTT.FindSet(true, false) then begin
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
            MatrixBuffer_PTT."Source Subtype" := MatrixBuffer_PTT."Source Subtype"::"1";  // neue Preiszeile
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

    [Scope('OnPrem')]
    procedure InsertFooterIntoPriceMatrix(var MatrixBuffer_PTT: Record "Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "Price Management Detail Line"; var EntryNo_P: Integer; SizeRunGroup_P: Code[10])
    var
        ColoursAssigned_LT: Record "Colours Assigned";
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Item No.", PriceMgtDetailLine_PT."Item No.");
        MatrixBuffer_PTT.SetRange(Colour, PriceMgtDetailLine_PT."Colour Code");
        MatrixBuffer_PTT.SetRange("Description 3", SizeRunGroup_P);
        MatrixBuffer_PTT.SetRange("Size Run", PriceMgtDetailLine_PT."Size Run");
        MatrixBuffer_PTT.SetRange("Source Subtype", MatrixBuffer_PTT."Source Subtype"::"3");
        if not MatrixBuffer_PTT.FindSet(true, false) then begin
            ColoursAssigned_LT.Get(PriceMgtDetailLine_PT."Item No.", PriceMgtDetailLine_PT."Colour Code");
            MatrixBuffer_PTT.Init();
            EntryNo_P := EntryNo_P + 1;
            MatrixBuffer_PTT."Entry No." := EntryNo_P;
            MatrixBuffer_PTT.Description := '';
            MatrixBuffer_PTT."Description 3" := SizeRunGroup_P;
            MatrixBuffer_PTT."Source Subtype" := MatrixBuffer_PTT."Source Subtype"::"3";  // Footer
            MatrixBuffer_PTT."Line Type" := MatrixBuffer_PTT."Line Type"::Price;
            MatrixBuffer_PTT."Item No." := PriceMgtDetailLine_PT."Item No.";
            MatrixBuffer_PTT.Colour := PriceMgtDetailLine_PT."Colour Code";
            MatrixBuffer_PTT."Size Run" := PriceMgtDetailLine_PT."Size Run";

            SetSizePrice(MatrixBuffer_PTT, PriceMgtDetailLine_PT);

            MatrixBuffer_PTT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure SetSizePrice(var MatrixBuffer_PTT: Record "Matrix Buffer" temporary; PriceMgtDetailLine_PT: Record "Price Management Detail Line")
    var
        SizesAssigned_LT: Record "Sizes Assigned";
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        FieldNo_L: Integer;
        Value_L: Code[10];
        IsHandled: Boolean;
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
                    if MatrixBuffer_PTT."Source Subtype" = MatrixBuffer_PTT."Source Subtype"::"0" then
                        Value_L := Format(PriceMgtDetailLine_PT."Curr. Gross Sales Price (LCY)")
                    else
                        if MatrixBuffer_PTT."Source Subtype" = MatrixBuffer_PTT."Source Subtype"::"1" then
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

    [Scope('OnPrem')]
    procedure DisbandPriceMatrixIntoDetLine(var MatrixBuffer_PTT: Record "Matrix Buffer"; PriceMgtLine_PT: Record "Price Management Line")
    var
        PriceMgtDetailLine_LT: Record "Price Management Detail Line";
        PriceMgtDetailLine2_LT: Record "Price Management Detail Line";
        SizesAssigned_LT: Record "Sizes Assigned";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        FieldNo_L: Integer;
        ItemVariantNotFoundErr: Label 'The Item Variant for Item %1 in %2 %3, %4 %5 and %6 %7 could not be found.', Comment = '%1 %2 %3 %4 %5 %6 %7';
    begin
        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Line Type", MatrixBuffer_PTT."Line Type"::Price);
        MatrixBuffer_PTT.SetRange("Line Modified", true);
        MatrixBuffer_PTT.SetRange("Source Subtype", MatrixBuffer_PTT."Source Subtype"::"1");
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
                                Evaluate(PriceMgtDetailLine2_LT.Value, Format(FieldRef_L));
                                RecalcDetailLine(PriceMgtDetailLine2_LT, PriceMgtLine_PT);
                                PriceMgtDetailLine2_LT.Modify();
                            end else
                                Error(StrSubstNo(ItemVariantNotFoundErr,
                                                 MatrixBuffer_PTT."Item No.",
                                                 SizesAssigned_LT.FieldCaption("Size Run"),
                                                 MatrixBuffer_PTT."Size Run",
                                                 SizesAssigned_LT.FieldCaption(Size),
                                                 SizesAssigned_LT.Size,
                                                 MatrixBuffer_PTT.FieldCaption(Colour),
                                                 MatrixBuffer_PTT.Colour));
                        end;
                        FieldNo_L := FieldNo_L + 1;
                    until SizesAssigned_LT.Next() = 0;

            until MatrixBuffer_PTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckIfOldPriceExist(var MatrixBuffer_PTT: Record "Matrix Buffer"; var FieldNo_P: Integer): Boolean
    var
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        OldEntryNo_L: Integer;
    begin
        OldEntryNo_L := MatrixBuffer_PTT."Entry No.";
        MatrixBuffer_PTT.Get(OldEntryNo_L - 1);
        RecRef_LTR.GetTable(MatrixBuffer_PTT);
        FieldRef_L := RecRef_LTR.Field(FieldNo_P);
        MatrixBuffer_PTT.Get(OldEntryNo_L);
        exit(Format(FieldRef_L) <> '');
    end;

    [Scope('OnPrem')]
    procedure UpdateSizePricesFromColourPrice(var MatrixBuffer_PTT: Record "Matrix Buffer")
    var
        SizesAssigned_LT: Record "Sizes Assigned";
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        FieldNo_L: Integer;
        Value_L: Code[10];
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

    [Scope('OnPrem')]
    procedure CreatePriceMgtDoc(ItemNo_P: Code[20]; VariantCode_P: Code[10]; SalesPrice_P: Decimal; SourceType_P: Integer; SourceSubType_P: Option; SourceNo_P: Code[20]; FinishProcessing_P: Boolean; ReleaseDocument_P: Boolean)
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        PriceManagementMgt_LC: Codeunit "Price Management Mgt.";
        EntryNo_L: Integer;
        LineNo_L: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreatePriceMgtDoc(ItemNo_P, VariantCode_P, SalesPrice_P, SourceType_P, SourceSubType_P, SourceNo_P, FinishProcessing_P, ReleaseDocument_P, IsHandled);
        if IsHandled then
            exit;

        // BEDAV CZ 12.02.16
        Clear(PriceManagementMgt_LC);
        PriceManagementMgt_LC.SetHideDialog(true);

        Item_LT.Get(ItemNo_P);

        PriceManagement_LT.Reset();
        PriceManagement_LT.SetCurrentKey("Source Type", "Source No.", "Source Subtype");
        PriceManagement_LT.SetRange("Source Type", SourceType_P);
        PriceManagement_LT.SetRange("Source Subtype", SourceSubType_P);
        PriceManagement_LT.SetRange("Source No.", SourceNo_P);
        PriceManagement_LT.SetRange("Created by User", UserId());
        PriceManagement_LT.SetFilter(Status, '%1|%2', PriceManagement_LT.Status::Open, PriceManagement_LT.Status::Processed);

        if (SourceParameter_G = Database::"IN PRICAT Header") and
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
            PriceManagement_LT.Insert(true);

            if (SourceParameter_G = Database::"IN PRICAT Header") and
               (ReductionDate_G <> 0D) and
               (ReductionDate_G > WorkDate())
            then
                PriceManagement_LT."Reduction Date" := ReductionDate_G;

            PriceManagement_LT."Created by User" := UserId();

            PriceManagement_LT.Modify();
        end;


        // Belegzeilen werden pro Artikel/Farbe erstellt

        ItemVariant_LT.Get(ItemNo_P, VariantCode_P);
        PriceManagementLine_LT.Validate("Colour Code", ItemVariant_LT.Colour);

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementLine_LT.SetRange("Item No.", ItemNo_P);
        PriceManagementLine_LT.SetRange("Colour Code", ItemVariant_LT.Colour);

        if not PriceManagementLine_LT.FindFirst() then begin
            if PriceManagement_LT.Status <> PriceManagement_LT.Status::Open then
                PriceManagementMgt_LC.ReopenPriceManagement(PriceManagement_LT);
            PriceManagementLine_LT.Init();
            PriceManagementLine_LT."Document No." := PriceManagement_LT."No.";
            LineNo_L := GetLastLineNo(PriceManagement_LT);
            PriceManagementLine_LT."Line No." := LineNo_L + 10000;
            PriceManagementLine_LT.Validate("Item No.", ItemNo_P);
            PriceManagementLine_LT.Validate("Colour Code", ItemVariant_LT.Colour);
            PriceManagementLine_LT."Perform Reduction" := true;
            PriceManagementLine_LT."Customer Price Group" := PriceManagement_LT."Customer Price Group";

            OnBeforePriceManagementLine(PriceManagementLine_LT, PriceManagement_LT);
            PriceManagementLine_LT.Insert(true);
        end;


        PriceManagementDetailLine_LT.Reset();
        PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementDetailLine_LT.SetRange("Line No.", PriceManagementLine_LT."Line No.");
        PriceManagementDetailLine_LT.SetRange("Item No.", ItemNo_P);
        PriceManagementDetailLine_LT.SetRange("Variant Code", VariantCode_P);
        if PriceManagementDetailLine_LT.IsEmpty() then begin
            if PriceManagement_LT.Status <> PriceManagement_LT.Status::Open then
                PriceManagementMgt_LC.ReopenPriceManagement(PriceManagement_LT);

            Clear(EntryNo_L);
            ItemVariant_LT.Get(ItemNo_P, VariantCode_P);
            EntryNo_L := PriceManagementMgt_LC.GetLastEntryNo(PriceManagementLine_LT);
            PriceManagementMgt_LC.InsertItemVariant(ItemVariant_LT, PriceManagementLine_LT, EntryNo_L);

            PriceManagementDetailLine_LT.Get(PriceManagementLine_LT."Document No.", PriceManagementLine_LT."Line No.", EntryNo_L);

            PriceManagementDetailLine_LT."New Label Price (LCY)" := SalesPrice_P;
            PriceManagementDetailLine_LT."New Gross Sales Price (LCY)" := SalesPrice_P;
            PriceManagementDetailLine_LT.Value := SalesPrice_P;
            PriceManagementMgt_LC.RecalcDetailLine(PriceManagementDetailLine_LT, PriceManagementLine_LT);
            PriceManagementDetailLine_LT.Modify();

            if not PriceManagementLine_LT."Perform Reduction" then
                PriceManagementLine_LT."Perform Reduction" := true;

        end;

        if (PriceManagement_LT.Status = PriceManagement_LT.Status::Open)
            and FinishProcessing_P then
            PriceManagementMgt_LC.FinishProcessing(PriceManagement_LT);

        if (PriceManagement_LT.Status = PriceManagement_LT.Status::Processed)
            and ReleaseDocument_P then
            PriceManagementMgt_LC.ReleasePriceManagement(PriceManagement_LT);
    end;

    [Scope('OnPrem')]
    procedure SetCreatedFromParameter(SourceParameter_P: Integer)
    begin
        // BEDAV CZ 12.02.16
        SourceParameter_G := SourceParameter_P;
    end;

    [Scope('OnPrem')]
    procedure SetReductionDate(ReductionDate_P: Date)
    begin
        // BEDAV CZ 12.02.16
        ReductionDate_G := ReductionDate_P;
    end;

    [Scope('OnPrem')]
    procedure GetLastLineNo(PriceManagement_PT: Record "Price Management"): Integer
    var
        PriceManagementLine_PT: Record "Price Management Line";
    begin
        // BEDAV CZ 12.02.16
        PriceManagementLine_PT.Reset();
        PriceManagementLine_PT.SetRange("Document No.", PriceManagement_PT."No.");
        if PriceManagementLine_PT.FindLast() then
            exit(PriceManagementLine_PT."Line No.");
        exit(0);
    end;

    [Scope('OnPrem')]
    procedure SetNewItemPrices(ItemVariant_PT: Record "Item Variant"; StartingDate_P: Date; SalesPrice_PT: Record "Sales Price"; PurchasePrice_PT: Record "Purchase Price")
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        NewPurchasePrice_LT: Record "Purchase Price";
        NewSalesPrice_LT: Record "Sales Price";
        VendorNo_L: Code[20];
        NoItemVariantsFoundErr: Label 'No item variants found.';
        NoStartingDateSetErr: Label 'No starting date set.';
        NoNewPricesSetErr: Label 'No new prices set.';
        PastStartingDateQst: Label 'The starting date is past. Continue?';
    begin
        Item_LT.Get(ItemVariant_PT."Item No.");

        if PurchasePrice_PT."Vendor No." <> '' then
            VendorNo_L := PurchasePrice_PT."Vendor No."
        else begin
            Item_LT.TestField("Vendor No.");
            VendorNo_L := Item_LT."Vendor No.";
        end;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        if ItemVariant_PT.Colour <> '' then begin
            ColoursAssigned_LT.Get(Item_LT."No.", ItemVariant_PT.Colour);
            ItemVariant_LT.SetRange(Colour, ColoursAssigned_LT."Colour Code");
        end;
        if ItemVariant_PT.Size <> '' then begin
            ItemVariant_LT.SetRange("Size Run", ItemVariant_PT."Size Run");
            ItemVariant_LT.SetRange(Size, ItemVariant_PT.Size);
        end;

        if StartingDate_P = 0D then
            Error(NoStartingDateSetErr);
        if (PurchasePrice_PT."Direct Unit Cost" = 0) and (SalesPrice_PT."Unit Price" = 0) then
            Error(NoNewPricesSetErr);

        if StartingDate_P < WorkDate() then
            if not Confirm(PastStartingDateQst, false) then
                Error('');

        if not ItemVariant_LT.IsEmpty() then begin
            ItemVariant_LT.FindSet(true, false);
            repeat
                if PurchasePrice_PT."Direct Unit Cost" <> 0 then begin
                    Clear(NewPurchasePrice_LT);
                    CreatePurchasePrice(NewPurchasePrice_LT,
                                        VendorNo_L,
                                        ItemVariant_LT."Item No.",
                                        ItemVariant_LT.Code,
                                        StartingDate_P,
                                        PurchasePrice_PT."Direct Unit Cost");
                    ClosePurchasePrices(NewPurchasePrice_LT);
                end;
                if SalesPrice_PT."Unit Price" <> 0 then begin
                    SalesPrice_PT."Item No." := ItemVariant_LT."Item No.";
                    SalesPrice_PT."Variant Code" := ItemVariant_LT.Code;
                    SalesPrice_PT."Starting Date" := StartingDate_P;
                    Clear(NewSalesPrice_LT);
                    CreateSalesPrice(NewSalesPrice_LT,
                                     SalesPrice_PT,
                                     false);
                    CloseSalesPrices(NewSalesPrice_LT);
                end;
            until ItemVariant_LT.Next() = 0;
        end else
            Message(NoItemVariantsFoundErr);
    end;

    local procedure ClosePurchasePrices(BasePurchasePrice_PT: Record "Purchase Price")
    var
        PurchasePrice_LT: Record "Purchase Price";
    begin
        //Schließen der Einkaufspreise mit Endedatum passend zum übergebenen Paramater
        BasePurchasePrice_PT.TestField("Item No.");
        BasePurchasePrice_PT.TestField("Vendor No.");
        BasePurchasePrice_PT.TestField("Starting Date");

        PurchasePrice_LT.Reset();
        PurchasePrice_LT.SetRange("Item No.", BasePurchasePrice_PT."Item No.");
        PurchasePrice_LT.SetRange("Vendor No.", BasePurchasePrice_PT."Vendor No.");
        PurchasePrice_LT.SetFilter("Starting Date", '<%1', BasePurchasePrice_PT."Starting Date");
        PurchasePrice_LT.SetRange("Currency Code", BasePurchasePrice_PT."Currency Code");
        PurchasePrice_LT.SetRange("Variant Code", BasePurchasePrice_PT."Variant Code");
        PurchasePrice_LT.SetRange("Unit of Measure Code", BasePurchasePrice_PT."Unit of Measure Code");
        PurchasePrice_LT.SetRange("Minimum Quantity", BasePurchasePrice_PT."Minimum Quantity");
        PurchasePrice_LT.SetRange("Ending Date", 0D);
        if not PurchasePrice_LT.IsEmpty() then
            PurchasePrice_LT.ModifyAll("Ending Date", CalcDate('<-1D>', BasePurchasePrice_PT."Starting Date"));
    end;

    local procedure CloseSalesPrices(BaseSalesPrice_PT: Record "Sales Price")
    var
        SalesPrice_LT: Record "Sales Price";
    begin
        //Schließen der Verkaufspreise mit Endedatum passend zum übergebenen Paramater
        BaseSalesPrice_PT.TestField("Item No.");
        BaseSalesPrice_PT.TestField("Starting Date");

        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Item No.", BaseSalesPrice_PT."Item No.");
        SalesPrice_LT.SetRange("Sales Type", BaseSalesPrice_PT."Sales Type");
        SalesPrice_LT.SetRange("Sales Code", BaseSalesPrice_PT."Sales Code");
        SalesPrice_LT.SetFilter("Starting Date", '<%1', BaseSalesPrice_PT."Starting Date");
        SalesPrice_LT.SetRange("Currency Code", BaseSalesPrice_PT."Currency Code");
        SalesPrice_LT.SetRange("Variant Code", BaseSalesPrice_PT."Variant Code");
        SalesPrice_LT.SetRange("Unit of Measure Code", BaseSalesPrice_PT."Unit of Measure Code");
        SalesPrice_LT.SetRange("Minimum Quantity", BaseSalesPrice_PT."Minimum Quantity");
        SalesPrice_LT.SetRange("Ending Date", 0D);
        if not SalesPrice_LT.IsEmpty() then
            SalesPrice_LT.ModifyAll("Ending Date", CalcDate('<-1D>', BaseSalesPrice_PT."Starting Date"));
    end;

    local procedure CreatePurchasePrice(var NewPurchasePrice_PT: Record "Purchase Price"; VendorNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; StartingDate_P: Date; PurchasePrice_P: Decimal)
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Vendor_LT: Record Vendor;
    begin
        //Anlage eines Einkaufspreises mit den übergebenen Parametern
        Item_LT.Get(ItemNo_P);
        Clear(ItemVariant_LT);
        if VariantCode_P <> '' then
            ItemVariant_LT.Get(Item_LT."No.", VariantCode_P);
        Vendor_LT.Get(VendorNo_P);

        if not NewPurchasePrice_PT.Get(Item_LT."No.",
                                       Vendor_LT."No.",
                                       StartingDate_P,
                                       Vendor_LT."Currency Code",
                                       ItemVariant_LT.Code,
                                       '',
                                       0)
        then begin
            NewPurchasePrice_PT.Init();

            //Schlüsselfelder
            NewPurchasePrice_PT."Item No." := Item_LT."No.";
            NewPurchasePrice_PT."Vendor No." := Vendor_LT."No.";
            NewPurchasePrice_PT."Starting Date" := StartingDate_P;
            NewPurchasePrice_PT."Currency Code" := Vendor_LT."Currency Code";
            NewPurchasePrice_PT."Variant Code" := ItemVariant_LT.Code;
            NewPurchasePrice_PT."Unit of Measure Code" := '';
            NewPurchasePrice_PT."Minimum Quantity" := 0;
            NewPurchasePrice_PT.Insert();
        end;

        NewPurchasePrice_PT."Direct Unit Cost" := PurchasePrice_P;
        NewPurchasePrice_PT."Ending Date" := 0D;
        NewPurchasePrice_PT.Modify();
    end;

    local procedure CreateSalesPrice(var NewSalesPrice_PT: Record "Sales Price"; ToCreateSalesPrice_PT: Record "Sales Price"; NoEntryCheck_P: Boolean)
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemHasEntriesErr: Label 'The item %1 has entries, yet. The retail sales prices have to be changed with price management.', Comment = '%1';
        VariantFromItemHasEntriesErr: Label 'The variant %1 from item %2 has entries, yet. The retail sales prices have to be changed with price management.', Comment = '%1 %2';
    begin
        //Anlage eines Verkaufspreises mit den übergebenen Parametern
        Item_LT.Get(ToCreateSalesPrice_PT."Item No.");

        Clear(ItemVariant_LT);
        if ToCreateSalesPrice_PT."Variant Code" <> '' then
            ItemVariant_LT.Get(Item_LT."No.", ToCreateSalesPrice_PT."Variant Code");

        if not NoEntryCheck_P then
            if ItemHasEntries(Item_LT, ItemVariant_LT, false) then
                if ItemVariant_LT.Code = '' then
                    Error(ItemHasEntriesErr, Item_LT."No.")
                else
                    Error(VariantFromItemHasEntriesErr, ItemVariant_LT.Code, Item_LT."No.");

        if not NewSalesPrice_PT.Get(Item_LT."No.",
                                    ToCreateSalesPrice_PT."Sales Type",
                                    ToCreateSalesPrice_PT."Sales Code",
                                    ToCreateSalesPrice_PT."Starting Date",
                                    ToCreateSalesPrice_PT."Currency Code",
                                    ItemVariant_LT.Code,
                                    Item_LT."Sales Unit of Measure",
                                    0)
        then begin
            NewSalesPrice_PT.Init();

            //Schlüsselfelder
            NewSalesPrice_PT.Validate("Item No.", Item_LT."No.");
            NewSalesPrice_PT."Sales Type" := ToCreateSalesPrice_PT."Sales Type";
            NewSalesPrice_PT.Validate("Sales Code", ToCreateSalesPrice_PT."Sales Code");
            NewSalesPrice_PT.Validate("Starting Date", ToCreateSalesPrice_PT."Starting Date");
            NewSalesPrice_PT.Validate("Currency Code", ToCreateSalesPrice_PT."Currency Code");
            NewSalesPrice_PT."Variant Code" := ItemVariant_LT.Code;
            NewSalesPrice_PT."Minimum Quantity" := 0;
            NewSalesPrice_PT.Insert();
        end;

        NewSalesPrice_PT."Price Includes VAT" := ToCreateSalesPrice_PT."Price Includes VAT";
        NewSalesPrice_PT."Allow Invoice Disc." := true;
        NewSalesPrice_PT."Allow Line Disc." := true;
        NewSalesPrice_PT."Unit Price" := ToCreateSalesPrice_PT."Unit Price";
        NewSalesPrice_PT."Suggested Retail Price" := NewSalesPrice_PT."Unit Price";
        NewSalesPrice_PT."Origin Price incl. VAT" := NewSalesPrice_PT."Unit Price";
        NewSalesPrice_PT.Modify();
    end;

    local procedure ItemHasEntries(Item_PT: Record Item; ItemVariant_PT: Record "Item Variant"; ShowError_P: Boolean): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ItemHasEntriesErr: Label 'Item %1 has entries, yet.', Comment = '%1';
        VariantOfItemHasEntriesErr: Label 'Variant %1 of item %2 has entries, yet.', Comment = '%1 %2';
    begin
        //prüft für den angegebenen Artikel, ob es bereits Artikelposten gibt - optional gefehlert
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.");
        ItemLedgerEntry_LT.SetRange("Item No.", Item_PT."No.");
        if ItemVariant_PT.Code <> '' then
            ItemLedgerEntry_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        if ShowError_P then
            if not ItemLedgerEntry_LT.IsEmpty() then
                if ItemVariant_PT.Code = '' then
                    Error(ItemHasEntriesErr, Item_PT."No.")
                else
                    Error(VariantOfItemHasEntriesErr, ItemVariant_PT.Code, Item_PT."No.");

        exit(not ItemLedgerEntry_LT.IsEmpty());
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertItemVariant(PriceManagementLine: Record "Price Management Line"; PriceMgtDetailLine: Record "Price Management Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRecalcDetailLine(var PriceMgtDetailLine: Record "Price Management Detail Line"; PriceManagementLine: Record "Price Management Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateDetailLines(PriceManagementLine: Record "Price Management Line"; PriceMgtDetailLine: Record "Price Management Detail Line"; FieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleasePriceManagement(var PriceManagement: Record "Price Management"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReopenPricemanagement(var PriceManagement: Record "Price Management"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishProcessing(var PriceManagement: Record "Price Management"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFinishProcessing(var PriceManagement: Record "Price Management")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillLocationsPerPriceMgtDetailLine(PriceMgtDetailLine: Record "Price Management Detail Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePriceMgtLocationInsert(PriceMgtLocation: Record "Price Management Location"; PriceMgtDetailLine: Record "Price Management Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePriceTable(var PriceMgtDetailLine: Record "Price Management Detail Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdatePriceTable(var PriceMgtDetailLine: Record "Price Management Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPriceLine(var SalesPrice: Record "Sales Price"; Item: Record Item; PriceMgtDetailLine: Record "Price Management Detail Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesPriceInsert(var SalesPrice: Record "Sales Price"; Item: Record Item; PriceMgtDetailLine: Record "Price Management Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSalesPriceInsert(var SalesPrice: Record "Sales Price"; Item: Record Item; PriceMgtDetailLine: Record "Price Management Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewPriceIntoPriceMatrix(var MatrixBuffer: Record "Matrix Buffer" temporary; PriceMgtDetailLine: Record "Price Management Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetSizePrice(var MatrixBuffer: Record "Matrix Buffer" temporary; PriceMgtDetailLine: Record "Price Management Detail Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetSizePrice(var MatrixBuffer: Record "Matrix Buffer" temporary; PriceMgtDetailLine: Record "Price Management Detail Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePriceMgtDoc(ItemNo: Code[20]; VariantCode: Code[10]; SalesPrice: Decimal; SourceType: Integer; SourceSubType: Option; SourceNo: Code[20]; FinishProcessing: Boolean; ReleaseDocument: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePriceManagementInsert(PriceManagement: Record "Price Management")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePriceManagementLine(PriceManagementLine: Record "Price Management Line"; PriceManagement: Record "Price Management")
    begin
    end;
}

