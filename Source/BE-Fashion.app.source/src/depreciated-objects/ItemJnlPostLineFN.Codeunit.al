codeunit 5079440 "Item Jnl.-Post Line FN"
{
    // beterna SKe 30.04.2019 - erstellt.

    TableNo = "Item Journal Line";

    trigger OnRun()
    var
        PostItemJnlLine_L: Boolean;
        IsHandled_L: Boolean;
    begin
        // FN Buchungsfunktion - Buchung einer Item Journal Line mit zugehöriger Warehouse Journal Line
        PostItemJnlLine_L := IsNotInternalWhseMovement(Rec);
        // Item Journal Line buchen
        if PostItemJnlLine_L then
            PostItemJnlLine(Rec);

        // Umlagerung innerhalb eines Lagerorts
        if (not PostItemJnlLine_L) and not (IsNotInternalWhseMovement(Rec)) then begin
            PostOnlyInternalWarehouse_FN(Rec, 0);
            PostOnlyInternalWarehouse_FN(Rec, 1);
        end;

        // Warehouse Journal Lines erstellen und buffern/buchen
        NextLineNo_G := 10000;
        CreateWarehouseLineBuffer_FN(Rec);
        IsHandled_L := false;
        OnBeforePostWhseJnlLineBuffer(Rec, WhseJournalLine_GTT, IsHandled_L);
        if not IsHandled_L then
            PostWhseJnlLineBuffer(WhseJournalLine_GTT);
    end;

    var
        WhseJournalLine_GTT: Record "Warehouse Journal Line" temporary;
        GlobalItemLedgEntry_G: Integer;
        NextLineNo_G: Integer;

    local procedure PostItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
    begin
        // beterna SKe 30.04.2019
        WhseJournalLine_GTT.DeleteAll();
        ItemJnlPostLine_LC.RunWithCheck(ItemJournalLine_PT);
        GlobalItemLedgEntry_G := ItemJournalLine_PT."Item Shpt. Entry No.";
    end;

    local procedure IsNotInternalWhseMovement(ItemJnlLine: Record "Item Journal Line"): Boolean
    begin
        // beterna SKe 30.04.2019
        // Prüfung auf Umlagerung innerhalb eines Lagerorts
        with ItemJnlLine do begin
            if ("Entry Type" = "Entry Type"::Transfer) and
               ("Location Code" = "New Location Code") and
               ("Dimension Set ID" = "New Dimension Set ID") and
               ("Value Entry Type" = "Value Entry Type"::"Direct Cost") and
               not Adjustment
            then
                exit(false);
            exit(true)
        end;
    end;

    [Scope('OnPrem')]
    procedure PostOnlyInternalWarehouse_FN(ItemJnlLine_PT: Record "Item Journal Line"; WhseDocumentType_P: Option Shipment,Receipt)
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        WhseJournalLine_LT: Record "Warehouse Journal Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 30.04.2019
        // aus CU 22: Umlagerung innerhalb eines Lagerorts über Logistikbuchblatt
        with ItemJnlLine_PT do begin
            BEWarehouseSetup_LT.Get();
            BEWarehouseSetup_LT.TestField("MDE Whse. J. Template");
            BEWarehouseSetup_LT.TestField("MDE Whse. J. Batch Name");
            case WhseDocumentType_P of
                WhseDocumentType_P::Shipment:
                    Location_LT.Get(ItemJnlLine_PT."Location Code");
                WhseDocumentType_P::Receipt:
                    Location_LT.Get(ItemJnlLine_PT."New Location Code");
            end;

            if Location_LT."Bin Mandatory" then begin // AND (NOT ItemJnlLine_PT."Phys. Inventory")

                Clear(WhseJournalLine_LT);
                WhseJournalLine_LT.Init();

                WhseJournalLine_LT."Journal Template Name" := BEWarehouseSetup_LT."MDE Whse. J. Template";
                WhseJournalLine_LT."Journal Batch Name" := BEWarehouseSetup_LT."MDE Whse. J. Batch Name";

                WhseJournalLine_LT."User ID" := UserId();
                WhseJournalLine_LT."Whse. Document No." := "Document No.";
                WhseJournalLine_LT."From Item Journal Line" := true;
                WhseJournalLine_LT.Validate("Location Code", Location_LT.Code);
                WhseJournalLine_LT.Validate("Item No.", "Item No.");
                WhseJournalLine_LT.Validate("Variant Code", "Variant Code");
                WhseJournalLine_LT."Unit of Measure Code" := "Unit of Measure Code";
                WhseJournalLine_LT.Validate("From Zone Code", '');
                WhseJournalLine_LT.Validate("From Bin Code", '');
                WhseJournalLine_LT.Validate("Zone Code", '');
                WhseJournalLine_LT.Validate("Bin Code", '');
                WhseJournalLine_LT.Validate("To Zone Code", '');
                WhseJournalLine_LT.Validate("To Bin Code", '');
                case WhseDocumentType_P of
                    WhseDocumentType_P::Shipment:
                        begin
                            //!! Abgang ---------------------
                            Location_LT.TestField("Shipment Bin Code");
                            WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Shipment;
                            WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Negative Adjmt.";
                            if ItemJnlLine_PT."Bin Code" = '' then
                                WhseJournalLine_LT.Validate("From Bin Code", Location_LT."Shipment Bin Code")
                            else
                                WhseJournalLine_LT.Validate("From Bin Code", ItemJnlLine_PT."Bin Code");
                            WhseJournalLine_LT.Validate(Quantity, Quantity);
                        end;
                    WhseDocumentType_P::Receipt:
                        begin
                            //!! Zugang ---------------------
                            WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                            WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                            if ItemJnlLine_PT."New Bin Code" = '' then begin
                                //!!              IF Location_LT."Quality Proved" THEN BEGIN
                                Location_LT.TestField("Receipt Bin Code");
                                WhseJournalLine_LT.Validate("To Bin Code", Location_LT."Receipt Bin Code");
                                //!!              END ELSE BEGIN
                                //!!                Location_LT.TESTFIELD("QA Bin Code");
                                //!!                WhseJournalLine_LT.VALIDATE("To Bin Code",Location_LT."QA Bin Code");
                                //!!              END;
                            end else
                                WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."New Bin Code");
                            WhseJournalLine_LT.Validate(Quantity, Quantity);
                        end;
                end;
                WhseJournalLine_LT."Registering Date" := WorkDate();

                if ItemJnlLine_PT."Phys. Inventory" then begin
                    WhseJournalLine_LT."Registering Date" := ItemJnlLine_PT."Posting Date";
                    WhseJournalLine_LT."Phys. Inventory" := ItemJnlLine_PT."Phys. Inventory";
                end;

                if ItemJnlLine_PT."Whse. Source Type" <> 0 then
                    WhseJournalLine_LT."Source Type" := ItemJnlLine_PT."Whse. Source Type"
                else
                    WhseJournalLine_LT."Source Type" := Database::"Item Journal Line";
                WhseJournalLine_LT."Source Subtype" := ItemJnlLine_PT."Whse. Source Subtype";
                if ItemJnlLine_PT."Whse. Source No." <> '' then
                    WhseJournalLine_LT."Source No." := ItemJnlLine_PT."Whse. Source No."
                else
                    WhseJournalLine_LT."Source No." := ItemJnlLine_PT."Document No.";
                if ItemJnlLine_PT."Whse. Source Line No." <> 0 then
                    WhseJournalLine_LT."Source Line No." := ItemJnlLine_PT."Whse. Source Line No."
                else
                    WhseJournalLine_LT."Source Line No." := ItemJnlLine_PT."Line No.";
                WhseJournalLine_LT."Source Subline No." := ItemJnlLine_PT."Whse. Source Subline No.";
                if ItemJnlLine_PT."Whse. Source Document" <> 0 then
                    WhseJournalLine_LT."Source Document" := ItemJnlLine_PT."Whse. Source Document"
                else
                    WhseJournalLine_LT."Source Document" := WhseJournalLine_LT."Source Document"::"Item Jnl.";

                WhseJournalLine_LT."Reference No." := ItemJnlLine_PT."Document No.";
                WhseJournalLine_LT."Source Code" := ItemJnlLine_PT."Whse. Source Code";

                WhseJournalLine_LT.EAN := ItemJnlLine_PT."EAN-Code";
                WhseJournalLine_LT."Vendor Item No." := ItemJnlLine_PT."Vendor Item No.";
                WhseJournalLine_LT."Size Run" := ItemJnlLine_PT."Size Run";
                WhseJournalLine_LT.Size := ItemJnlLine_PT.Size;
                WhseJournalLine_LT.Colour := ItemJnlLine_PT.Colour;
                WhseJournalLine_LT."Item Category Code" := ItemJnlLine_PT."Item Category Code";
                WhseJournalLine_LT."Item No. 2" := ItemJnlLine_PT."Item No. 2";

                FillWhseJnlLineBuffer(WhseJournalLine_LT, WhseJournalLine_GTT);
            end;
        end;
    end;

    local procedure CreateWarehouseLineBuffer_FN(var ItemJnlLine_PT: Record "Item Journal Line")
    var
        ItemLedgerEntryNo_L: Integer;
    begin
        // beterna SKe 30.04.2019
        with ItemJnlLine_PT do begin
            if ItemJnlLine_PT."Entry Type" in ["Entry Type"::Sale, "Entry Type"::Purchase, "Entry Type"::"Positive Adjmt.", "Entry Type"::"Negative Adjmt."] then begin
                ItemLedgerEntryNo_L := GlobalItemLedgEntry_G;
                CreateWarehouseLine_FN(ItemLedgerEntryNo_L, ItemJnlLine_PT);
            end;
            // Umlagerung: in den Lagerplatzposten wird ein Abgang/Zugang erstellt
            if ItemJnlLine_PT."Entry Type" in ["Entry Type"::Transfer] then begin
                // Umlagerungsabgang
                ItemLedgerEntryNo_L := GlobalItemLedgEntry_G - 1;
                CreateWarehouseLine_FN(ItemLedgerEntryNo_L, ItemJnlLine_PT);
                // Umlagerungszugang
                ItemLedgerEntryNo_L := GlobalItemLedgEntry_G;
                CreateWarehouseLine_FN(ItemLedgerEntryNo_L, ItemJnlLine_PT);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateWarehouseLine_FN(ItemLedgEntryNo_P: Integer; ItemJnlLine_PT: Record "Item Journal Line")
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        WhseJournalLine_LT: Record "Warehouse Journal Line";
        Location_LT: Record Location;
        Location2_LT: Record Location;
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        NotAllowedErr: Label '%1 %2 no allowed.', Comment = '%1 %2';
    begin
        // beterna SKe 30.04.2019
        // Ehemals PostWarehouse_FN() aus CU 22: Buchen einer zugehörigen Warehouse Journal Line aus Item Journal Line
        BEWarehouseSetup_LT.Get();
        if not BEWarehouseSetup_LT."Fashion Whse. Entry Posting" then
            exit;

        ItemLedgerEntry_LT.Get(ItemLedgEntryNo_P);

        with ItemLedgerEntry_LT do begin
            Location_LT.Get("Location Code");

            if not (Location_LT."Bin Mandatory") then
                exit;

            //  IF ItemJnlLine_PT."Phys. Inventory" THEN
            //    EXIT;

            BEWarehouseSetup_LT.Get();
            BEWarehouseSetup_LT.TestField("MDE Whse. J. Template");
            BEWarehouseSetup_LT.TestField("MDE Whse. J. Batch Name");

            Clear(WhseJournalLine_LT);
            WhseJournalLine_LT.Init();

            WhseJournalLine_LT."Journal Template Name" := BEWarehouseSetup_LT."MDE Whse. J. Template";
            WhseJournalLine_LT."Journal Batch Name" := BEWarehouseSetup_LT."MDE Whse. J. Batch Name";

            WhseJournalLine_LT."User ID" := UserId();
            WhseJournalLine_LT."Whse. Document No." := "Document No.";
            WhseJournalLine_LT."From Item Journal Line" := true;
            WhseJournalLine_LT.Validate("Location Code", Location_LT.Code);
            WhseJournalLine_LT.Validate("Item No.", "Item No.");
            WhseJournalLine_LT.Validate("Variant Code", "Variant Code");
            WhseJournalLine_LT."Unit of Measure Code" := "Unit of Measure Code";
            WhseJournalLine_LT.Validate("From Zone Code", '');
            WhseJournalLine_LT.Validate("From Bin Code", '');
            WhseJournalLine_LT.Validate("Zone Code", '');
            WhseJournalLine_LT.Validate("Bin Code", '');
            WhseJournalLine_LT.Validate("To Zone Code", '');
            WhseJournalLine_LT.Validate("To Bin Code", '');

            case "Entry Type" of
                "Entry Type"::Purchase:
                    if Positive then begin
                        Location_LT.TestField("Receipt Bin Code");
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                        if ItemJnlLine_PT."Bin Code" = '' then
                            WhseJournalLine_LT.Validate("To Bin Code", Location_LT."Receipt Bin Code")
                        else
                            WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."Bin Code");
                        WhseJournalLine_LT.Validate(Quantity, Quantity);
                    end else begin
                        Location_LT.TestField("Purchase Return Bin Code");
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Shipment;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Negative Adjmt.";
                        if ItemJnlLine_PT."Bin Code" = '' then
                            WhseJournalLine_LT.Validate("From Bin Code", Location_LT."Purchase Return Bin Code")
                        else
                            WhseJournalLine_LT.Validate("From Bin Code", ItemJnlLine_PT."Bin Code");
                        WhseJournalLine_LT.Validate(Quantity, -Quantity);
                    end;
                "Entry Type"::Sale:
                    if Positive then begin
                        Location_LT.TestField("Sales Return Bin Code");
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                        if ItemJnlLine_PT."Bin Code" = '' then
                            WhseJournalLine_LT.Validate("To Bin Code", Location_LT."Sales Return Bin Code")
                        else
                            WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."Bin Code");
                        WhseJournalLine_LT.Validate(Quantity, Quantity);
                    end else begin
                        //Verkauf --> WA-Stellplatz
                        Location_LT.TestField("Shipment Bin Code");
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Shipment;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Negative Adjmt.";
                        if ItemJnlLine_PT."Bin Code" = '' then
                            WhseJournalLine_LT.Validate("From Bin Code", Location_LT."Shipment Bin Code")
                        else
                            WhseJournalLine_LT.Validate("From Bin Code", ItemJnlLine_PT."Bin Code");
                        WhseJournalLine_LT.Validate(Quantity, -Quantity);
                    end;
                "Entry Type"::"Positive Adjmt.":
                    begin
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                        if ItemJnlLine_PT."Bin Code" = '' then begin
                            Location_LT.TestField("Adjustment Bin Code");
                            WhseJournalLine_LT.Validate("To Bin Code", Location_LT."Adjustment Bin Code")
                        end else
                            WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."Bin Code");
                        WhseJournalLine_LT.Validate(Quantity, Quantity);
                    end;
                "Entry Type"::"Negative Adjmt.":
                    begin
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Shipment;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Negative Adjmt.";
                        if ItemJnlLine_PT."Bin Code" = '' then begin
                            Location_LT.TestField("Adjustment Bin Code");
                            Bin_LT.Get(Location_LT.Code, Location_LT."Adjustment Bin Code")
                        end else
                            Bin_LT.Get(Location_LT.Code, ItemJnlLine_PT."Bin Code");
                        WhseJournalLine_LT."From Zone Code" := Bin_LT."Zone Code";
                        WhseJournalLine_LT."From Bin Code" := Bin_LT.Code;
                        WhseJournalLine_LT.Validate(Quantity, -Quantity);
                    end;
                "Entry Type"::Transfer:
                    if not Positive then begin
                        Location_LT.TestField("Shipment Bin Code");
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Shipment;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Negative Adjmt.";
                        if ItemJnlLine_PT."Bin Code" = '' then
                            WhseJournalLine_LT.Validate("From Bin Code", Location_LT."Shipment Bin Code")
                        else
                            WhseJournalLine_LT.Validate("From Bin Code", ItemJnlLine_PT."Bin Code");
                        //!!WhseJournalLine_LT.VALIDATE("From Container No.",ItemJnlLine_PT."Container No.");
                        WhseJournalLine_LT.Validate(Quantity, -Quantity);
                    end else begin
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                        Location2_LT.Get(ItemJnlLine_PT."New Location Code");
                        if ItemJnlLine_PT."New Bin Code" = '' then begin
                            //!!          IF Location2_LT."Quality Proved" THEN BEGIN
                            Location2_LT.TestField("Receipt Bin Code");
                            WhseJournalLine_LT.Validate("To Bin Code", Location2_LT."Receipt Bin Code");
                            //!!          END ELSE BEGIN
                            //!!            Location2_LT.TESTFIELD("QA Bin Code");
                            //!!            WhseJournalLine_LT.VALIDATE("To Bin Code",Location2_LT."QA Bin Code");
                            //!!          END;
                        end else
                            WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."New Bin Code");
                        WhseJournalLine_LT.Validate(Quantity, Quantity);
                    end;
                "Entry Type"::Consumption:
                    Error(NotAllowedErr, FieldCaption("Entry Type"), Format("Entry Type"::Consumption));
                "Entry Type"::Output:
                    Error(NotAllowedErr, FieldCaption("Entry Type"), Format("Entry Type"::Output));
            end;
            WhseJournalLine_LT."Registering Date" := WorkDate();

            if ItemJnlLine_PT."Phys. Inventory" then begin
                WhseJournalLine_LT."Registering Date" := ItemJnlLine_PT."Posting Date";
                WhseJournalLine_LT."Phys. Inventory" := ItemJnlLine_PT."Phys. Inventory";
            end;

            if ItemJnlLine_PT."Whse. Source Type" <> 0 then
                WhseJournalLine_LT."Source Type" := ItemJnlLine_PT."Whse. Source Type"
            else
                WhseJournalLine_LT."Source Type" := Database::"Item Journal Line";
            WhseJournalLine_LT."Source Subtype" := ItemJnlLine_PT."Whse. Source Subtype";
            if ItemJnlLine_PT."Whse. Source No." <> '' then
                WhseJournalLine_LT."Source No." := ItemJnlLine_PT."Whse. Source No."
            else
                WhseJournalLine_LT."Source No." := ItemJnlLine_PT."Document No.";
            if ItemJnlLine_PT."Whse. Source Line No." <> 0 then
                WhseJournalLine_LT."Source Line No." := ItemJnlLine_PT."Whse. Source Line No."
            else
                WhseJournalLine_LT."Source Line No." := ItemJnlLine_PT."Line No.";
            WhseJournalLine_LT."Source Subline No." := ItemJnlLine_PT."Whse. Source Subline No.";
            if ItemJnlLine_PT."Whse. Source Document" <> 0 then
                WhseJournalLine_LT."Source Document" := ItemJnlLine_PT."Whse. Source Document"
            else
                WhseJournalLine_LT."Source Document" := WhseJournalLine_LT."Source Document"::"Item Jnl.";
            WhseJournalLine_LT."Source Code" := ItemJnlLine_PT."Whse. Source Code";
            WhseJournalLine_LT."Item Ledger Entry No." := ItemLedgerEntry_LT."Entry No.";
            WhseJournalLine_LT."Reference No." := ItemLedgerEntry_LT."Document No.";

            WhseJournalLine_LT."Reason Code" := ItemJnlLine_PT."Reason Code";
        end;
    end;

    local procedure FillWhseJnlLineBuffer(WarehouseJournalLine_PT: Record "Warehouse Journal Line"; var WhseJournalLine_PTT: Record "Warehouse Journal Line" temporary)
    begin
        // beterna SKe 30.04.2019
        WhseJournalLine_PTT := WarehouseJournalLine_PT;
        WhseJournalLine_PTT."Line No." := NextLineNo_G;
        NextLineNo_G := NextLineNo_G + 10000;
        WhseJournalLine_PTT.Insert();
    end;

    local procedure PostWhseJnlLineBuffer(var WhseJournalLine_PTT: Record "Warehouse Journal Line" temporary)
    var
        WhseJnlRegLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        // beterna SKe 30.04.2019
        WhseJournalLine_PTT.Reset();
        if WhseJournalLine_PTT.FindSet() then
            repeat
                Clear(WhseJnlRegLine_LC);
                WhseJnlRegLine_LC.Run(WhseJournalLine_PTT);
            until WhseJournalLine_PTT.Next() = 0;
        WhseJournalLine_PTT.DeleteAll();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostWhseJnlLineBuffer(var ItemJournalLine_PT: Record "Item Journal Line"; WarehouseJournalLine_PTT: Record "Warehouse Journal Line" temporary; var IsHandled: Boolean)
    begin
    end;
}

