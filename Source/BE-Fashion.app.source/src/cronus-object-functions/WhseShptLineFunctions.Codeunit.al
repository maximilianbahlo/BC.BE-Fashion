codeunit 5138701 "Whse. Shpt. Line Functions"
{
    // beterna CLI 24.07.19 Objekt angelegt
    // beterna CLI 25.07.19 Code-Isolierung
    // beterna CLI 30.07.19 Code-Isolierung: - FN-Code aus TAB7321 ausgelagert
    //                                             - BEDAV LT 06.01.15 UpdateAmountsToShip_FN nur bei Auftrag
    //                                             - BEDAV TK 02.09.2015 Ticket 205 TKFülle Betragsfelder
    //                                             - beterna CLI 19.10.2018 - #1210 Berechnung Betrag auf WA-Zeile in Fkt. "FillWhseShpmtLineFields_FN" angepasst
    // beterna KWE 26.08.2019 - "OnAfterDelete_FN", "OnAfterValidateQtytoShip_FN", "OnBeforeValidateQtytoShipBase_FN",
    //                          "OnBeforeValidateVariantCode_FN" aus TAB7321 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterInitNewWhseShptLine_FN(var WhseShptLine_PT: Record "Warehouse Shipment Line"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna CLI 24.07.19 aus COD5750 Fkt. CreateShptLineFromSalesLine
        WhseShptLine_PT.Validate(WhseShptLine_PT."Item No.", SalesLine_PT."No.");
        WhseShptLine_PT.Validate(WhseShptLine_PT."Variant Code", SalesLine_PT."Variant Code");
        WhseShptLine_PT."EAN-Code" := SalesLine_PT."EAN-Code";

    end;

    [Scope('OnPrem')]
    procedure OnBeforeCreateShptLineFromSalesLine_FN(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; SalesLine_PT: Record "Sales Line")
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna CLI 24.07.19 aus COD5750 Fkt. CreateShptLineFromSalesLine
        FashionSetup_LT.Get();
        if FashionSetup_LT."Init. Whse. Qty. to Ship" then
            WarehouseShipmentLine_PT.Validate(WarehouseShipmentLine_PT."Qty. to Ship", 0);
        FillWhseShpmtLineFields_FN(WarehouseShipmentLine_PT, SalesLine_PT);

    end;

    [Scope('OnPrem')]
    procedure OnFromPurchLine2ShptLineOnAfterInitNewLine_FN(var WhseShptLine_PT: Record "Warehouse Shipment Line"; PurchLine_PT: Record "Purchase Line")
    begin
        // beterna CLI 24.07.19 aus COD5750 Fkt. FromPurchLine2ShptLine
        WhseShptLine_PT.Validate(WhseShptLine_PT."Item No.", PurchLine_PT."No.");
        WhseShptLine_PT.Validate(WhseShptLine_PT."Variant Code", PurchLine_PT."Variant Code");
        WhseShptLine_PT."EAN-Code" := PurchLine_PT."EAN-Code";

    end;

    [Scope('OnPrem')]
    procedure OnFromTransLine2ShptLineOnAfterInitNewLine_FN(var WhseShptLine_PT: Record "Warehouse Shipment Line"; TransLine_PT: Record "Transfer Line")
    begin
        // beterna CLI 25.07.19 aus COD5750 Fkt. FromTransLine2ShptLine
        WhseShptLine_PT.Validate(WhseShptLine_PT."Item No.", TransLine_PT."Item No.");
        WhseShptLine_PT.Validate(WhseShptLine_PT."Variant Code", TransLine_PT."Variant Code");
        WhseShptLine_PT."EAN-Code" := TransLine_PT."EAN-Code";

    end;

    [Scope('OnPrem')]
    procedure OnAfterDelete_FN(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; RunTrigger_P: Boolean)
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7321 "Warehouse Shipment Line" OnDelete().

        WhseShptLineFunctions_LC.DeletePackageLines_FN(WarehouseShipmentLine_PT);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateQtytoShip_FN(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; var xWarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; CurrFieldNo_P: Integer)
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7321 "Warehouse Shipment Line" Qty. to Ship - OnValidate().

        WhseShptLineFunctions_LC.UpdateAmountsToShip_FN(WarehouseShipmentLine_PT);
    end;

    [Scope('OnPrem')]
    procedure OnBeforeValidateQtytoShipBase_FN(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; var xWarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB 7321 "Warehouse Shipment Line" Qty. to Ship (Base) - OnValidate().

        WarehouseShipmentLine_PT.TestField(WarehouseShipmentLine_PT."Qty. per Unit of Measure", 1);
    end;

    [Scope('OnPrem')]
    procedure OnBeforeValidateVariantCode_FN(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; var xWarehouseShipmentLine_PT: Record "Warehouse Shipment Line"; CurrFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB 7321 "Warehouse Shipment Line" Variant Code - OnValidate().

        if ItemVariant_LT.Get(WarehouseShipmentLine_PT."Item No.", WarehouseShipmentLine_PT."Variant Code") then begin
            WarehouseShipmentLine_PT.Description := ItemVariant_LT.Description;
            WarehouseShipmentLine_PT.Validate(WarehouseShipmentLine_PT.Colour, ItemVariant_LT.Colour);
            WarehouseShipmentLine_PT."Size Run" := ItemVariant_LT."Size Run";
            WarehouseShipmentLine_PT.Validate(WarehouseShipmentLine_PT.Size, ItemVariant_LT.Size);
        end;
    end;

    [Scope('OnPrem')]
    procedure FillWhseShpmtLineFields_FN(var WhseShpmtLine_PT: Record "Warehouse Shipment Line"; SalesLine_PT: Record "Sales Line")
    var
        SalesHeader_LT: Record "Sales Header";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
        Bin_LT: Record Bin;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        PrepaymentAmountLCY_L: Decimal;
    begin
        // beterna CLI 30.07.19 aus TAB 7321 Whse. Shpt. Line
        WhseShpmtLine_PT."Unit Price" := SalesLine_PT."Unit Price";
        WhseShpmtLine_PT."Line Discount %" := SalesLine_PT."Line Discount %";

        // Fashion WHS...
        if Bin_LT.Get(WhseShpmtLine_PT."Location Code", WhseShpmtLine_PT."Bin Code") then
            WhseShpmtLine_PT."Zone Code" := Bin_LT."Zone Code";
        // ...Fashion WHS

        PrepaymentAmountLCY_L := 0;
        if SalesLine_PT."Prepmt. Line Amount" <> 0 then
            if SalesLine_PT."Currency Code" <> '' then begin
                SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
                PrepaymentAmountLCY_L := CurrencyExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(),
                                                                                     SalesLine_PT."Currency Code",
                                                                                     SalesLine_PT."Prepmt. Line Amount",
                                                                                     SalesHeader_LT."Currency Factor");
            end else
                PrepaymentAmountLCY_L := SalesLine_PT."Prepmt. Line Amount";
        if SalesLine_PT.Quantity <> 0 then begin
            // beterna CLI 19.10.2018...
            //  WhseShpmtLine_PT.Amount := ROUND(((SalesLine_PT.Amount + SalesLine_PT."Prepmt. Line Amount") / SalesLine_PT.Quantity)
            //                             * WhseShpmtLine_PT."Qty. Outstanding");
            //  WhseShpmtLine_PT."Amount (LCY)" := ROUND(((SalesLine_PT."Amount (LCY)" + PrepaymentAmountLCY_L) / SalesLine_PT.Quantity)
            //                                      * WhseShpmtLine_PT."Qty. Outstanding");
            //
            //  WhseShpmtLine_PT."Amount Qty. to Ship" := ROUND(((SalesLine_PT.Amount + SalesLine_PT."Prepmt. Line Amount")
            //                                               / SalesLine_PT.Quantity) *
            //                                            WhseShpmtLine_PT."Qty. to Ship");
            //  WhseShpmtLine_PT."Amount (LCY) Qty. to Ship" := ROUND(((SalesLine_PT."Amount (LCY)" + PrepaymentAmountLCY_L)
            //                                                        / SalesLine_PT.Quantity) *
            //                                                        WhseShpmtLine_PT."Qty. to Ship");
            WhseShpmtLine_PT.Amount := Round((SalesLine_PT.Amount / SalesLine_PT.Quantity) * WhseShpmtLine_PT."Qty. Outstanding");
            WhseShpmtLine_PT."Amount (LCY)" := Round((SalesLine_PT."Amount (LCY)" / SalesLine_PT.Quantity) * WhseShpmtLine_PT."Qty. Outstanding");
            WhseShpmtLine_PT."Amount Qty. to Ship" := Round((SalesLine_PT.Amount / SalesLine_PT.Quantity) * WhseShpmtLine_PT."Qty. to Ship");
            WhseShpmtLine_PT."Amount (LCY) Qty. to Ship" := Round((SalesLine_PT."Amount (LCY)" / SalesLine_PT.Quantity) * WhseShpmtLine_PT."Qty. to Ship");
            // ...beterna CLI 19.10.2018
        end;

        WhseShpmtLine_PT."Currency Code" := SalesLine_PT."Currency Code";
        WhseShpmtLine_PT."Latest Shipment Date" := SalesLine_PT."Latest Shipment Date";
        WhseShpmtLine_PT."EAN-Code" := SalesLine_PT."EAN-Code";
        WhseShpmtLine_PT."Item No. 2" := SalesLine_PT."No. 2";

        // BEDAV TK 02.09.2015 Ticket 205 TKFülle Betragsfelder...
        WhseShpmtLine_PT."Line Discount Amount" := Round(
                                                     Round(WhseShpmtLine_PT."Qty. Outstanding" * WhseShpmtLine_PT."Unit Price") *
                                                     WhseShpmtLine_PT."Line Discount %" / 100);
        WhseShpmtLine_PT."Line Amount" := Round(WhseShpmtLine_PT."Qty. Outstanding" * WhseShpmtLine_PT."Unit Price") -
                                            WhseShpmtLine_PT."Line Discount Amount";
        WhseShpmtLine_PT."Gross Sales Price (LCY)" := SalesLine_PT."Gross Sales Price (LCY)";
        if SalesLine_PT.Quantity <> 0 then
            WhseShpmtLine_PT."Inv. Discount Amount" := Round((SalesLine_PT."Inv. Discount Amount" / SalesLine_PT.Quantity) *
                                                         WhseShpmtLine_PT."Qty. Outstanding");
        WhseShpmtLine_PT."VAT Clause Code" := SalesLine_PT."VAT Clause Code";
        WhseShpmtLine_PT."Suggested Retail Price" := SalesLine_PT."Suggested Retail Price";
        GeneralLedgerSetup_LT.Get();
        WhseShpmtLine_PT."Currency Code Sug. Ret. Price" := GeneralLedgerSetup_LT."LCY Code";
        WhseShpmtLine_PT."Customer Price Group" := SalesLine_PT."Customer Price Group";
        // ...BEDAV TK 02.09.2015
    end;

    [Scope('OnPrem')]
    procedure UpdateAmountsToShip_FN(var WhsShipLine_PT: Record "Warehouse Shipment Line")
    var
        SalesLine_LT: Record "Sales Line";
        SalesHeader_LT: Record "Sales Header";
        CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
        PrepaymentAmountLCY_L: Decimal;
    begin
        // beterna CLI 30.07.19 aus TAB 7321 Whse. Shpt. Line
        if WhsShipLine_PT."Source Type" <> Database::"Sales Line" then  // BEDAV LT 06.01.15 Sales Line statt Transfer Line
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
        WhsShipLine_PT."Amount Qty. to Ship" := Round(((SalesLine_LT.Amount + SalesLine_LT."Prepmt. Line Amount") / SalesLine_LT.Quantity)
                                                      * WhsShipLine_PT."Qty. to Ship");
        WhsShipLine_PT."Amount (LCY) Qty. to Ship" := Round(((SalesLine_LT."Amount (LCY)" + PrepaymentAmountLCY_L)
                                                          / SalesLine_LT.Quantity)
                                                          * WhsShipLine_PT."Qty. to Ship");
    end;

    [Scope('OnPrem')]
    procedure DeletePackageLines_FN(WhsShipLine_PT: Record "Warehouse Shipment Line")
    var
        PackageLine_LT: Record "Package Line";
    begin
        // beterna CLI 30.07.19 aus TAB 7321 Whse. Shpt. Line
        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Shipment No.", "Shipment Line No.");
        PackageLine_LT.SetRange("Shipment No.", WhsShipLine_PT."No.");
        PackageLine_LT.SetRange("Shipment Line No.", WhsShipLine_PT."Line No.");
        if not PackageLine_LT.IsEmpty() then
            PackageLine_LT.DeleteAll(true);
    end;

    procedure CreatePickDocFromWhseShpt_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; HideValidationDialog: Boolean; var IsHandled: Boolean)
    var
        WhseShipmentCreatePick: Report "Whse.-Shipment - Create Pick";
    begin
        // Call report with additional commit
        IsHandled := true;
        WhseShipmentCreatePick.SetWhseShipmentLine(WarehouseShipmentLine, WarehouseShipmentHeader);
        WhseShipmentCreatePick.SetHideValidationDialog(HideValidationDialog);
        WhseShipmentCreatePick.UseRequestPage(not HideValidationDialog);
        Commit;  // Fashion
        WhseShipmentCreatePick.RunModal;
        WhseShipmentCreatePick.GetResultMessage;
        Clear(WhseShipmentCreatePick);
    end;
}

