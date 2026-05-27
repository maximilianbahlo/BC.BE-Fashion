/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138701 "BET FN Warehouse Shpt Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Package Line" = rd,
        tabledata "Bin" = r,
        tabledata "General Ledger Setup" = r,
        tabledata "Item Variant" = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Line" = r;

    /// <summary>
    /// FillFNFieldsFromSalesLine.
    /// </summary>
    /// <param name="WhseShptLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillFNFieldsFromSalesLine(var WhseShptLine_PT: Record "Warehouse Shipment Line"; SalesLine_PT: Record "Sales Line")
    begin
        WhseShptLine_PT.Validate(WhseShptLine_PT."Item No.", SalesLine_PT."No.");
        WhseShptLine_PT.Validate(WhseShptLine_PT."Variant Code", SalesLine_PT."Variant Code");
        WhseShptLine_PT."BET FN GTIN Code" := SalesLine_PT."BET FN GTIN Code";
        WhseShptLine_PT."BET FN Shpt Date (Source No.)" := SalesLine_PT."Shipment Date";
    end;

    /// <summary>
    /// FillFNFieldsFromSalesLine2.
    /// </summary>
    /// <param name="WarehouseShipmentLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillFNFieldsFromSalesLine2(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; SalesLine_PT: Record "Sales Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Init. Whse. Qty. to Ship" then
            WarehouseShipmentLine_PT.Validate(WarehouseShipmentLine_PT."Qty. to Ship", 0);
        FillWhseShpmtLineFields_FN(WarehouseShipmentLine_PT, SalesLine_PT);

    end;

    /// <summary>
    /// FillFNFieldsInPurchLine2ShptLine.
    /// </summary>
    /// <param name="WhseShptLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="PurchLine_PT">Record "Purchase Line".</param>
    procedure FillFNFieldsInPurchLine2ShptLine(var WhseShptLine_PT: Record "Warehouse Shipment Line"; PurchLine_PT: Record "Purchase Line")
    begin
        WhseShptLine_PT.Validate(WhseShptLine_PT."Item No.", PurchLine_PT."No.");
        WhseShptLine_PT.Validate(WhseShptLine_PT."Variant Code", PurchLine_PT."Variant Code");
        WhseShptLine_PT."BET FN GTIN Code" := PurchLine_PT."BET FN GTIN Code";
        WhseShptLine_PT."BET FN Shpt Date (Source No.)" := PurchLine_PT."Expected Receipt Date";
    end;

    /// <summary>
    /// FillFNFieldsInTransLine2ShptLine.
    /// </summary>
    /// <param name="WhseShptLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="TransLine_PT">Record "Transfer Line".</param>
    procedure FillFNFieldsInTransLine2ShptLine(var WhseShptLine_PT: Record "Warehouse Shipment Line"; TransLine_PT: Record "Transfer Line")
    begin
        WhseShptLine_PT.Validate(WhseShptLine_PT."Item No.", TransLine_PT."Item No.");
        WhseShptLine_PT.Validate(WhseShptLine_PT."BET FN Item No 2", TransLine_PT."BET FN Item No 2");
        WhseShptLine_PT.Validate(WhseShptLine_PT."Variant Code", TransLine_PT."Variant Code");
        WhseShptLine_PT."BET FN GTIN Code" := TransLine_PT."BET FN GTIN Code";
        WhseShptLine_PT."BET FN Shpt Date (Source No.)" := TransLine_PT."Shipment Date";
    end;

    /// <summary>
    /// Fill FN Fields from Service Line into Shipment Line.
    /// </summary>
    /// <param name="WarehouseShipmentLine"></param>
    /// <param name="ServiceLine"></param>
    procedure FillFNFieldsInServiceLine2ShptLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; ServiceLine: Record "Service Line")
    begin
        WarehouseShipmentLine."BET FN Shpt Date (Source No.)" := ServiceLine.GetShipmentDate();
    end;

    /// <summary>
    /// CheckQtyPerUnitOfMeasure.
    /// </summary>
    /// <param name="WarehouseShipmentLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="xWarehouseShipmentLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure CheckQtyPerUnitOfMeasure(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; var xWarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; CurrFieldNo_P: Integer)
    begin
        // Übernommen aus TAB 7321 "Warehouse Shipment Line" Qty. to Ship (Base) - OnValidate().

        WarehouseShipmentLine_PT.TestField(WarehouseShipmentLine_PT."Qty. per Unit of Measure", 1);
    end;

    /// <summary>
    /// FillFNAttributesOnWhseShipLine.
    /// </summary>
    /// <param name="WarehouseShipmentLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="xWarehouseShipmentLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure FillFNAttributesOnWhseShipLine(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; var xWarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; CurrFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // Übernommen aus TAB 7321 "Warehouse Shipment Line" Variant Code - OnValidate().

        if ItemVariant_LT.Get(WarehouseShipmentLine_PT."Item No.", WarehouseShipmentLine_PT."Variant Code") then begin
            WarehouseShipmentLine_PT.Description := ItemVariant_LT.Description;
            WarehouseShipmentLine_PT.Validate(WarehouseShipmentLine_PT."BET FN Colour", ItemVariant_LT."BET FN Colour");
            WarehouseShipmentLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
            WarehouseShipmentLine_PT.Validate(WarehouseShipmentLine_PT."BET FN Size", ItemVariant_LT."BET FN Size");
        end;
    end;

    /// <summary>
    /// FillWhseShpmtLineFields_FN.
    /// </summary>
    /// <param name="WhseShpmtLine_PT">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillWhseShpmtLineFields_FN(var WhseShpmtLine_PT: Record "Warehouse Shipment Line"; SalesLine_PT: Record "Sales Line")
    var
        Bin_LT: Record Bin;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        SalesHeader_LT: Record "Sales Header";
    begin
        WhseShpmtLine_PT."BET FN Bill-to Customer No." := SalesLine_PT."Bill-to Customer No.";
        WhseShpmtLine_PT."BET FN Unit Price" := SalesLine_PT."Unit Price";
        WhseShpmtLine_PT."BET FN Line Discount Pctg" := SalesLine_PT."Line Discount %";

        // Fashion WHS...
        if Bin_LT.Get(WhseShpmtLine_PT."Location Code", WhseShpmtLine_PT."Bin Code") then
            WhseShpmtLine_PT."Zone Code" := Bin_LT."Zone Code";

        if SalesLine_PT."Prepmt. Line Amount" <> 0 then
            if SalesLine_PT."Currency Code" <> '' then
                SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        if SalesLine_PT.Quantity <> 0 then begin
            //  WhseShpmtLine_PT.Amount := Round(((SalesLine_PT.Amount + SalesLine_PT."Prepmt. Line Amount") / SalesLine_PT.Quantity)
            //                             * WhseShpmtLine_PT."Qty. Outstanding");
            //  WhseShpmtLine_PT."Amount (LCY)" := Round(((SalesLine_PT."Amount (LCY)" + PrepaymentAmountLCY_L) / SalesLine_PT.Quantity)
            //                                      * WhseShpmtLine_PT."Qty. Outstanding");
            //
            //  WhseShpmtLine_PT."Amount Qty. to Ship" := Round(((SalesLine_PT.Amount + SalesLine_PT."Prepmt. Line Amount")
            //                                               / SalesLine_PT.Quantity) *
            //                                            WhseShpmtLine_PT."Qty. to Ship");
            //  WhseShpmtLine_PT."Amount (LCY) Qty. to Ship" := Round(((SalesLine_PT."Amount (LCY)" + PrepaymentAmountLCY_L)
            //                                                        / SalesLine_PT.Quantity) *
            //                                                        WhseShpmtLine_PT."Qty. to Ship");
            WhseShpmtLine_PT."BET FN Amount" := Round((SalesLine_PT.Amount / SalesLine_PT.Quantity) * WhseShpmtLine_PT."Qty. Outstanding");
            WhseShpmtLine_PT."BET FN Amount LCY" := Round((SalesLine_PT."BET FN Amount LCY" / SalesLine_PT.Quantity) * WhseShpmtLine_PT."Qty. Outstanding");
            WhseShpmtLine_PT."BET FN Amount Quantity To Ship" := Round((SalesLine_PT.Amount / SalesLine_PT.Quantity) * WhseShpmtLine_PT."Qty. to Ship");
            WhseShpmtLine_PT."BET FN Amount LCY Qty To Shp" := Round((SalesLine_PT."BET FN Amount LCY" / SalesLine_PT.Quantity) * WhseShpmtLine_PT."Qty. to Ship");
        end;

        WhseShpmtLine_PT."BET FN Currency Code" := SalesLine_PT."Currency Code";
        WhseShpmtLine_PT."BET FN Latest Shipment Date" := SalesLine_PT."BET FN Latest Shipment Date";
        WhseShpmtLine_PT."BET FN GTIN Code" := SalesLine_PT."BET FN GTIN Code";
        WhseShpmtLine_PT."BET FN Item No 2" := SalesLine_PT."BET FN No 2";
        WhseShpmtLine_PT."BET FN Line Discount Amount" := Round(
                                                     Round(WhseShpmtLine_PT."Qty. Outstanding" * WhseShpmtLine_PT."BET FN Unit Price") *
                                                     WhseShpmtLine_PT."BET FN Line Discount Pctg" / 100);
        WhseShpmtLine_PT."BET FN Line Amount" := Round(WhseShpmtLine_PT."Qty. Outstanding" * WhseShpmtLine_PT."BET FN Unit Price") -
                                            WhseShpmtLine_PT."BET FN Line Discount Amount";
        WhseShpmtLine_PT."BET FN Gross Sales Price LCY" := SalesLine_PT."BET FN Gross Sales Price LCY";
        if SalesLine_PT.Quantity <> 0 then
            WhseShpmtLine_PT."BET FN Invoice Discount Amount" := Round((SalesLine_PT."Inv. Discount Amount" / SalesLine_PT.Quantity) *
                                                         WhseShpmtLine_PT."Qty. Outstanding");
        WhseShpmtLine_PT."BET FN VAT Clause Code" := SalesLine_PT."VAT Clause Code";
        WhseShpmtLine_PT."BET FN Suggested Retail Price" := SalesLine_PT."BET FN Suggested Retail Price";
        GeneralLedgerSetup_LT.Get();
        WhseShpmtLine_PT."BET FN Curr Code Sugd Ret Pr" := GeneralLedgerSetup_LT."LCY Code";
        WhseShpmtLine_PT."BET FN Customer Price Group" := SalesLine_PT."Customer Price Group";
        WhseShpmtLine_PT."BET FN Shpt Date (Source No.)" := SalesLine_PT."Shipment Date";

        OnAfterFillWhseShpmtLineFields(WhseShpmtLine_PT, SalesLine_PT);
    end;

    /// <summary>
    /// UpdateAmountsToShip_FN.
    /// </summary>
    /// <param name="WhsShipLine_PT">VAR Record "Warehouse Shipment Line".</param>
    procedure UpdateAmountsToShip_FN(var WhsShipLine_PT: Record "Warehouse Shipment Line")
    var
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        PrepaymentAmountLCY_L: Decimal;
    begin
        if WhsShipLine_PT."Source Type" <> Database::"Sales Line" then
            exit;

        SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, WhsShipLine_PT."Source No.", WhsShipLine_PT."Source Line No.");

        PrepaymentAmountLCY_L := 0;
        if SalesLine_LT."Prepmt. Line Amount" <> 0 then
            if SalesLine_LT."Currency Code" <> '' then begin
                SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");
                PrepaymentAmountLCY_L := CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                                     SalesLine_LT."Currency Code",
                                                                                     SalesLine_LT."Prepmt. Line Amount",
                                                                                     SalesHeader_LT."Currency Factor");
            end else
                PrepaymentAmountLCY_L := SalesLine_LT."Prepmt. Line Amount";
        WhsShipLine_PT."BET FN Amount Quantity To Ship" := Round(((SalesLine_LT.Amount + SalesLine_LT."Prepmt. Line Amount") / SalesLine_LT.Quantity)
                                                      * WhsShipLine_PT."Qty. to Ship");
        WhsShipLine_PT."BET FN Amount LCY Qty To Shp" := Round(((SalesLine_LT."BET FN Amount LCY" + PrepaymentAmountLCY_L)
                                                          / SalesLine_LT.Quantity)
                                                          * WhsShipLine_PT."Qty. to Ship");
    end;

    /// <summary>
    /// DeletePackageLines_FN.
    /// </summary>
    /// <param name="WhsShipLine_PT">Record "Warehouse Shipment Line".</param>
    procedure DeletePackageLines_FN(WhsShipLine_PT: Record "Warehouse Shipment Line")
    var
        PackageLine_LT: Record "BET FN Package Line";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
        PackageLine_LT.SetRange("Shipment No.", WhsShipLine_PT."No.");
        PackageLine_LT.SetRange("Shipment Line No.", WhsShipLine_PT."Line No.");
        if not PackageLine_LT.IsEmpty() then
            PackageLine_LT.DeleteAll(true);
    end;

    /// <summary>
    /// CreatePickDocFromWhseShpt_FN.
    /// </summary>
    /// <param name="WarehouseShipmentLine">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="WarehouseShipmentHeader">Record "Warehouse Shipment Header".</param>
    /// <param name="HideValidationDialog">Boolean.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure CreatePickDocFromWhseShpt_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; HideValidationDialog: Boolean; var IsHandled: Boolean)
    var
        WhseShipmentCreatePick: Report "Whse.-Shipment - Create Pick";
        IsHandledLoc: Boolean;
    begin
        // Call report with additional commit

        // [pmde]
        // AM WA gibt es die Funktion KommBeleg erstellen
        // Darf nur ausgeführt werden, wenn der WA auf EInzelauftrag steht, wenn nicht, dann führt MDE die Aufträge zusammen!
        WarehouseShipmentHeader.TestField("BET FN Picking Type", WarehouseShipmentHeader."BET FN Picking Type"::"Single Order");

        IsHandled := true;
        IsHandledLoc := false;
        OnCreatePickDocFromWhseShpt_OnBeforeInitialize(WhseShipmentCreatePick, WarehouseShipmentLine, WarehouseShipmentHeader, IsHandledLoc);
        if not IsHandledLoc then
            WhseShipmentCreatePick.Initialize('', Enum::"Whse. Activity Sorting Method"::"Bin Ranking", false, false, false);
        WhseShipmentCreatePick.SetWhseShipmentLine(WarehouseShipmentLine, WarehouseShipmentHeader);
        WhseShipmentCreatePick.SetHideValidationDialog(HideValidationDialog);
        WhseShipmentCreatePick.UseRequestPage(not HideValidationDialog);

        IsHandledLoc := false;
        OnCreatePickDocFromWhseShpt_OnBeforeCommit(WarehouseShipmentLine, IsHandledLoc);
        if not IsHandledLoc then
            Commit();  // Fashion
        WhseShipmentCreatePick.RunModal();
        WhseShipmentCreatePick.GetResultMessage();
        Clear(WhseShipmentCreatePick);
    end;

    /// <summary>
    /// CheckQtyToShipEqualsPackageQty.
    /// </summary>
    /// <param name="WarehouseShipmentLine">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="xWarehouseShipmentLine">VAR Record "Warehouse Shipment Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure CheckQtyToShipEqualsPackageQty(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var xWarehouseShipmentLine: Record "Warehouse Shipment Line"; CurrFieldNo: Integer)
    var
        BETFNPackageLine: Record "BET FN Package Line";
        IsHandled: Boolean;
        PackageQtyErr: Label 'Qty. to ship must equal the quantity in assigned Package Lines';
    begin
        OnBeforeCheckQtyToShipEqualsPackageQty(WarehouseShipmentLine, xWarehouseShipmentLine, CurrFieldNo, IsHandled);
        if IsHandled then
            exit;

        if CurrFieldNo = 0 then
            exit;

        if WarehouseShipmentLine."Qty. to Ship" = xWarehouseShipmentLine."Qty. to Ship" then
            exit;

        if BETFNPackageLine.PackageLinesExistingForWhseDoc(WarehouseShipmentLine."No.") then begin
            BETFNPackageLine.Reset();
            BETFNPackageLine.SetCurrentKey("Shipment No.", "Shipment Line No.");
            BETFNPackageLine.SetRange("Shipment No.", WarehouseShipmentLine."No.");
            BETFNPackageLine.SetRange("Shipment Line No.", WarehouseShipmentLine."Line No.");
            BETFNPackageLine.CalcSums(Quantity);
            if BETFNPackageLine.Quantity <> WarehouseShipmentLine."Qty. to Ship" then
                Error(PackageQtyErr);
        end;

        OnAfterCheckQtyToShipEqualsPackageQty(WarehouseShipmentLine, xWarehouseShipmentLine, CurrFieldNo);
    end;

    procedure UpdateSizeFields_FN(var WhsShipLine_PT: Record "Warehouse Shipment Line")
    var
        SizesAss_LT: Record "BET FN Sizes Assigned";
    begin
        if WhsShipLine_PT."BET FN Size" <> '' then begin
            SizesAss_LT.Reset();
            SizesAss_LT.Get(WhsShipLine_PT."BET FN Size Run", WhsShipLine_PT."BET FN Size");
            WhsShipLine_PT."BET FN Size Sequence" := SizesAss_LT.Sequence;
        end else
            WhsShipLine_PT."BET FN Size Sequence" := 0;
    end;

    procedure UpdateColourInfo_FN(var WhsShipLine_PT: Record "Warehouse Shipment Line")
    var
        ColAss_LT: Record "BET FN Colours Assigned";
    begin
        if WhsShipLine_PT."BET FN Colour" <> '' then begin
            ColAss_LT.Reset();
            ColAss_LT.Get(WhsShipLine_PT."Item No.", WhsShipLine_PT."BET FN Colour");
            WhsShipLine_PT."BET FN Colour Description" := ColAss_LT."Colour Description";
        end else
            WhsShipLine_PT."BET FN Colour Description" := '';
    end;

    procedure LookupItemNo2_FN(var WhsShipLine_PT: Record "Warehouse Shipment Line")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        Item_LT.Get(WhsShipLine_PT."Item No.");
        if Page.RunModal(0, Item_LT) = Action::LookupOK then;
    end;

    procedure SetVASVisibility(WhseShipmentHeader: Record "Warehouse Shipment Header"; var VASFactboxVisibleDocument: Boolean; var VASFactboxVisibleItem: Boolean)
    var
        AssignedVAS: Record "BET FN Value Added Serv. Ass.";
        WhseShipmentLine: Record "Warehouse Shipment Line";
    begin
        //Visibility of VAS Factbox for whole order
        AssignedVAS.Reset();
        AssignedVAS.SetRange("Source Table", Database::"Warehouse Shipment Header");
        AssignedVAS.SetRange("Source SystemId", WhseShipmentHeader.SystemId);
        if AssignedVAS.IsEmpty() then
            VASFactboxVisibleDocument := false
        else
            VASFactboxVisibleDocument := true;

        //Visibility of VAS Factbox for sales lines  
        WhseShipmentLine.Reset();
        WhseShipmentLine.SetRange("No.", WhseShipmentHeader."No.");
        if WhseShipmentLine.FindSet() then
            repeat
                AssignedVAS.Reset();
                AssignedVAS.SetRange("Source Table", Database::"Warehouse Shipment Line");
                AssignedVAS.SetRange("Source SystemId", WhseShipmentLine.SystemId);
                if not AssignedVAS.IsEmpty() then begin
                    VASFactboxVisibleItem := true;
                    exit;
                end;
            until WhseShipmentLine.Next() = 0;
        VASFactboxVisibleItem := false;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckQtyToShipEqualsPackageQty(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var xWarehouseShipmentLine: Record "Warehouse Shipment Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckQtyToShipEqualsPackageQty(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var xWarehouseShipmentLine: Record "Warehouse Shipment Line"; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillWhseShpmtLineFields(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePickDocFromWhseShpt_OnBeforeInitialize(var WhseShipmentCreatePick: Report Microsoft.Warehouse.Document."Whse.-Shipment - Create Pick"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandledLoc: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePickDocFromWhseShpt_OnBeforeCommit(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandledLoc: Boolean)
    begin
    end;
}

