/// <summary>
/// [depreciated-objects]
/// Modules:
/// </summary>
codeunit 5079440 "BET FN Item Journal Post Ln FN"
{
    // beterna SKe 30.04.2019 - erstellt.

    TableNo = "Item Journal Line";

    trigger OnRun()
    var
        IsHandled_L: Boolean;
        PostItemJnlLine_L: Boolean;
    begin
        // FN Buchungsfunktion - Buchung einer Item Journal Line mit zugehöriger Warehouse Journal Line
        PostItemJnlLine_L := IsNotInternalWhseMovementBETFN(Rec);
        // Item Journal Line buchen
        if PostItemJnlLine_L then
            PostItemJnlLine(Rec);

        // Umlagerung innerhalb eines Lagerorts
        if (not PostItemJnlLine_L) and not (IsNotInternalWhseMovementBETFN(Rec)) then begin
            Error('Internal whse posting via item jnl line is depreciated.');
            PostOnlyInternalWarehouse_FN(Rec, 0);
            PostOnlyInternalWarehouse_FN(Rec, 1);
        end;

        // Warehouse Journal Lines erstellen und buffern/buchen
        NextLineNo_G := 10000;
        CreateWarehouseLineBuffer_FN(Rec);
        IsHandled_L := false;
        OnBeforePostWhseJnlLineBuffer(Rec, TempWhseJournalLine_GTT, IsHandled_L);
        if not IsHandled_L then
            PostWhseJnlLineBuffer(TempWhseJournalLine_GTT);
    end;

    var
        TempWhseJournalLine_GTT: Record "Warehouse Journal Line" temporary;
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        GlobalItemLedgEntry_G: Integer;
        NextLineNo_G: Integer;

    local procedure PostItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
    begin
        // beterna SKe 30.04.2019
        TempWhseJournalLine_GTT.DeleteAll();
        ItemJnlPostLine_LC.RunWithCheck(ItemJournalLine_PT);
        GlobalItemLedgEntry_G := ItemJournalLine_PT."Item Shpt. Entry No.";
    end;

    local procedure IsNotInternalWhseMovementBETFN(ItemJnlLine: Record "Item Journal Line"): Boolean
    begin
        // beterna SKe 30.04.2019
        // Prüfung auf Umlagerung innerhalb eines Lagerorts
        if (ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::Transfer) and
            (ItemJnlLine."Location Code" = ItemJnlLine."New Location Code") and
            (ItemJnlLine."Dimension Set ID" = ItemJnlLine."New Dimension Set ID") and
            (ItemJnlLine."Value Entry Type" = ItemJnlLine."Value Entry Type"::"Direct Cost") and
            not ItemJnlLine.Adjustment
        then
            exit(false);
        exit(true)

    end;

    /// <summary>
    /// PostOnlyInternalWarehouse_FN.
    /// </summary>
    /// <param name="ItemJnlLine_PT">Record "Item Journal Line".</param>
    /// <param name="WhseDocumentType_P">Option Shipment,Receipt.</param>
    procedure PostOnlyInternalWarehouse_FN(ItemJnlLine_PT: Record "Item Journal Line"; WhseDocumentType_P: Option Shipment,Receipt)
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Location_LT: Record Location;
        WhseJournalLine_LT: Record "Warehouse Journal Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // beterna SKe 30.04.2019
        // aus CU 22: Umlagerung innerhalb eines Lagerorts über Logistikbuchblatt
        BEWarehouseSetup_LT.Get();
        if BEWarehouseSetup_LT."MDE Whse. J. Template" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("MDE Whse. J. Template"));
        if BEWarehouseSetup_LT."MDE Whse. J. Batch Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("MDE Whse. J. Batch Name"));
        case WhseDocumentType_P of
            WhseDocumentType_P::Shipment:
                Location_LT.Get(ItemJnlLine_PT."Location Code");
            WhseDocumentType_P::Receipt:
                Location_LT.Get(ItemJnlLine_PT."New Location Code");
        end;

        if Location_LT."Bin Mandatory" then begin
            // and (not ItemJnlLine_PT."Phys. Inventory")
            Clear(WhseJournalLine_LT);
            WhseJournalLine_LT.Init();

            WhseJournalLine_LT."Journal Template Name" := BEWarehouseSetup_LT."MDE Whse. J. Template";
            WhseJournalLine_LT."Journal Batch Name" := BEWarehouseSetup_LT."MDE Whse. J. Batch Name";

            WhseJournalLine_LT."User ID" := BETFNHelpersGeneral.ReturnUserId();
            WhseJournalLine_LT."Whse. Document No." := ItemJnlLine_PT."Document No.";
            WhseJournalLine_LT."BET FN From Item Journal Line" := true;
            WhseJournalLine_LT.Validate("Location Code", Location_LT.Code);
            WhseJournalLine_LT.Validate("Item No.", ItemJnlLine_PT."Item No.");
            WhseJournalLine_LT.Validate("Variant Code", ItemJnlLine_PT."Variant Code");
            WhseJournalLine_LT."Unit of Measure Code" := ItemJnlLine_PT."Unit of Measure Code";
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
                        WhseJournalLine_LT.Validate(Quantity, ItemJnlLine_PT.Quantity);
                    end;
                WhseDocumentType_P::Receipt:
                    begin
                        //!! Zugang ---------------------
                        WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                        WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                        if ItemJnlLine_PT."New Bin Code" = '' then begin
                            //!!              if Location_LT."Quality Proved" then begin
                            Location_LT.TestField("Receipt Bin Code");
                            WhseJournalLine_LT.Validate("To Bin Code", Location_LT."Receipt Bin Code");
                            //!!              end else begin
                            //!!                Location_LT.TestField("QA Bin Code");
                            //!!                WhseJournalLine_LT.Validate("To Bin Code",Location_LT."QA Bin Code");
                            //!!              end;
                        end else
                            WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."New Bin Code");
                        WhseJournalLine_LT.Validate(Quantity, ItemJnlLine_PT.Quantity);
                    end;
            end;
            WhseJournalLine_LT."Registering Date" := WorkDate();

            if ItemJnlLine_PT."Phys. Inventory" then begin
                WhseJournalLine_LT."Registering Date" := ItemJnlLine_PT."Posting Date";
                WhseJournalLine_LT."Phys. Inventory" := ItemJnlLine_PT."Phys. Inventory";
            end;

            if ItemJnlLine_PT."BET FN Warehouse Source Type" <> 0 then
                WhseJournalLine_LT."Source Type" := ItemJnlLine_PT."BET FN Warehouse Source Type"
            else
                WhseJournalLine_LT."Source Type" := Database::"Item Journal Line";
            WhseJournalLine_LT."Source Subtype" := ItemJnlLine_PT."BET FN Warehouse Source Subt";
            if ItemJnlLine_PT."BET FN Warehouse Source No" <> '' then
                WhseJournalLine_LT."Source No." := ItemJnlLine_PT."BET FN Warehouse Source No"
            else
                WhseJournalLine_LT."Source No." := ItemJnlLine_PT."Document No.";
            if ItemJnlLine_PT."BET FN Warehouse Source Ln No" <> 0 then
                WhseJournalLine_LT."Source Line No." := ItemJnlLine_PT."BET FN Warehouse Source Ln No"
            else
                WhseJournalLine_LT."Source Line No." := ItemJnlLine_PT."Line No.";
            WhseJournalLine_LT."Source Subline No." := ItemJnlLine_PT."BET FN Warehouse Src Subl No";
            if ItemJnlLine_PT."BET FN Warehouse Source Doc" <> Enum::"Warehouse Journal Source Document".FromInteger(0) then
                WhseJournalLine_LT."Source Document" := ItemJnlLine_PT."BET FN Warehouse Source Doc"
            else
                WhseJournalLine_LT."Source Document" := WhseJournalLine_LT."Source Document"::"Item Jnl.";

            WhseJournalLine_LT."Reference No." := ItemJnlLine_PT."Document No.";

            WhseJournalLine_LT."BET FN EAN" := ItemJnlLine_PT."BET FN EAN Code";
