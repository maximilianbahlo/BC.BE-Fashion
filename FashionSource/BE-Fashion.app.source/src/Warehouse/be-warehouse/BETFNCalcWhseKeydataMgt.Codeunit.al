/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
codeunit 5232652 "BET FN Calc Whse Keydata Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Package Header" = ri,
        tabledata "BET FN Package Header Archive" = r,
        tabledata "BET FN Package Line" = r,
        tabledata "Bin Content" = r,
        tabledata "Posted Whse. Shipment Header" = ri,
        tabledata "Warehouse Shipment Header" = ri,
        tabledata "Warehouse Shipment Line" = r,
        tabledata "Warehouse Entry" = r,
        tabledata "Warehouse Activity Line" = r,
        tabledata "Transfer Line" = r;

    /// <summary>
    /// CalcValues.
    /// </summary>
    /// <param name="BinContent_PT">Record "Bin Content".</param>
    /// <param name="NegativeWhseActLine_P">VAR Decimal.</param>
    /// <param name="NegatveTransferiLine_P">VAR Decimal.</param>
    /// <param name="PositiveWhseActLine_P">VAR Decimal.</param>
    /// <param name="PositiveTransferiLine_P">VAR Decimal.</param>
    /// <param name="PhysicalInventory_P">VAR Decimal.</param>
    procedure CalcValues(BinContent_PT: Record "Bin Content"; var NegativeWhseActLine_P: Decimal; var NegatveTransferiLine_P: Decimal; var PositiveWhseActLine_P: Decimal; var PositiveTransferiLine_P: Decimal; var PhysicalInventory_P: Decimal)
    begin
        // aus PAG7374 übernommen

        // Fashion WHS...
        NegativeWhseActLine_P := "-GetNegativWhseActLine"(BinContent_PT."Item No.",
                                                          BinContent_PT."Variant Code",
                                                          BinContent_PT."Location Code",
                                                          BinContent_PT."Zone Code",
                                                          BinContent_PT."Bin Code",
                                                          1,
                                                          false);


        NegatveTransferiLine_P := "-GetNegativTransferLine"(BinContent_PT."Item No.",
                                                            BinContent_PT."Variant Code",
                                                            BinContent_PT."Location Code",
                                                            BinContent_PT."Zone Code",
                                                            BinContent_PT."Bin Code",
                                                            1,
                                                            false);

        PositiveWhseActLine_P := "-GetPositiveWhseActLine"(BinContent_PT."Item No.",
                                                           BinContent_PT."Variant Code",
                                                           BinContent_PT."Location Code",
                                                           BinContent_PT."Zone Code",
                                                           BinContent_PT."Bin Code",
                                                           1,
                                                           false);


        PositiveTransferiLine_P := "-GetPositiveTransferLine"(BinContent_PT."Item No.",
                                                              BinContent_PT."Variant Code",
                                                              BinContent_PT."Location Code",
                                                              BinContent_PT."Zone Code",
                                                              BinContent_PT."Bin Code",
                                                              1,
                                                              false);



        PhysicalInventory_P := CalcPhysicalInventory(BinContent_PT."Item No.",
                                                     BinContent_PT."Variant Code",
                                                     BinContent_PT."Location Code",
                                                     BinContent_PT."Zone Code",
                                                     BinContent_PT."Bin Code",
                                                     false);
    end;

    /// <summary>
    /// CalcPhysicalInventory.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="ZoneCode_P">Code[10].</param>
    /// <param name="BinCode_P">Code[20].</param>
    /// <param name="ShowOnlyLines_P">Boolean.</param>
    /// <returns>Return variable PhysicalInventory_RP of type Decimal.</returns>
    procedure CalcPhysicalInventory(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; ZoneCode_P: Code[10]; BinCode_P: Code[20]; ShowOnlyLines_P: Boolean) PhysicalInventory_RP: Decimal
    var
        WarehouseEntry_LT: Record "Warehouse Entry";
        InventoryQty_L: Decimal;
        NegativeWhseActLine_L: Decimal;
        NegatveTransferiLine_L: Decimal;
    begin
        //Optionswert ShowOnlyLines_P hat aktuell keine Funktion!!!!!!!

        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetFilter("Item No.", ItemNo_P);
        WarehouseEntry_LT.SetFilter("Bin Code", BinCode_P);
        WarehouseEntry_LT.SetFilter("Variant Code", VariantCode_P);
        WarehouseEntry_LT.SetFilter("Location Code", LocationCode_P);
        WarehouseEntry_LT.SetFilter("Zone Code", ZoneCode_P);
        WarehouseEntry_LT.CalcSums("Qty. (Base)");
        InventoryQty_L := WarehouseEntry_LT."Qty. (Base)";


        NegativeWhseActLine_L := "-GetNegativWhseActLine"(ItemNo_P,
                                                          VariantCode_P,
                                                          LocationCode_P,
                                                          ZoneCode_P,
                                                          BinCode_P,
                                                          1,                //Qty. Outstanding
                                                          false);


        NegatveTransferiLine_L := "-GetNegativTransferLine"(ItemNo_P,
                                                            VariantCode_P,
                                                            LocationCode_P,
                                                            ZoneCode_P,
                                                            BinCode_P,
                                                            1,                //Qty. Outstanding
                                                            false);

        PhysicalInventory_RP := InventoryQty_L - NegativeWhseActLine_L - NegatveTransferiLine_L;
    end;

    /// <summary>
    /// Calculates the exact information-bin balance in base units.
    /// </summary>
    /// <param name="BinContent">Actual bin and SKU context.</param>
    /// <returns>Warehouse quantity less pending outbound movement and transfer quantity.</returns>
    procedure CalcPhysicalInventoryForInformation(BinContent: Record "Bin Content"): Decimal
    var
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        TransferLine: Record "Transfer Line";
        MissingContextErr: Label 'MDE bin information for item %1 in location %2, bin %3 has incomplete context. Open the bin content for a valid item and bin.', Comment = '%1 = item, %2 = location, %3 = bin';
    begin
        if (BinContent."Item No." = '') or (BinContent."Location Code" = '') or (BinContent."Bin Code" = '') then
            Error(MissingContextErr, BinContent."Item No.", BinContent."Location Code", BinContent."Bin Code");
        WarehouseEntry.SetRange("Item No.", BinContent."Item No.");
        WarehouseEntry.SetRange("Variant Code", BinContent."Variant Code");
        WarehouseEntry.SetRange("Location Code", BinContent."Location Code");
        WarehouseEntry.SetRange("Zone Code", BinContent."Zone Code");
        WarehouseEntry.SetRange("Bin Code", BinContent."Bin Code");
        WarehouseEntry.CalcSums("Qty. (Base)");
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type"::Movement);
        WarehouseActivityLine.SetRange("Action Type", WarehouseActivityLine."Action Type"::Take);
        WarehouseActivityLine.SetRange("Item No.", BinContent."Item No.");
        WarehouseActivityLine.SetRange("Variant Code", BinContent."Variant Code");
        WarehouseActivityLine.SetRange("Location Code", BinContent."Location Code");
        WarehouseActivityLine.SetRange("Zone Code", BinContent."Zone Code");
        WarehouseActivityLine.SetRange("Bin Code", BinContent."Bin Code");
        WarehouseActivityLine.CalcSums("Qty. Outstanding (Base)");
        TransferLine.SetRange("Item No.", BinContent."Item No.");
        TransferLine.SetRange("Variant Code", BinContent."Variant Code");
        TransferLine.SetRange("Transfer-from Code", BinContent."Location Code");
        TransferLine.SetRange("Transfer-from Bin Code", BinContent."Bin Code");
        TransferLine.CalcSums("Outstanding Qty. (Base)");
        exit(WarehouseEntry."Qty. (Base)" - WarehouseActivityLine."Qty. Outstanding (Base)" - TransferLine."Outstanding Qty. (Base)");
    end;

    /// <summary>
    /// CalcQtyWhseActivityLine.
    /// </summary>
    /// <param name="ActivityTypeFilter_P">Option " ","Put-away",Pick,Movement,"Invt. Put-away","Invt. Pick",,,,,,,,,,All.</param>
    /// <param name="ActionType_P">Option " ",Take,Place,,,,,,,,,,,,,All.</param>
    /// <param name="ProcessType_P">Option Storage,"Whse. Replenishment",,,,,,,,,,,,,,All.</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="ZoneCode_P">Code[10].</param>
    /// <param name="BinCode_P">Code[20].</param>
    /// <param name="QuantityType_P">Option Quantity,"Qty. Outstanding".</param>
    /// <param name="ShowOnlyLines_P">Boolean.</param>
    /// <returns>Return variable OutputQty_RP of type Decimal.</returns>
    procedure CalcQtyWhseActivityLine(ActivityTypeFilter_P: Option " ","Put-away",Pick,Movement,"Invt. Put-away","Invt. Pick",,,,,,,,,,All; ActionType_P: Option " ",Take,Place,,,,,,,,,,,,,All; ProcessType_P: Option Storage,"Whse. Replenishment",,,,,,,,,,,,,,All; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; ZoneCode_P: Code[10]; BinCode_P: Code[20]; QuantityType_P: Option Quantity,"Qty. Outstanding"; ShowOnlyLines_P: Boolean) OutputQty_RP: Decimal
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        PageManagement: Codeunit "Page Management";
    begin
        //Filter für ALL ist immer die Option 15
        //!!ActivityTypeFilter_P --> Alle --> Option 15
        //!!ActionType_P --> Alle --> Option 15
        //!!ProcessType_P --> Alle --> Option 15

        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Activity Type", "Action Type", "BET FN Process Type", "Item No.", "Variant Code", "Location Code",
                                               "Zone Code", "Bin Code");

        if ActivityTypeFilter_P <> ActivityTypeFilter_P::All then
            WarehouseActivityLine_LT.SetRange("Activity Type", ActivityTypeFilter_P);

        if ActionType_P <> ActionType_P::All then
            WarehouseActivityLine_LT.SetRange("Action Type", ActionType_P);

        if ProcessType_P <> ProcessType_P::All then
            WarehouseActivityLine_LT.SetRange("BET FN Process Type", ProcessType_P);

        WarehouseActivityLine_LT.SetFilter("Item No.", ItemNo_P);
        WarehouseActivityLine_LT.SetFilter("Variant Code", VariantCode_P);
        WarehouseActivityLine_LT.SetFilter("Location Code", LocationCode_P);
        WarehouseActivityLine_LT.SetFilter("Zone Code", ZoneCode_P);
        WarehouseActivityLine_LT.SetFilter("Bin Code", BinCode_P);

        if ShowOnlyLines_P then
            Page.Run(PageManagement.GetDefaultLookupPageIDByVar(WarehouseActivityLine_LT), WarehouseActivityLine_LT)
        else
            case QuantityType_P of
                QuantityType_P::Quantity:
                    begin
                        WarehouseActivityLine_LT.CalcSums(Quantity);
                        OutputQty_RP := WarehouseActivityLine_LT.Quantity;
                    end;
                QuantityType_P::"Qty. Outstanding":
                    begin
                        WarehouseActivityLine_LT.CalcSums("Qty. Outstanding");
                        OutputQty_RP := WarehouseActivityLine_LT."Qty. Outstanding";
                    end;
            end;
    end;

    /// <summary>
    /// -GetPositiveWhseActLine.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="ZoneCode_P">Code[10].</param>
    /// <param name="BinCode_P">Code[20].</param>
    /// <param name="QuantityType_P">Option Quantity,"Qty. Outstanding".</param>
    /// <param name="ShowOnlyLines_P">Boolean.</param>
    /// <returns>Return variable OutputQty_RP of type Decimal.</returns>
    procedure "-GetPositiveWhseActLine"(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; ZoneCode_P: Code[10]; BinCode_P: Code[20]; QuantityType_P: Option Quantity,"Qty. Outstanding"; ShowOnlyLines_P: Boolean) OutputQty_RP: Decimal
    begin
        OutputQty_RP := CalcQtyWhseActivityLine(3,                     // - Movement
                                                2,                     // - Place
                                                15,                     // - Alle (akt. Einlagerung / Nachschub)
                                                ItemNo_P,
                                                VariantCode_P,
                                                LocationCode_P,
                                                ZoneCode_P,
                                                BinCode_P,
                                                1,                     // - Restmenge
                                                ShowOnlyLines_P);
    end;

    /// <summary>
    /// -GetNegativWhseActLine.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="ZoneCode_P">Code[10].</param>
    /// <param name="BinCode_P">Code[20].</param>
    /// <param name="QuantityType_P">Option Quantity,"Qty. Outstanding".</param>
    /// <param name="ShowOnlyLines_P">Boolean.</param>
    /// <returns>Return variable OutputQty_RP of type Decimal.</returns>
    procedure "-GetNegativWhseActLine"(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; ZoneCode_P: Code[10]; BinCode_P: Code[20]; QuantityType_P: Option Quantity,"Qty. Outstanding"; ShowOnlyLines_P: Boolean) OutputQty_RP: Decimal
    begin
        OutputQty_RP := CalcQtyWhseActivityLine(3,                     // - Movement
                                                1,                     // - Take
                                                15,                     // - Alle (akt. Einlagerung / Nachschub)
                                                ItemNo_P,
                                                VariantCode_P,
                                                LocationCode_P,
                                                ZoneCode_P,
                                                BinCode_P,
                                                1,                     // - Restmenge
                                                ShowOnlyLines_P);
    end;

    /// <summary>
    /// CalcQtyTransferline.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="FromLocationCode_P">Code[10].</param>
    /// <param name="FromZoneCode_P">Code[10].</param>
    /// <param name="FromBinCode_P">Code[20].</param>
    /// <param name="ToLocationCode_P">Code[10].</param>
    /// <param name="ToZoneCode_P">Code[10].</param>
    /// <param name="ToBinCode_P">Code[20].</param>
    /// <param name="QuantityType_P">Option Quantity,"Qty. Outstanding".</param>
    /// <param name="ShowOnlyLines_P">Boolean.</param>
    /// <returns>Return variable OutputQty_RP of type Decimal.</returns>
    procedure CalcQtyTransferline(ItemNo_P: Code[20]; VariantCode_P: Code[10]; FromLocationCode_P: Code[10]; FromZoneCode_P: Code[10]; FromBinCode_P: Code[20]; ToLocationCode_P: Code[10]; ToZoneCode_P: Code[10]; ToBinCode_P: Code[20]; QuantityType_P: Option Quantity,"Qty. Outstanding"; ShowOnlyLines_P: Boolean) OutputQty_RP: Decimal
    var
        TransferLine_LT: Record "Transfer Line";
        PageManagement: Codeunit "Page Management";
    begin
        //Filter für ALL ist immer die Option 15
        //!!ProcessType_P --> Alle --> Option 15

        TransferLine_LT.Reset();
        TransferLine_LT.SetCurrentKey("Item No.", "Variant Code",
                                      "Transfer-from Code", "BET FN Transfer From Zone Code", "Transfer-from Bin Code",
                                      "Transfer-to Code", "BET FN Transfer To Zone Code", "Transfer-To Bin Code");

        TransferLine_LT.SetFilter("Item No.", ItemNo_P);
        TransferLine_LT.SetFilter("Variant Code", VariantCode_P);
        TransferLine_LT.SetFilter("Transfer-from Code", FromLocationCode_P);
        TransferLine_LT.SetFilter("BET FN Transfer From Zone Code", FromZoneCode_P);
        TransferLine_LT.SetFilter("Transfer-from Bin Code", FromBinCode_P);
        TransferLine_LT.SetFilter("Transfer-to Code", ToLocationCode_P);
        TransferLine_LT.SetFilter("BET FN Transfer To Zone Code", ToZoneCode_P);
        TransferLine_LT.SetFilter("Transfer-To Bin Code", ToBinCode_P);

        if ShowOnlyLines_P then
            Page.Run(PageManagement.GetDefaultLookupPageIDByVar(TransferLine_LT), TransferLine_LT)
        else
            case QuantityType_P of
                QuantityType_P::Quantity:
                    begin
                        TransferLine_LT.CalcSums(Quantity);
                        OutputQty_RP := TransferLine_LT.Quantity;
                    end;
                QuantityType_P::"Qty. Outstanding":
                    begin
                        TransferLine_LT.CalcSums("Outstanding Quantity");
                        OutputQty_RP := TransferLine_LT."Outstanding Quantity";
                    end;
            end;
    end;

    /// <summary>
    /// -GetPositiveTransferLine.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="ZoneCode_P">Code[10].</param>
    /// <param name="BinCode_P">Code[20].</param>
    /// <param name="QuantityType_P">Option Quantity,"Qty. Outstanding".</param>
    /// <param name="ShowOnlyLines_P">Boolean.</param>
    /// <returns>Return variable OutputQty_RP of type Decimal.</returns>
    procedure "-GetPositiveTransferLine"(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; ZoneCode_P: Code[10]; BinCode_P: Code[20]; QuantityType_P: Option Quantity,"Qty. Outstanding"; ShowOnlyLines_P: Boolean) OutputQty_RP: Decimal
    begin
        OutputQty_RP := CalcQtyTransferline(ItemNo_P,
                                           VariantCode_P,
                                           '',
                                           '',
                                           '',
                                           LocationCode_P,
                                           ZoneCode_P,
                                           BinCode_P,
                                           1,                     // - Restmenge
                                           ShowOnlyLines_P);
    end;

    /// <summary>
    /// -GetNegativTransferLine.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="ZoneCode_P">Code[10].</param>
    /// <param name="BinCode_P">Code[20].</param>
    /// <param name="QuantityType_P">Option Quantity,"Qty. Outstanding".</param>
    /// <param name="ShowOnlyLines_P">Boolean.</param>
    /// <returns>Return variable OutputQty_RP of type Decimal.</returns>
    procedure "-GetNegativTransferLine"(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; ZoneCode_P: Code[10]; BinCode_P: Code[20]; QuantityType_P: Option Quantity,"Qty. Outstanding"; ShowOnlyLines_P: Boolean) OutputQty_RP: Decimal
    begin
        OutputQty_RP := CalcQtyTransferline(ItemNo_P,
                                           VariantCode_P,
                                           LocationCode_P,
                                           ZoneCode_P,
                                           BinCode_P,
                                           '',
                                           '',
                                           '',
                                           1,                     // - Restmenge
                                           ShowOnlyLines_P);
    end;

    /// <summary>
    /// CalcFreeAvailQtyForItemVariant.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="ItemVariant_P">Code[10].</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="ZoneCode_P">Code[10].</param>
    /// <returns>Return variable QtyInZone_RP of type Decimal.</returns>
    procedure CalcFreeAvailQtyForItemVariant(ItemNo_P: Code[20]; ItemVariant_P: Code[10]; LocationCode_P: Code[10]; ZoneCode_P: Code[10]) QtyInZone_RP: Decimal
    var
        BinContent_LT: Record "Bin Content";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PhysicalInventory_L: Decimal;
        WhseQuantity_L: Decimal;
    begin
        QtyInZone_RP := 0;


        PhysicalInventory_L := 0;
        WhseQuantity_L := 0;

        BinContent_LT.Reset();
        BinContent_LT.SetRange("Location Code", LocationCode_P);
        BinContent_LT.SetRange("Zone Code", ZoneCode_P);
        BinContent_LT.SetRange("Item No.", ItemNo_P);
        BinContent_LT.SetRange("Variant Code", ItemVariant_P);
        if BinContent_LT.FindSet(false) then
            repeat
                PhysicalInventory_L += CalcPhysicalInventory(BinContent_LT."Item No.",
                                                             BinContent_LT."Variant Code",
                                                             BinContent_LT."Location Code",
                                                             BinContent_LT."Zone Code",
                                                             BinContent_LT."Bin Code",
                                                             false);
            until BinContent_LT.Next() = 0;


        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Location Code", LocationCode_P);
        WarehouseShipmentLine_LT.SetRange("BET FN Zone For Picking", ZoneCode_P);
        WarehouseShipmentLine_LT.SetRange("Item No.", ItemNo_P);
        WarehouseShipmentLine_LT.SetRange("Variant Code", ItemVariant_P);
        WarehouseShipmentLine_LT.SetFilter("BET FN Assigned User ID", '<>%1', '');   //alle WA's die bereits gestartet sind
        if WarehouseShipmentLine_LT.FindSet(false) then
            repeat
                WarehouseShipmentLine_LT.CalcFields("BET FN Quantity In Package");

                WhseQuantity_L := WhseQuantity_L +
                                  (WarehouseShipmentLine_LT."Qty. Outstanding" - WarehouseShipmentLine_LT."BET FN Quantity In Package");

            until WarehouseShipmentLine_LT.Next() = 0;

        QtyInZone_RP := PhysicalInventory_L - WhseQuantity_L;
    end;

    /// <summary>
    /// CalcOutstQtyToPickForWhseShptL.
    /// </summary>
    /// <param name="WhseShipmentDocumentNo_P">Code[20].</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcOutstQtyToPickForWhseShptL(WhseShipmentDocumentNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Decimal
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
        WarehouseShipmentLine_LT.SetFilter("No.", WhseShipmentDocumentNo_P);
        WarehouseShipmentLine_LT.SetFilter("Item No.", ItemNo_P);
        WarehouseShipmentLine_LT.SetFilter("Variant Code", VariantCode_P);
        WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding");

        exit(WarehouseShipmentLine_LT."Qty. Outstanding");
    end;

    /// <summary>
    /// CalcQtyPickedForWhseShptLine.
    /// </summary>
    /// <param name="WhseShipmentDocumentNo_P">Code[20].</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcQtyPickedForWhseShptLine(WhseShipmentDocumentNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Decimal
    var
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetCurrentKey("No.", "Item No.", "Variant Code");
        WarehouseShipmentLine_LT.SetFilter("No.", WhseShipmentDocumentNo_P);
        WarehouseShipmentLine_LT.SetFilter("Item No.", ItemNo_P);
        WarehouseShipmentLine_LT.SetFilter("Variant Code", VariantCode_P);
        WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding");

        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Shipment No.", "Item No.", "Variant Code");
        PackageLine_LT.SetFilter("Shipment No.", WhseShipmentDocumentNo_P);
        PackageLine_LT.SetFilter("Item No.", ItemNo_P);
        PackageLine_LT.SetFilter("Variant Code", VariantCode_P);
        PackageLine_LT.CalcSums(Quantity);

        exit(WarehouseShipmentLine_LT."Qty. Outstanding" - PackageLine_LT.Quantity);
    end;

    /// <summary>
    /// CalcPickedQtyForWhseShptL.
    /// </summary>
    /// <param name="WhseShipmentDocumentNo_P">Code[20].</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcPickedQtyForWhseShptL(WhseShipmentDocumentNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Decimal
    var
        PackageLine_LT: Record "BET FN Package Line";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Shipment No.", "Item No.", "Variant Code");
        PackageLine_LT.SetFilter("Shipment No.", WhseShipmentDocumentNo_P);
        PackageLine_LT.SetFilter("Item No.", ItemNo_P);
        PackageLine_LT.SetFilter("Variant Code", VariantCode_P);
        PackageLine_LT.CalcSums(Quantity);

        exit(PackageLine_LT.Quantity);
    end;

    /// <summary>
    /// CalcPackageLineQty.
    /// </summary>
    /// <param name="PackageLine_PT">VAR Record "BET FN Package Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcPackageLineQty(var PackageLine_PT: Record "BET FN Package Line"): Decimal
    begin
        exit(PackageLine_PT.Quantity);
    end;

    /// <summary>
    /// CalcPackageLineItemFilterQty2.
    /// </summary>
    /// <param name="PackageHeaderNo_P">Code[20].</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="ItemVariant_P">Code[10].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcPackageLineItemFilterQty2(PackageHeaderNo_P: Code[20]; ItemNo_P: Code[20]; ItemVariant_P: Code[10]): Decimal
    var
        PackageLine_LT: Record "BET FN Package Line";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        PackageLine_LT.SetRange("Document No.", PackageHeaderNo_P);
        PackageLine_LT.SetRange("Item No.", ItemNo_P);
        PackageLine_LT.SetRange("Variant Code", ItemVariant_P);

        PackageLine_LT.CalcSums(Quantity);
        exit(PackageLine_LT.Quantity);
    end;

    /// <summary>
    /// NoOfWhsePickingNotStarted.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="BEWarehouseSetup_GT">VAR Record "BET FN BE Warehouse Setup".</param>
    procedure NoOfWhsePickingNotStarted(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var BEWarehouseSetup_GT: Record "BET FN BE Warehouse Setup")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
    begin
        WarehouseShipmentHeader_LT.Reset();
        //!!WarehouseShipmentHeader_LT.setcurrentkey();
        WarehouseShipmentHeader_LT.SetRange(Status, WarehouseShipmentHeader_LT.Status::Released);
        DialogMgt_LC.OpenDialog(WarehouseShipmentHeader_LT.Count(), '');
        if WarehouseShipmentHeader_LT.FindSet(false) then
            repeat
                DialogMgt_LC.UpdateDialog(1);
                PackageHeader_LT.Reset();
                PackageHeader_LT.SetCurrentKey("Shipment No.");
                PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_LT."No.");
                if PackageHeader_LT.IsEmpty() then begin
                    WarehouseShipmentHeader_PT := WarehouseShipmentHeader_LT;
                    if WarehouseShipmentHeader_PT.Insert() then;
                end;
            until WarehouseShipmentHeader_LT.Next() = 0;
        DialogMgt_LC.CloseDialog();
    end;

    /// <summary>
    /// NoOfWhsePickingStarted.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="BEWarehouseSetup_GT">VAR Record "BET FN BE Warehouse Setup".</param>
    procedure NoOfWhsePickingStarted(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var BEWarehouseSetup_GT: Record "BET FN BE Warehouse Setup")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
    begin
        WarehouseShipmentHeader_LT.Reset();
        //!!WarehouseShipmentHeader_LT.setcurrentkey();
        WarehouseShipmentHeader_LT.SetRange(Status, WarehouseShipmentHeader_LT.Status::Released);
        DialogMgt_LC.OpenDialog(WarehouseShipmentHeader_LT.Count(), '');
        if WarehouseShipmentHeader_LT.FindSet(false) then
            repeat
                DialogMgt_LC.UpdateDialog(1);
                PackageHeader_LT.Reset();
                PackageHeader_LT.SetCurrentKey("Shipment No.");
                PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_LT."No.");
                if not PackageHeader_LT.IsEmpty() then begin
                    WarehouseShipmentHeader_PT := WarehouseShipmentHeader_LT;
                    if WarehouseShipmentHeader_PT.Insert() then;
                end;
            until WarehouseShipmentHeader_LT.Next() = 0;
        DialogMgt_LC.CloseDialog();
    end;

    /// <summary>
    /// NoOfWhseSetReadyNotReady.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="BEWarehouseSetup_GT">VAR Record "BET FN BE Warehouse Setup".</param>
    procedure NoOfWhseSetReadyNotReady(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var BEWarehouseSetup_GT: Record "BET FN BE Warehouse Setup")
    var
        PackageLine_LT: Record "BET FN Package Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
    begin
        WarehouseShipmentHeader_LT.Reset();
        //!!WarehouseShipmentHeader_LT.setcurrentkey();
        WarehouseShipmentHeader_LT.SetRange(Status, WarehouseShipmentHeader_LT.Status::Released);
        DialogMgt_LC.OpenDialog(WarehouseShipmentHeader_LT.Count(), '');
        if WarehouseShipmentHeader_LT.FindSet(false) then
            repeat
                DialogMgt_LC.UpdateDialog(1);
                PackageLine_LT.Reset();
                PackageLine_LT.SetCurrentKey("Shipment No.");
                PackageLine_LT.SetRange("Shipment No.", WarehouseShipmentHeader_LT."No.");
                if PackageLine_LT.IsEmpty() then begin
                    WarehouseShipmentHeader_PT := WarehouseShipmentHeader_LT;
                    if WarehouseShipmentHeader_PT.Insert() then;
                end;
            until WarehouseShipmentHeader_LT.Next() = 0;
        DialogMgt_LC.CloseDialog();
    end;

    /// <summary>
    /// WhseDayStatistic.
    /// </summary>
    /// <param name="PostedWhseShipmentHeader_PT">VAR Record "Posted Whse. Shipment Header".</param>
    /// <param name="PackageHeader_PT">VAR Record "BET FN Package Header".</param>
    /// <param name="BEWarehouseSetup_GT">VAR Record "BET FN BE Warehouse Setup".</param>
    procedure WhseDayStatistic(var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var PackageHeader_PT: Record "BET FN Package Header"; var BEWarehouseSetup_GT: Record "BET FN BE Warehouse Setup")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
    begin
        //!!  PackageHeader_PT --> TEMP REC
        //!!  PostedWhseShipmentHeader_PT --> TEMP REC

        PackageHeader_LT.Reset();
        if PackageHeader_LT.FindSet(false) then begin
            DialogMgt_LC.OpenDialog(PackageHeader_LT.Count(), '');
            repeat
                DialogMgt_LC.UpdateDialog(1);

                Clear(PackageHeader_PT);
                PackageHeader_PT.Init();
                PackageHeader_PT.TransferFields(PackageHeader_LT);

                PackageHeader_PT.Insert();
            until PackageHeader_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        PackageHeaderArchive_LT.Reset();
        if PackageHeaderArchive_LT.FindSet(false) then begin
            DialogMgt_LC.OpenDialog(PackageHeaderArchive_LT.Count(), '');
            repeat
                DialogMgt_LC.UpdateDialog(1);

                Clear(PackageHeader_PT);
                PackageHeader_PT.Init();
                PackageHeader_PT.TransferFields(PackageHeaderArchive_LT);

                PackageHeader_PT.Insert();
            until PackageHeaderArchive_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        PostedWhseShipmentHeader_LT.Reset();
        if PostedWhseShipmentHeader_LT.FindSet(false) then begin
            DialogMgt_LC.OpenDialog(PostedWhseShipmentHeader_LT.Count(), '');
            repeat
                DialogMgt_LC.UpdateDialog(1);

                Clear(PostedWhseShipmentHeader_PT);
                PostedWhseShipmentHeader_PT.Init();
                PostedWhseShipmentHeader_PT.TransferFields(PostedWhseShipmentHeader_LT);
                PostedWhseShipmentHeader_PT.Insert();
            until PostedWhseShipmentHeader_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;
}