#pragma warning disable AL0432
            WhseJournalLine_LT."BET FN Vendor Item No" := ItemJnlLine_PT."BET FN Vendor Item No";
#pragma warning restore AL0432
            WhseJournalLine_LT."BET FN Vendor Item No 50" := ItemJnlLine_PT."BET FN Vendor Item No 50";
            WhseJournalLine_LT."BET FN Size Run" := ItemJnlLine_PT."BET FN Size Run";
            WhseJournalLine_LT."BET FN Size" := ItemJnlLine_PT."BET FN Size";
            WhseJournalLine_LT."BET FN Colour" := ItemJnlLine_PT."BET FN Colour";
            WhseJournalLine_LT."BET FN Item Category Code" := ItemJnlLine_PT."Item Category Code";
            WhseJournalLine_LT."BET FN Item No 2" := ItemJnlLine_PT."BET FN Item No 2";

            OnBeforeFillWhseJnlLineBuffer(WhseJournalLine_LT, ItemJnlLine_PT);

            FillWhseJnlLineBuffer(WhseJournalLine_LT, TempWhseJournalLine_GTT);
        end;

    end;

    local procedure CreateWarehouseLineBuffer_FN(var ItemJnlLine_PT: Record "Item Journal Line")
    var
        ItemLedgerEntryNo_L: Integer;
    begin
        // beterna SKe 30.04.2019
        if ItemJnlLine_PT."Entry Type" in [ItemJnlLine_PT."Entry Type"::Sale, ItemJnlLine_PT."Entry Type"::Purchase, ItemJnlLine_PT."Entry Type"::"Positive Adjmt.", ItemJnlLine_PT."Entry Type"::"Negative Adjmt."] then begin
            ItemLedgerEntryNo_L := GlobalItemLedgEntry_G;
            CreateWarehouseLine_FN(ItemLedgerEntryNo_L, ItemJnlLine_PT);
        end;
        // Umlagerung: in den Lagerplatzposten wird ein Abgang/Zugang erstellt
        if ItemJnlLine_PT."Entry Type" in [ItemJnlLine_PT."Entry Type"::Transfer] then begin
            // Umlagerungsabgang
            ItemLedgerEntryNo_L := GlobalItemLedgEntry_G - 1;
            CreateWarehouseLine_FN(ItemLedgerEntryNo_L, ItemJnlLine_PT);
            // Umlagerungszugang
            ItemLedgerEntryNo_L := GlobalItemLedgEntry_G;
            CreateWarehouseLine_FN(ItemLedgerEntryNo_L, ItemJnlLine_PT);
        end;

    end;

    /// <summary>
    /// CreateWarehouseLine_FN.
    /// </summary>
    /// <param name="ItemLedgEntryNo_P">Integer.</param>
    /// <param name="ItemJnlLine_PT">Record "Item Journal Line".</param>
    procedure CreateWarehouseLine_FN(ItemLedgEntryNo_P: Integer; ItemJnlLine_PT: Record "Item Journal Line")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location2_LT: Record Location;
        Location_LT: Record Location;
        WhseJournalLine_LT: Record "Warehouse Journal Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NotAllowedErr: Label '%1 %2 no allowed.', Comment = '%1 %2';
    begin
        // beterna SKe 30.04.2019
        // Ehemals PostWarehouse_FN() aus CU 22: Buchen einer zugehörigen Warehouse Journal Line aus Item Journal Line
        BEWarehouseSetup_LT.Get();
        if not BEWarehouseSetup_LT."Fashion Whse. Entry Posting" then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("Fashion Whse. Entry Posting"));

        ItemLedgerEntry_LT.Get(ItemLedgEntryNo_P);

        Location_LT.Get(ItemLedgerEntry_LT."Location Code");

        if not (Location_LT."Bin Mandatory") then
            exit;
        //  if ItemJnlLine_PT."Phys. Inventory" then
        //    exit;
        BEWarehouseSetup_LT.Get();
        if BEWarehouseSetup_LT."MDE Whse. J. Template" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("MDE Whse. J. Template"));
        if BEWarehouseSetup_LT."MDE Whse. J. Batch Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("MDE Whse. J. Batch Name"));

        Clear(WhseJournalLine_LT);
        WhseJournalLine_LT.Init();

        WhseJournalLine_LT."Journal Template Name" := BEWarehouseSetup_LT."MDE Whse. J. Template";
        WhseJournalLine_LT."Journal Batch Name" := BEWarehouseSetup_LT."MDE Whse. J. Batch Name";

        WhseJournalLine_LT."User ID" := BETFNHelpersGeneral.ReturnUserId();
        WhseJournalLine_LT."Whse. Document No." := ItemLedgerEntry_LT."Document No.";
        WhseJournalLine_LT."BET FN From Item Journal Line" := true;
        WhseJournalLine_LT.Validate("Location Code", Location_LT.Code);
        WhseJournalLine_LT.Validate("Item No.", ItemLedgerEntry_LT."Item No.");
        WhseJournalLine_LT.Validate("Variant Code", ItemLedgerEntry_LT."Variant Code");
        WhseJournalLine_LT."Unit of Measure Code" := ItemLedgerEntry_LT."Unit of Measure Code";
        WhseJournalLine_LT.Validate("From Zone Code", '');
        WhseJournalLine_LT.Validate("From Bin Code", '');
        WhseJournalLine_LT.Validate("Zone Code", '');
        WhseJournalLine_LT.Validate("Bin Code", '');
        WhseJournalLine_LT.Validate("To Zone Code", '');
        WhseJournalLine_LT.Validate("To Bin Code", '');

        case ItemLedgerEntry_LT."Entry Type" of
            ItemLedgerEntry_LT."Entry Type"::Purchase:
                if ItemLedgerEntry_LT.Positive then begin
                    Location_LT.TestField("Receipt Bin Code");
                    WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                    WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                    if ItemJnlLine_PT."Bin Code" = '' then
                        WhseJournalLine_LT.Validate("To Bin Code", Location_LT."Receipt Bin Code")
                    else
                        WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."Bin Code");
                    WhseJournalLine_LT.Validate(Quantity, ItemLedgerEntry_LT.Quantity);
                end else begin
                    Location_LT.TestField("BET FN Purchase Ret Bin Code");
                    WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Shipment;
                    WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Negative Adjmt.";
                    if ItemJnlLine_PT."Bin Code" = '' then
                        WhseJournalLine_LT.Validate("From Bin Code", Location_LT."BET FN Purchase Ret Bin Code")
                    else
                        WhseJournalLine_LT.Validate("From Bin Code", ItemJnlLine_PT."Bin Code");
                    WhseJournalLine_LT.Validate(Quantity, -ItemLedgerEntry_LT.Quantity);
                end;
            ItemLedgerEntry_LT."Entry Type"::Sale:
                if ItemLedgerEntry_LT.Positive then begin
                    Location_LT.TestField("BET FN Sales Return Bin Code");
                    WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                    WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                    if ItemJnlLine_PT."Bin Code" = '' then
                        WhseJournalLine_LT.Validate("To Bin Code", Location_LT."BET FN Sales Return Bin Code")
                    else
                        WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."Bin Code");
                    WhseJournalLine_LT.Validate(Quantity, ItemLedgerEntry_LT.Quantity);
                end else begin
                    //Verkauf --> WA-Stellplatz
                    Location_LT.TestField("Shipment Bin Code");
                    WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Shipment;
                    WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Negative Adjmt.";
                    if ItemJnlLine_PT."Bin Code" = '' then
                        WhseJournalLine_LT.Validate("From Bin Code", Location_LT."Shipment Bin Code")
                    else
                        WhseJournalLine_LT.Validate("From Bin Code", ItemJnlLine_PT."Bin Code");
                    WhseJournalLine_LT.Validate(Quantity, -ItemLedgerEntry_LT.Quantity);
                end;
            ItemLedgerEntry_LT."Entry Type"::"Positive Adjmt.":
                begin
                    WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                    WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                    if ItemJnlLine_PT."Bin Code" = '' then begin
                        Location_LT.TestField("Adjustment Bin Code");
                        WhseJournalLine_LT.Validate("To Bin Code", Location_LT."Adjustment Bin Code")
                    end else
                        WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."Bin Code");
                    WhseJournalLine_LT.Validate(Quantity, ItemLedgerEntry_LT.Quantity);
                end;
            ItemLedgerEntry_LT."Entry Type"::"Negative Adjmt.":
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
                    WhseJournalLine_LT.Validate(Quantity, -ItemLedgerEntry_LT.Quantity);
                end;
            ItemLedgerEntry_LT."Entry Type"::Transfer:
                if not ItemLedgerEntry_LT.Positive then begin
                    Location_LT.TestField("Shipment Bin Code");
                    WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Shipment;
                    WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Negative Adjmt.";
                    if ItemJnlLine_PT."Bin Code" = '' then
                        WhseJournalLine_LT.Validate("From Bin Code", Location_LT."Shipment Bin Code")
                    else
                        WhseJournalLine_LT.Validate("From Bin Code", ItemJnlLine_PT."Bin Code");
                    //!!WhseJournalLine_LT.Validate("From Container No.",ItemJnlLine_PT."Container No.");
                    WhseJournalLine_LT.Validate(Quantity, -ItemLedgerEntry_LT.Quantity);
                end else begin
                    WhseJournalLine_LT."Whse. Document Type" := WhseJournalLine_LT."Whse. Document Type"::Receipt;
                    WhseJournalLine_LT."Entry Type" := WhseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                    Location2_LT.Get(ItemJnlLine_PT."New Location Code");
                    if ItemJnlLine_PT."New Bin Code" = '' then begin
                        //!!          if Location2_LT."Quality Proved" then begin
                        Location2_LT.TestField("Receipt Bin Code");
                        WhseJournalLine_LT.Validate("To Bin Code", Location2_LT."Receipt Bin Code");
                        //!!          end else begin
                        //!!            Location2_LT.TestField("QA Bin Code");
                        //!!            WhseJournalLine_LT.Validate("To Bin Code",Location2_LT."QA Bin Code");
                        //!!          end;
                    end else
                        WhseJournalLine_LT.Validate("To Bin Code", ItemJnlLine_PT."New Bin Code");
                    WhseJournalLine_LT.Validate(Quantity, ItemLedgerEntry_LT.Quantity);
                end;
            ItemLedgerEntry_LT."Entry Type"::Consumption:
                Error(NotAllowedErr, ItemLedgerEntry_LT.FieldCaption(ItemLedgerEntry_LT."Entry Type"), Format(ItemLedgerEntry_LT."Entry Type"::Consumption));
            ItemLedgerEntry_LT."Entry Type"::Output:
                Error(NotAllowedErr, ItemLedgerEntry_LT.FieldCaption(ItemLedgerEntry_LT."Entry Type"), Format(ItemLedgerEntry_LT."Entry Type"::Output));
        end;
        WhseJournalLine_LT."Registering Date" := WorkDate();

        if ItemJnlLine_PT."Phys. Inventory" then begin
            WhseJournalLine_LT."Registering Date" := ItemJnlLine_PT."Posting Date";
            WhseJournalLine_LT."Phys. Inventory" := ItemJnlLine_PT."Phys. Inventory";
        end;

        if ItemJnlLine_PT."BET FN Warehouse Source Type" <> 0 then
            WhseJournalLine_LT."Source Type" := ItemJnlLine_PT."BET FN Warehouse Source Type"
        else
            WhseJournalLine_LT."Source Type" := Database::"Item Journal Line";
        WhseJournalLine_LT."Source Subtype" := ItemJnlLine_PT."BET FN Warehouse Source Subt";
        if ItemJnlLine_PT."BET FN Warehouse Source No" <> '' then
            WhseJournalLine_LT."Source No." := ItemJnlLine_PT."BET FN Warehouse Source No"
        else
            WhseJournalLine_LT."Source No." := ItemJnlLine_PT."Document No.";
        if ItemJnlLine_PT."BET FN Warehouse Source Ln No" <> 0 then
            WhseJournalLine_LT."Source Line No." := ItemJnlLine_PT."BET FN Warehouse Source Ln No"
        else
            WhseJournalLine_LT."Source Line No." := ItemJnlLine_PT."Line No.";
        WhseJournalLine_LT."Source Subline No." := ItemJnlLine_PT."BET FN Warehouse Src Subl No";
        if ItemJnlLine_PT."BET FN Warehouse Source Doc" <> Enum::"Warehouse Journal Source Document".FromInteger(0) then
            WhseJournalLine_LT."Source Document" := ItemJnlLine_PT."BET FN Warehouse Source Doc"
        else
            WhseJournalLine_LT."Source Document" := WhseJournalLine_LT."Source Document"::"Item Jnl.";
        WhseJournalLine_LT."BET FN Item Ledger Entry No" := ItemLedgerEntry_LT."Entry No.";
        WhseJournalLine_LT."Reference No." := ItemLedgerEntry_LT."Document No.";

        WhseJournalLine_LT."Reason Code" := ItemJnlLine_PT."Reason Code";

        FillWhseJnlLineBuffer(WhseJournalLine_LT, TempWhseJournalLine_GTT);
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillWhseJnlLineBuffer(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; ItemJournalLine_PT: Record "Item Journal Line")
    begin
    end;
}