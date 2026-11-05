/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407675 "BET FN MDE Multi Pick Whse Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Package Header" = rimd,
        tabledata "BET FN Package Line" = rid,
        tabledata "BET FN Picking Carriage Header" = rm,
        tabledata "BET FN Picking Carriage Line" = r,
        tabledata Item = r,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r,
        tabledata "Registered Whse. Activity Hdr." = r,
        tabledata "Warehouse Activity Header" = rm,
        tabledata "Warehouse Activity Line" = rm,
        tabledata "Warehouse Shipment Header" = rm,
        tabledata "Warehouse Shipment Line" = r;

    var
        TempPendingPickingScan: Record "BET FN MDE Process" temporary;
        TempPendingActivityLine: Record "Warehouse Activity Line" temporary;
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        BETFNMDEGeneralMgtGlobal: Codeunit "BET FN MDE General Mgt";

    /// <summary>
    /// InitMDEProcessFromMultiOrder.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    /// <param name="WarehouseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
    procedure InitMDEProcessFromMultiOrder(var MDEProcess_PT: Record "BET FN MDE Process"; var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
        PickCarrStatusErr: Label 'Picking Carriage %1 is in Status %2 and can not used.', Comment = '%1 %2';
        WhseDocAssignedErr: Label '%1 %2 was assigned User %3.', Comment = '%1 %2 %3';
    begin
        ClearPendingPickingIdentity(MDEProcess_PT);
        //Steuerung TEMP extern

        MDEProcess_PT."Source Table" := Database::"Warehouse Activity Header";
        MDEProcess_PT."Source Document Type" := WarehouseActivityHeader_PT.Type::Pick;
        MDEProcess_PT."Process Type" := MDEProcess_PT."Process Type"::"Multi Picking";

        MDEProcess_PT."Source Document No." := WarehouseActivityHeader_PT."No.";

        if PickingCarriageHeader_PT."No." = '' then
            exit;

        if PickingCarriageHeader_PT.Status in [PickingCarriageHeader_PT.Status::"Picking Complete", PickingCarriageHeader_PT.Status::Pack] then
            Error(PickCarrStatusErr, PickingCarriageHeader_PT."No.", PickingCarriageHeader_PT.Status);

        PickingCarriageHeader_PT.TestField(Type, PickingCarriageHeader_PT.Type::"Multi Order");
        MDEProcess_PT."Picking Carriage No." := PickingCarriageHeader_PT."No.";
        PickingCarriageHeader_PT.TestField("Location Code");
        MDEProcess_PT."Location Code" := PickingCarriageHeader_PT."Location Code";

        OnInitMDEProcessFromMultiOrder(MDEProcess_PT, PickingCarriageHeader_PT, WarehouseActivityHeader_PT);

        case PickingCarriageHeader_PT.Status of
            PickingCarriageHeader_PT.Status::Open:
                begin
                    // alte Pakete löschen
                    DeletePackagesForPickingCarriage(PickingCarriageHeader_PT);
                    // Kommissionierung erstellen
                    if WarehouseActivityHeader_PT."No." = '' then begin
                        MDEProcess_PT."Source Document No." := CollectWhseShipmentsForMultiPicking(PickingCarriageHeader_PT, CopyStr(MDEProcess_PT."Location Code", 1, 10));
                        WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, MDEProcess_PT."Source Document No.");
                    end;

                    PickingCarriageHeader_PT."User-ID Picking" := CopyStr(UserId(), 1, MaxStrLen(PickingCarriageHeader_PT."User-ID Picking"));
                    PickingCarriageHeader_PT.Modify();
                end;
            PickingCarriageHeader_PT.Status::Picking:
                begin
                    MDEProcess_PT."Source Document No." := FindWhseActivitityPerPickingCarriage(WarehouseActivityHeader_PT, PickingCarriageHeader_PT);
                    WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, MDEProcess_PT."Source Document No.");
                end
            else
                Error(PickCarrStatusErr, PickingCarriageHeader_PT."No.", Format(PickingCarriageHeader_PT.Status));
        end;

        //Zueghöriger Benutzer schreiben / aktualisieren
        if WarehouseActivityHeader_PT."Assigned User ID" <> UserId() then begin
            if WarehouseActivityHeader_PT."Assigned User ID" <> '' then
                Error(WhseDocAssignedErr, WarehouseActivityHeader_PT.TableCaption(), WarehouseActivityHeader_PT."No.", UserId());
            WarehouseActivityHeader_PT.Validate("Assigned User ID", CopyStr(UserId(), 1, 50));
            WarehouseActivityHeader_PT.Modify();
        end;
        //prüfen ob jedem WA auch ein Container zugewiesen wurde? Wenn die Multi Order manuell erstellt wurde und nicht über die automatische findung
        CheckAllPickLinesHasAContainerNo(WarehouseActivityHeader_PT, PickingCarriageHeader_PT, false, true); //only Check, ShowError
        //nächste Komm Zeile
        MDEPickWhseMgt_LC.WriteNextItemToPickOnMDEProcessContainer(MDEProcess_PT);
        Commit(); // persist the updated MDE process container before continuing
    end;

    #region Lookup

    /// <summary>
    /// LookupPickingCarriage.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    /// <param name="InputBarcode_P">Text.</param>
    /// <param name="Type_P">Option "Multi Order","One Item Order",,,,,All.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure LookupPickingCarriage(var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"; InputBarcode_P: Text; Type_P: Option "Multi Order","One Item Order",,,,,All): Boolean
    begin
        if Type_P <> Type_P::All then
            PickingCarriageHeader_PT.SetFilter(Status, '%1|%2', PickingCarriageHeader_PT.Status::Open, PickingCarriageHeader_PT.Status::Picking);
        case Type_P of
            Type_P::"Multi Order":
                PickingCarriageHeader_PT.SetRange(Type, PickingCarriageHeader_PT.Type::"Multi Order");
            Type_P::"One Item Order":
                PickingCarriageHeader_PT.SetRange(Type, PickingCarriageHeader_PT.Type::"One Item Order");
        end;
        if InputBarcode_P <> '' then begin
            Clear(PickingCarriageHeader_PT);
            PickingCarriageHeader_PT.SetRange("No.", InputBarcode_P);
            if Type_P <> Type_P::All then
                PickingCarriageHeader_PT.SetFilter("User-ID Picking", '%1|%2', UserId(), '');

            if not PickingCarriageHeader_PT.FindSet() then
                exit(false);
        end else begin
            Clear(PickingCarriageHeader_PT);
            if Type_P <> Type_P::All then begin
                PickingCarriageHeader_PT.SetFilter(Status, '%1|%2', PickingCarriageHeader_PT.Status::Open, PickingCarriageHeader_PT.Status::Picking);
                PickingCarriageHeader_PT.SetFilter("User-ID Picking", '%1|%2', UserId(), '');
            end;

            case Type_P of
                Type_P::"Multi Order":
                    PickingCarriageHeader_PT.SetRange(Type, PickingCarriageHeader_PT.Type::"Multi Order");
                Type_P::"One Item Order":
                    PickingCarriageHeader_PT.SetRange(Type, PickingCarriageHeader_PT.Type::"One Item Order");
            end;

            if not (Page.RunModal(Page::"BET FN MDE Picking Carriages", PickingCarriageHeader_PT) = Action::LookupOK) then
                exit(false);
        end;
        exit(true);
    end;
   procedure LookUpBarCode(var ItemReference: Record "Item Reference"; var Item: Record Item; InputBarcode: Text): Boolean
    var
        ItemReference2: Record "Item Reference";
        ItemVariant: Record "Item Variant";
    begin
        if InputBarcode <> '' then begin
            ItemReference2.Reset();
            ItemReference2.BETFNSetGTINReferenceTypeFilter();
            ItemReference2.SetRange("Reference No.", InputBarcode);
            if not ItemReference2.FindFirst() then begin
                Clear(ItemReference);
                exit(false);
            end else
                ItemReference := ItemReference2;

            if not ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code") then
                Clear(ItemVariant);

            if not Item.Get(ItemReference."Item No.") then
                Clear(Item);
        end else begin
            if not (Page.RunModal(0, ItemReference2) = Action::LookupOK) then begin
                Clear(ItemReference);
                exit(false);
            end;

            ItemReference := ItemReference2;

            if not ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code") then
                Clear(ItemVariant);

            if not Item.Get(ItemReference."Item No.") then
                Clear(Item);
        end;

        exit(true);
    end;

    /// <summary>
    /// LookupContainerNo.
    /// </summary>
    /// <param name="PickingCarriageLine_PT">VAR Record "BET FN Picking Carriage Line".</param>
    /// <param name="InputBarcode_P">Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure LookupContainerNo(var PickingCarriageLine_PT: Record "BET FN Picking Carriage Line"; InputBarcode_P: Text): Boolean
    begin
        if InputBarcode_P <> '' then begin
            Clear(PickingCarriageLine_PT);
            PickingCarriageLine_PT.SetCurrentKey(Barcode);
            PickingCarriageLine_PT.SetRange(Barcode, InputBarcode_P);
            if not PickingCarriageLine_PT.FindSet() then
                exit(false);
        end else begin
            Clear(PickingCarriageLine_PT);
            if not (Page.RunModal(0, PickingCarriageLine_PT) = Action::LookupOK) then
                exit(false);
        end;
        exit(true);
    end;

    #endregion Lookup

    #region Process

    /// <summary>
    /// FindWhseActivitityPerPickingCarriage.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">Record "Warehouse Activity Header".</param>
    /// <param name="PickingCarriageHeader_PT">Record "BET FN Picking Carriage Header".</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure FindWhseActivitityPerPickingCarriage(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"): Code[20]
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        PickCarrInUseErr: Label 'Picking Carriage is already used by User %1 for Picking %2.', Comment = '%1 %2';
    begin
        Clear(WarehouseActivityHeader_LT);
        if WarehouseActivityHeader_PT."No." <> '' then
            WarehouseActivityHeader_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");

        WarehouseActivityHeader_LT.SetRange("BET FN Picking Carriage No", PickingCarriageHeader_PT."No.");
        WarehouseActivityHeader_LT.FindFirst();
        if PickingCarriageHeader_PT."User-ID Picking" <> UserId() then
            Error(PickCarrInUseErr, PickingCarriageHeader_PT."User-ID Picking", WarehouseActivityHeader_LT."No.");

        exit(WarehouseActivityHeader_LT."No.");
    end;


    /// <summary>
    /// FindContainerNoFromBarCode.
    /// </summary>
    /// <param name="PickingCarriageLine_PT">VAR Record "BET FN Picking Carriage Line".</param>
    /// <param name="InputBarcode_P">Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindContainerNoFromBarCode(var PickingCarriageLine_PT: Record "BET FN Picking Carriage Line"; InputBarcode_P: Text): Boolean
    begin
        if InputBarcode_P = '' then begin
            Clear(PickingCarriageLine_PT);
            exit(false);
        end;
        if StrLen(InputBarcode_P) > MaxStrLen(PickingCarriageLine_PT.Barcode) then begin
            Clear(PickingCarriageLine_PT);
            exit(false);
        end;
        Clear(PickingCarriageLine_PT);
        PickingCarriageLine_PT.SetCurrentKey(Barcode);
        PickingCarriageLine_PT.SetRange(Barcode, InputBarcode_P);
        if not PickingCarriageLine_PT.FindSet() then begin
            Clear(PickingCarriageLine_PT);
            exit(false);
        end;
        exit(true);
    end;


    /// <summary>
    /// FindPickingCarriageFromContainerNo.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    /// <param name="InputBarcode_P">Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindPickingCarriageFromContainerNo(var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"; InputBarcode_P: Text): Boolean
    var
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
    begin
        if InputBarcode_P = '' then begin
            Clear(PickingCarriageHeader_PT);
            exit(false);
        end;
        if StrLen(InputBarcode_P) > MaxStrLen(PickingCarriageLine_LT.Barcode) then begin
            Clear(PickingCarriageHeader_PT);
            exit(false);
        end;
        Clear(PickingCarriageLine_LT);
        PickingCarriageLine_LT.SetCurrentKey(Barcode);
        PickingCarriageLine_LT.SetRange(Barcode, InputBarcode_P);
        if not PickingCarriageLine_LT.FindFirst() then begin
            Clear(PickingCarriageHeader_PT);
            exit(false);
        end;
        if not PickingCarriageHeader_PT.Get(PickingCarriageLine_LT."Document No.") then begin
            Clear(PickingCarriageHeader_PT);
            exit(false);
        end;
        exit(true);
    end;


    /// <summary>
    /// CheckAllPickLinesHasAContainerNo.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
    /// <param name="PickingCarriageHeader_PT">Record "BET FN Picking Carriage Header".</param>
    /// <param name="OnlyCheck_P">Boolean.</param>
    /// <param name="ShowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckAllPickLinesHasAContainerNo(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"; OnlyCheck_P: Boolean; ShowError_P: Boolean): Boolean
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        UpdateWarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        TempWarehouseShipmentHeader_LTT: Record "Warehouse Shipment Header" temporary;
        TempPickingCarriageHeader: List of [Code[20]];
        FindFreeContainer_L: Boolean;
        CurrContainerNo_L: Code[20];
        FreeContNotFoundErr: Label 'Es wasn''t found a %1.', Comment = '%1';
        InternalErr: Label 'internal Error!';
        MultipleContAssignedErr: Label 'One Whse.Shipment was assigned more than one %1.', Comment = '%1';
        PickCarrNoErr: Label 'For Picking No. %1 was assigned a picking carriage %2.', Comment = '%1 %2';
        IsHandled: Boolean;
        IsHandledOutPut: Boolean;
    begin
        // prüfen das alle KommZeilen je WA einen Container zugewiesen haben
        //1. Wurde auf dem Kopf bereits ein Waagen gesetzt
        if WarehouseActivityHeader_PT."BET FN Picking Carriage No" <> '' then
            if WarehouseActivityHeader_PT."BET FN Picking Carriage No" <> PickingCarriageHeader_PT."No." then begin
                if ShowError_P then
                    Error(PickCarrNoErr, WarehouseActivityHeader_PT."No.", WarehouseActivityHeader_PT."BET FN Picking Carriage No");
                exit(false);
            end;

        //2. Wurde auf dem Zeilen bereits ein Waagen gesetzt (falsche Programmierung..?!?)
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        WarehouseActivityLine_LT.SetFilter("BET FN Picking Carriage No", '<>%1&<>%2', PickingCarriageHeader_PT."No.", '');
        if WarehouseActivityLine_LT.FindFirst() then begin
            if ShowError_P then
                Error(PickCarrNoErr, WarehouseActivityHeader_PT."No.", WarehouseActivityLine_LT."BET FN Picking Carriage No");
            exit(false);
        end;


        //3. wurden allen Zeilen ein Container zugewiesen?
        WarehouseActivityLine_LT.SetRange("BET FN Picking Carriage No");
        WarehouseActivityLine_LT.SetRange("BET FN Picking Container No", '');
        if WarehouseActivityLine_LT.IsEmpty() then
            exit(true);

        OnBeforeOnlyChecks(WarehouseActivityHeader_PT, PickingCarriageHeader_PT, OnlyCheck_P, ShowError_P, IsHandled, IsHandledOutPut);
        if IsHandled then
            exit(IsHandledOutPut);

        //3.1 wenn nur Prüfung, dann mit false raus
        if OnlyCheck_P then
            exit(false);

        //4. Container den WA Zeilen zuweisen!
        TempWarehouseShipmentHeader_LTT.Reset();
        TempWarehouseShipmentHeader_LTT.DeleteAll();

        Clear(TempPickingCarriageHeader);

        //über alle Zeilen gehen und prüfen, wer welche Container Zuordnung bekommen hat
        WarehouseActivityLine_LT.SetRange("BET FN Picking Carriage No");
        WarehouseActivityLine_LT.SetRange("BET FN Picking Container No");

        WarehouseActivityHeader_PT."BET FN Picking Carriage No" := PickingCarriageHeader_PT."No.";
        WarehouseActivityHeader_PT.Modify();

        PickingCarriageHeader_PT."Warehouse Activity Header Type" := WarehouseActivityHeader_PT.Type;
        PickingCarriageHeader_PT."Warehouse Activity Header No." := WarehouseActivityHeader_PT."No.";
        PickingCarriageHeader_PT.Status := PickingCarriageHeader_PT.Status::Picking;
        PickingCarriageHeader_PT.Modify();
        //wenn Ein Artikel Auftrag und Wagen ausgewählt, dann nur ein Behälter existent
        if PickingCarriageHeader_PT.Type = PickingCarriageHeader_PT.Type::"One Item Order" then
            WarehouseActivityHeader_PT.TestField("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type"::"One Item Order")
        else
            WarehouseActivityHeader_PT.TestField("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type"::"Multi Order");

        WarehouseActivityLine_LT.FindSet(true);
        repeat
            //je WA einen Container zuweisen!
            //diesen COntainer dann auf die Whs. Act. Line zuordnen, damit dem Kommissionier der Container + Farbe angezeigt werden kann!
            if not TempWarehouseShipmentHeader_LTT.Get(WarehouseActivityLine_LT."Whse. Document No.") then begin

                //nur ein BEhälter für die Kommissionierung, am Ende wird in einzelne Pakete geschoben
                //Für diesen Wagen existiert nur ein Behälter, der auf alle WAs zugeordnet wird
                if PickingCarriageHeader_PT.Type = PickingCarriageHeader_PT.Type::"One Item Order" then
                    Clear(TempPickingCarriageHeader);

                TempWarehouseShipmentHeader_LTT.Init();
                TempWarehouseShipmentHeader_LTT."No." := WarehouseActivityLine_LT."Whse. Document No.";
                TempWarehouseShipmentHeader_LTT.Insert();

                UpdateWarehouseActivityLine_LT.Reset();
                UpdateWarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityLine_LT."Activity Type");
                UpdateWarehouseActivityLine_LT.SetRange("No.", WarehouseActivityLine_LT."No.");
                UpdateWarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type");
                UpdateWarehouseActivityLine_LT.SetRange("Whse. Document No.", WarehouseActivityLine_LT."Whse. Document No.");
                UpdateWarehouseActivityLine_LT.SetFilter("BET FN Picking Container No", '<>%1', '');
                //wenn bereits ein Container zugewiesen wurde
                if UpdateWarehouseActivityLine_LT.FindFirst() then begin
                    //sollte hier eigentlich nie rein kommen!
                    UpdateWarehouseActivityLine_LT.TestField("BET FN Picking Carriage No", PickingCarriageHeader_PT."No.");

                    //prüfung ob einem WA ausversehen schon mehrere Container zugewiesen wurde, sollte aber nicht sein!
                    UpdateWarehouseActivityLine_LT.SetFilter("BET FN Picking Container No", '<>%1|<>%2', UpdateWarehouseActivityLine_LT."BET FN Picking Container No", '');
                    if not UpdateWarehouseActivityLine_LT.IsEmpty() then
                        Error(MultipleContAssignedErr, UpdateWarehouseActivityLine_LT.FieldCaption("BET FN Picking Container No"));

                    //update auf leere Zeilen
                    CurrContainerNo_L := UpdateWarehouseActivityLine_LT."BET FN Picking Container No";
                    IsContainerNoUsedInWhseActLine(WarehouseActivityHeader_PT, CurrContainerNo_L);//harter Fehler, sollte nicht sein!

                    UpdateWarehouseActivityLine_LT.SetRange("BET FN Picking Container No", '');
                    if IsContainerNoFreeForCurrDocument(CurrContainerNo_L, TempPickingCarriageHeader) then begin
                        UpdateWarehouseActivityLine_LT.ModifyAll("BET FN Picking Carriage No", PickingCarriageHeader_PT."No.");
                        UpdateWarehouseActivityLine_LT.ModifyAll("BET FN Picking Container No", CurrContainerNo_L);
                        //Paket erstellen
                        FindOrCreatePackageForContainer(PackageHeader_LT, TempWarehouseShipmentHeader_LTT."No.", WarehouseActivityHeader_PT."No.", PickingCarriageHeader_PT."No.", CurrContainerNo_L);
                    end else
                        Error(InternalErr);
                end else begin
                    //Frei Wagen zuordnen
                    FindFreeContainer_L := false;
                    PickingCarriageLine_LT.Reset();
                    PickingCarriageLine_LT.SetRange("Document No.", PickingCarriageHeader_PT."No.");
                    PickingCarriageLine_LT.FindSet();
                    repeat
                        CurrContainerNo_L := CopyStr(PickingCarriageLine_LT.Barcode, 1, MaxStrLen(CurrContainerNo_L));
                        IsContainerNoUsedInWhseActLine(WarehouseActivityHeader_PT, CurrContainerNo_L);//harter Fehler, sollte nicht sein!
                        UpdateWarehouseActivityLine_LT.SetRange("BET FN Picking Container No", '');
                        if IsContainerNoFreeForCurrDocument(CurrContainerNo_L, TempPickingCarriageHeader) then begin
                            UpdateWarehouseActivityLine_LT.ModifyAll("BET FN Picking Carriage No", PickingCarriageHeader_PT."No.");
                            UpdateWarehouseActivityLine_LT.ModifyAll("BET FN Picking Container No", CurrContainerNo_L);
                            FindFreeContainer_L := true;
                            //Paket erstellen
                            FindOrCreatePackageForContainer(PackageHeader_LT, TempWarehouseShipmentHeader_LTT."No.", WarehouseActivityHeader_PT."No.", PickingCarriageHeader_PT."No.", CurrContainerNo_L);
                        end;
                    until (PickingCarriageLine_LT.Next() = 0) or FindFreeContainer_L;
                    if not FindFreeContainer_L then
                        Error(FreeContNotFoundErr, WarehouseActivityLine_LT.FieldCaption("BET FN Picking Container No"));
                end;
            end;
        until WarehouseActivityLine_LT.Next() = 0;


        exit(false);
    end;

    local procedure IsContainerNoFreeForCurrDocument(CurrContainerNo_P: Code[20]; var PickingCarriageHeader: List of [Code[20]]): Boolean
    begin
        // Check if the current container number already exists in the list
        if not PickingCarriageHeader.Contains(CurrContainerNo_P) then begin
            // Add the current container number to the list
            PickingCarriageHeader.Add(CurrContainerNo_P);
            exit(true); // Container number was free and is now added
        end;

        // If it already exists, return false
        exit(false);
    end;


    local procedure IsContainerNoUsedInWhseActLine(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; CurrContainerNo_P: Code[20]): Boolean
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        PickContAlreadyUsedErr: Label '%1 %2 used in an other picking document.', Comment = '%1 %2';
    begin
        //Darf nichtt sein, aber als Prüfung für den Anfang nicht verkehrt
        //Kann vorkommen, wenn beim Kommissionierung leer gemeldet wird, und die Zeile nicht mehr kommissioniert wird.
        //Der Versand durch ist, und der Wagen freigegeben wird, aber der WA noch nicht gebucht ist, erst wenn WA gebucht wird, wir die Kommissionierung gelösscht (inkl. Zeilen)

        //Projekt? Entweder manuell die KommZeilen löschen, oder spätestens auf den Wechsel des Status offen, die restlichen KommZeilen den Wert entfernen!
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetFilter("No.", '<>%1', WarehouseActivityHeader_PT."No.");
        WarehouseActivityLine_LT.SetRange("BET FN Picking Container No", CurrContainerNo_P);
        if not WarehouseActivityLine_LT.IsEmpty() then
            Error(PickContAlreadyUsedErr, WarehouseActivityLine_LT.FieldCaption("BET FN Picking Container No"), CurrContainerNo_P);
        exit(false);
    end;

    #endregion Process

    #region Pakete

    /// <summary>
    /// DeletePackagesForPickingCarriage.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">Record "BET FN Picking Carriage Header".</param>
    procedure DeletePackagesForPickingCarriage(PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
    begin
        Clear(PickingCarriageLine_LT);
        PickingCarriageLine_LT.SetRange("Document No.", PickingCarriageHeader_PT."No.");
        if PickingCarriageLine_LT.FindSet() then
            repeat
                PackageHeader_LT.ReadIsolation(PackageHeader_LT.ReadIsolation::UpdLock);

                if PackageHeader_LT.Get(PickingCarriageLine_LT.Barcode) then begin
                    //Wenn jemand die Kommissionierung löscht und die Komm Waagen und deren Pakete auch, ist die Ware weg
                    //Wie geht man mit so einem Fall um
                    //Ware von WA Zone zurück in Komm Zone --> Paket manuell leeren?
                    //oder im Versand umpacken dann ist das "Paketet" auch leer
                    //Dann kann Komm Beleg gelöscht werden
                    PackageHeader_LT.CalcFields(Quantity);
                    PackageHeader_LT.TestField(Quantity, 0);
                    PackageHeader_LT.TestField("Is Picking Container", true);
                    PackageHeader_LT.Delete(); //kein true mehr, nicht notwendig
                end;
            until PickingCarriageLine_LT.Next() = 0;
    end;


    /// <summary>
    /// FindOrCreatePackageForContainer.
    /// </summary>
    /// <param name="PackageHeader_PT">VAR Record "BET FN Package Header".</param>
    /// <param name="WarehouseShipmentNo_P">Code[20].</param>
    /// <param name="WarehouseActivityNo_P">Code[20].</param>
    /// <param name="PickingCarriageNo_P">Code[10].</param>
    /// <param name="PickingContainerNo_P">Code[10].</param>
    procedure FindOrCreatePackageForContainer(var PackageHeader_PT: Record "BET FN Package Header"; WarehouseShipmentNo_P: Code[20]; WarehouseActivityNo_P: Code[20]; PickingCarriageNo_P: Code[20]; PickingContainerNo_P: Code[20])
    var
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        GeneralScanMgt_LC: Codeunit "BET FN General Scan Mgt";
    begin
        WarehouseShipmentHeader_LT.Get(WarehouseShipmentNo_P);
        if not PackageHeader_PT.Get(PickingContainerNo_P) then begin
            GeneralScanMgt_LC.SetPickingDocument(WarehouseActivityNo_P);
            GeneralScanMgt_LC.CreatePackageHeader(WarehouseShipmentHeader_LT, PickingContainerNo_P);

            PackageHeader_PT.Get(PickingContainerNo_P);
            //Bild zuweisen
            PickingCarriageLine_LT.Reset();
            PickingCarriageLine_LT.SetRange("Document No.", PickingCarriageNo_P);
            PickingCarriageLine_LT.SetRange(Barcode, PickingContainerNo_P);
            PickingCarriageLine_LT.FindFirst();
            PickingCarriageLine_LT.CalcFields(Picture);
            Clear(PackageHeader_PT."Picking Container Picture");
            PackageHeader_PT."Is Picking Container" := true;
            if PickingCarriageLine_LT.Picture.HasValue() then
                PackageHeader_PT."Picking Container Picture" := PickingCarriageLine_LT.Picture; //reicht das

            if WarehouseShipmentHeader_LT."BET FN Picking Type" = "BET FN Picking Type"::"One Item Order".AsInteger() then
                PackageHeader_PT."Shipment No." := '';

            PackageHeader_PT.Modify();
        end;
    end;

    #endregion Pakete

    #region create multi picking document

    /// <summary>
    /// CollectWhseShipmentsForMultiPicking.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure CollectWhseShipmentsForMultiPicking(var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"; LocationCode_P: Code[10]): Code[20]
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        TempWarehouseShipmentHeader_LTT: Record "Warehouse Shipment Header" temporary;
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
        ReturnValue: Code[20];
        NoOfKLTs_L: Integer;
        NoOfWhseShipmentsToCollect_L: Integer;
    begin
        OnBeforeCollectWhseShipmentsForMultiPicking(PickingCarriageHeader_PT, LocationCode_P, ReturnValue, IsHandled);
        if IsHandled then
            exit(ReturnValue);
        //Am Status WA Picking Typ, wird erkannt, ob ein WA Multi ist oder nicht
        //Der Status kann manuell bzw. wird noch automatisch bei Freigabe gerechnet anhand Parameter
        NoOfWhseShipmentsToCollect_L := 0; //falls in einer Einrichtung eine BEschränkung gemacht werden möchte, max N Container für einen Waagen
        // Plätze auf dem Kommi-Wagen?
        Clear(PickingCarriageLine_LT);
        PickingCarriageLine_LT.SetRange("Document No.", PickingCarriageHeader_PT."No.");
        NoOfKLTs_L := PickingCarriageLine_LT.Count();
        if (NoOfKLTs_L < NoOfWhseShipmentsToCollect_L) or (NoOfWhseShipmentsToCollect_L = 0) then
            NoOfWhseShipmentsToCollect_L := NoOfKLTs_L;

        case PickingCarriageHeader_PT.Type of
            PickingCarriageHeader_PT.Type::"One Item Order":
                begin
                    BEWarehouseSetup_LT.Get();
                    if not BEWarehouseSetup_LT."Activate One Item Orders" then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("Activate One Item Orders"));
                    BEWarehouseSetup_LT.TestField("No. of. Order per Pick");
                    NoOfWhseShipmentsToCollect_L := BEWarehouseSetup_LT."No. of. Order per Pick";
                end;
        end;


        // 1. Finden aller MOP-fähigen, nocht nicht verwendeten WAs,
        Clear(WarehouseShipmentHeader_LT);
        TempWarehouseShipmentHeader_LTT.Reset();
        TempWarehouseShipmentHeader_LTT.DeleteAll();

        WarehouseShipmentHeader_LT.Reset();
        WarehouseShipmentHeader_LT.SetRange("Location Code", LocationCode_P);
        WarehouseShipmentHeader_LT.SetRange(Status, WarehouseShipmentHeader_LT.Status::Released);
        case PickingCarriageHeader_PT.Type of
            PickingCarriageHeader_PT.Type::"Multi Order":
                WarehouseShipmentHeader_LT.SetRange("BET FN Picking Type", WarehouseShipmentHeader_LT."BET FN Picking Type"::"Multi Order");
            PickingCarriageHeader_PT.Type::"One Item Order":
                WarehouseShipmentHeader_LT.SetRange("BET FN Picking Type", WarehouseShipmentHeader_LT."BET FN Picking Type"::"One Item Order");
        end;
        WarehouseShipmentHeader_LT.SetFilter("Document Status", '<>%1&<>%2&<>%3&<>%4',
            WarehouseShipmentHeader_LT."Document Status"::"Completely Picked",
            WarehouseShipmentHeader_LT."Document Status"::"Completely Shipped",
            WarehouseShipmentHeader_LT."Document Status"::"Partially Picked",
            WarehouseShipmentHeader_LT."Document Status"::"Partially Shipped");
        WarehouseShipmentHeader_LT.SetRange("BET FN No Printed", 0);
        OnAfterFilterWhseShipment(WarehouseShipmentHeader_LT, PickingCarriageHeader_PT, LocationCode_P);
        WarehouseShipmentHeader_LT.ReadIsolation(IsolationLevel::UpdLock);
        if WarehouseShipmentHeader_LT.FindSet() then
            repeat
                if not WhseShipmentAlreadyInMultiPicking(WarehouseShipmentHeader_LT) then
                    AddWhseShptHeader(TempWarehouseShipmentHeader_LTT, WarehouseShipmentHeader_LT);
            until (WarehouseShipmentHeader_LT.Next() = 0) or (TempWarehouseShipmentHeader_LTT.Count() = NoOfWhseShipmentsToCollect_L);

        if TempWarehouseShipmentHeader_LTT.Count() > 0 then
            exit(CreateWhsePickFromWhseWorksheetLine(TempWarehouseShipmentHeader_LTT, LocationCode_P));

        exit('');
    end;

    /// <summary>
    /// WhseShipmentAlreadyInMultiPicking.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure WhseShipmentAlreadyInMultiPicking(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        Clear(WarehouseActivityLine_LT);
        WarehouseActivityLine_LT.SetCurrentKey("Activity Type", "No.", "Whse. Document Type", "Whse. Document No.", "Whse. Document Line No.");
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityLine_LT."Activity Type"::Pick);
        WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
        WarehouseActivityLine_LT.SetRange("Whse. Document No.", WarehouseShipmentHeader_PT."No.");
        if WarehouseActivityLine_LT.IsEmpty() then
            exit(false)
        else
            exit(true);
    end;

    /// <summary>
    /// AddWhseShptHeader.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PTT">Temporary VAR Record "Warehouse Shipment Header".</param>
    /// <param name="WarehouseShipmentHeader_LT">Record "Warehouse Shipment Header".</param>
    procedure AddWhseShptHeader(var WarehouseShipmentHeader_PTT: Record "Warehouse Shipment Header" temporary; WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header")
    begin
        if not WarehouseShipmentHeader_PTT.Get(WarehouseShipmentHeader_LT."No.") then begin
            WarehouseShipmentHeader_PTT.Init();
            WarehouseShipmentHeader_PTT."No." := WarehouseShipmentHeader_LT."No.";
            WarehouseShipmentHeader_PTT."Shipment Date" := WarehouseShipmentHeader_LT."Shipment Date";
            WarehouseShipmentHeader_PTT.Insert();
        end;
    end;

    /// <summary>
    /// CreateWhsePickFromWhseWorksheetLine.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PTT">Temporary VAR Record "Warehouse Shipment Header".</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure CreateWhsePickFromWhseWorksheetLine(var WarehouseShipmentHeader_PTT: Record "Warehouse Shipment Header" temporary; LocationCode_P: Code[10]): Code[20]
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WhseShipmentsCreatePick_LR: Report "BET FN Whse Shipments Crt Pick";
        FirstActivityNo_L: Code[20];
        LastActivityNo_L: Code[20];
        MUltiplePickDocCreatedErr: Label 'More than one Picking Documents was created.';
        PickDocNotCreatedErr: Label 'Didn''t create a Picking Document.';
    begin
        //gesammelte WA's in den Standard Komm Vorschlag übernehmen
        //von dort aus die Multi Kommissionierung erstellen
        //Status Multi und Sortierung wird alles bereits mit gegeben

        //neuen Report WhseShipmentsCreatePick_LR, dort N WAs übermitteln, und diese werden in eine Kommissionierung übergeben
        Clear(WarehouseShipmentHeader_LT);
        WarehouseShipmentHeader_LT.Reset();

        WarehouseShipmentHeader_PTT.Reset();
        WarehouseShipmentHeader_PTT.FindSet();
        repeat
            WarehouseShipmentHeader_LT.Get(WarehouseShipmentHeader_PTT."No.");
            WarehouseShipmentHeader_LT.Mark(true);
        until WarehouseShipmentHeader_PTT.Next() = 0;

        WarehouseShipmentHeader_LT.MarkedOnly(true);
        // Error('Anzahl WAs: '+Format(WarehouseShipmentHeader_LT.Count()));
        Clear(WhseShipmentsCreatePick_LR);
        OnCreateWhsePickFromWhseWorksheetLineBeforeRunReport(WhseShipmentsCreatePick_LR, WarehouseShipmentHeader_LT, LocationCode_P);
        WhseShipmentsCreatePick_LR.SetTableView(WarehouseShipmentHeader_LT);
        WhseShipmentsCreatePick_LR.UseRequestPage(false);
        WhseShipmentsCreatePick_LR.RunModal();
        WhseShipmentsCreatePick_LR.OnAfterPostReport(FirstActivityNo_L, LastActivityNo_L);
        if FirstActivityNo_L = '' then
            Error(PickDocNotCreatedErr);

        if FirstActivityNo_L <> LastActivityNo_L then
            Error(MUltiplePickDocCreatedErr);
        exit(FirstActivityNo_L);
    end;

    #endregion create multi picking document

    #region Calc Multi

    /// <summary>
    /// CheckAndCalculatePickingTypInWhseShipment.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    procedure CheckAndCalculatePickingTypInWhseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        IsMultiOrder_L: Boolean;
        NoOfSumQuantity_L: Decimal;
        NoOfLines_L: Integer;
    begin
        if not BEWarehouseSetup_LT.Get() then
            exit;

        if BEWarehouseSetup_LT."Mulit Order Max.No.Of.Pos.Whse" <= 0 then
            exit;

        if BEWarehouseSetup_LT."Mulit Order Max.No.Of.Qty.Whse" <= 0 then
            exit;

        if WarehouseShipmentHeader_PT."BET FN Picking Type" = WarehouseShipmentHeader_PT."BET FN Picking Type"::"One Item Order" then
            exit;

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        NoOfLines_L := WarehouseShipmentLine_LT.Count();
        WarehouseShipmentLine_LT.CalcSums("Qty. Outstanding");
        NoOfSumQuantity_L := WarehouseShipmentLine_LT."Qty. Outstanding";

        IsMultiOrder_L := (NoOfLines_L <= BEWarehouseSetup_LT."Mulit Order Max.No.Of.Pos.Whse") and
                          (NoOfSumQuantity_L <= BEWarehouseSetup_LT."Mulit Order Max.No.Of.Qty.Whse");
        OnAfterCalcIsMultiOrder(WarehouseShipmentHeader_PT, IsMultiOrder_L);
        if IsMultiOrder_L then
            if WarehouseShipmentHeader_PT."BET FN Picking Type" <> WarehouseShipmentHeader_PT."BET FN Picking Type"::"Multi Order" then begin
                //prüfung ob  Kom existiert, sollte nicht Fehlschlagen da ein WA nicht zurück gesetzt werden kann, wenn Komm Zeilen existieren
                //Und bei WA erstellen existieren auch keine Komm Zeilen
                //nur wichtig, wenn das Kennzeichen manuell umgestellt wird
                WarehouseShipmentHeader_PT.Validate("BET FN Picking Type", WarehouseShipmentHeader_PT."BET FN Picking Type"::"Multi Order");
                WarehouseShipmentHeader_PT.Modify();
            end;
    end;

    #endregion Calc Multi

    #region misc

    /// <summary>
    /// FindCurrentActivityLine.
    /// </summary>
    /// <param name="MDEProcess_PTT">Record "BET FN MDE Process".</param>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindCurrentActivityLine(MDEProcess_PTT: Record "BET FN MDE Process"; var WarehouseActivityLine_PT: Record "Warehouse Activity Line"): Boolean
    begin
        if not WarehouseActivityLine_PT.Get(MDEProcess_PTT."Source Document Type", MDEProcess_PTT."Source Document No.", MDEProcess_PTT."Next Source Document Line No.") then begin
            Clear(WarehouseActivityLine_PT);
            exit(false)
        end;
        exit(true);
    end;


    /// <summary>
    /// DeletePickingCarriage.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">Record "Warehouse Activity Header".</param>
    procedure DeletePickingCarriage(WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
        RegisteredWhseActivityHdr: Record "Registered Whse. Activity Hdr.";
        PickingCarriageFunctions_LC: Codeunit "BET FN Picking Carriage Funcs";
    begin
        //WENN Whse. Act. Header gelöscht wird, wo eventuell ein Waagen hinterlegt war, dann muss der Waagen vom Status offen gestellt werden, Pakete gelöscht werden
        if WarehouseActivityHeader_PT."BET FN Picking Carriage No" = '' then
            exit;
        //wenn gebucht wurde, dann nix machen, dann wird auch gelöscht, wenn keine Zeilen existieren
        if WarehouseActivityHeader_PT."Last Registering No." <> '' then
            exit;

        RegisteredWhseActivityHdr.Reset();
        RegisteredWhseActivityHdr.SetCurrentKey("Whse. Activity No.");
        RegisteredWhseActivityHdr.SetRange("Whse. Activity No.", WarehouseActivityHeader_PT."No.");
        if not RegisteredWhseActivityHdr.IsEmpty() then
            exit;

        PickingCarriageHeader_LT.Get(CopyStr(WarehouseActivityHeader_PT."BET FN Picking Carriage No", 1, MaxStrLen(PickingCarriageHeader_LT."No.")));
        if PickingCarriageHeader_LT.Status <> PickingCarriageHeader_LT.Status::Open then begin

            //manuelles löschen
            PickingCarriageFunctions_LC.ReOpenPickingCarriage(PickingCarriageHeader_LT);
            DeletePackagesForPickingCarriage(PickingCarriageHeader_LT);
        end;
    end;

    #endregion misc

    #region RePack PC

    /// <summary>
    /// RePackContainer.
    /// </summary>
    /// <param name="ContainerNo_P">Code[20].</param>
    /// <param name="PackageType_P">Code[10].</param>
    /// <param name="WarehouseShipmentNo_P">Code[20].</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure RePackContainer(ContainerNo_P: Code[20]; PackageType_P: Code[10]; WarehouseShipmentNo_P: Code[20]): Code[20]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ContainerPackageHeader_LT: Record "BET FN Package Header";
        WhseShipPackageHeader_LT: Record "BET FN Package Header";
        ContainerPackageLine_LT: Record "BET FN Package Line";
        WhseShipPackageLine_LT: Record "BET FN Package Line";
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
        BETFNGeneralScanMgt: Codeunit "BET FN General Scan Mgt";
        PickingCarriageFunctions_LC: Codeunit "BET FN Picking Carriage Funcs";
        IsHandled: Boolean;
    begin
        ContainerPackageHeader_LT.Get(ContainerNo_P);
        FashionSetup_LT.Get();

        WhseShipPackageHeader_LT.Init();
        WhseShipPackageHeader_LT."No." := '';

        WhseShipPackageHeader_LT.TransferFields(ContainerPackageHeader_LT);
        WhseShipPackageHeader_LT."No." := '';
        WhseShipPackageHeader_LT."Is Picking Container" := false;
        WhseShipPackageHeader_LT."Shipping Unit" := PackageType_P;
        if WarehouseShipmentNo_P <> '' then begin
            WhseShipPackageHeader_LT."Shipment No." := WarehouseShipmentNo_P;
            BETFNGeneralScanMgt.FillAddionalFieldsPackageHeader(WhseShipPackageHeader_LT, WarehouseShipmentNo_P);
        end;

        // Wird aus der Sammelbox bei OIO-Komm. der WA gezogen, an dem die Sammelbox hängt, kommt ein Gewichtsfehler. Dennoch kann man den WA verbuchen und die Sammelbox dadurch löschen
        AssignPickingContainerToNextWhseShpm(WhseShipPackageHeader_LT);

        OnRepackContainerOnBeforeWhseShipPackageInsert(WhseShipPackageHeader_LT);

        WhseShipPackageHeader_LT.Insert(true);

        Clear(ContainerPackageLine_LT);
        ContainerPackageLine_LT.SetRange("Document No.", ContainerPackageHeader_LT."No.");
        //Komm und Versand ein Artikel Auftrge sind in einem Containiner N WA's, die im Versand umgepackt werden
        if WarehouseShipmentNo_P <> '' then
            ContainerPackageLine_LT.SetRange("Shipment No.", WarehouseShipmentNo_P);

        if ContainerPackageLine_LT.FindSet() then
            repeat
                WhseShipPackageLine_LT.Init();
                WhseShipPackageLine_LT.TransferFields(ContainerPackageLine_LT);
                WhseShipPackageLine_LT."Document No." := WhseShipPackageHeader_LT."No.";
                //    WAPackageLine_LT."Picked from User" := KLTPackageLine_LT."Create from User";
                //    WAPackageLine_LT."Picked at Date" := KLTPackageLine_LT."Create at Date";
                //    WAPackageLine_LT."Picked at Time" := KLTPackageLine_LT."Create at Time";
                WhseShipPackageLine_LT."Create from User" := BETFNHelpersGeneral.ReturnUserId();
                WhseShipPackageLine_LT."Create at Date" := WorkDate();
                WhseShipPackageLine_LT."Create at Time" := Time();
                WhseShipPackageLine_LT.Insert();

                ContainerPackageLine_LT.Delete();
            until ContainerPackageLine_LT.Next() = 0;

        ContainerPackageLine_LT.Reset();
        ContainerPackageLine_LT.SetRange("Document No.", ContainerPackageHeader_LT."No.");
        if ContainerPackageLine_LT.IsEmpty() then
            ContainerPackageHeader_LT.Delete();

        OnBeforeFindPickingCarriageFromContainerNo(PickingCarriageHeader_LT, ContainerNo_P, IsHandled);
        if IsHandled then
            exit(WhseShipPackageHeader_LT."No.");

        FindPickingCarriageFromContainerNo(PickingCarriageHeader_LT, ContainerNo_P);
        if PickingCarriageFunctions_LC.CheckReOpenPickingCarriage(PickingCarriageHeader_LT) then
            PickingCarriageFunctions_LC.ReOpenPickingCarriage(PickingCarriageHeader_LT);

        exit(WhseShipPackageHeader_LT."No.");
    end;

    #endregion RePack PC

    #region Handle Scan
    /// <summary>
    /// Process Scan from MDE Pick Multi Order Page
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="BETFNPickingCarriageHeader">VAR Record "BET FN Picking Carriage Header".</param>
    /// <param name="WarehouseActivityHeader">VAR Record "Warehouse Activity Header".</param>
    /// <param name="Value"></param>
    /// <param name="ErrorText"></param>
    /// <returns>true, if scanned input was processed, false if not</returns>
    procedure HandleScanFieldValidatePickMultiOrder(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary
                                                    ; var BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header"
                                                    ; var WarehouseActivityHeader: Record "Warehouse Activity Header"
#pragma warning disable AA0150
                                                    ; var Value: Text[50]
#pragma warning restore AA0150
                                                    ; var ErrorText: Text): Boolean
    var
        CurrentActivityLine: Record "Warehouse Activity Line";
        TempBeforeScan: Record "BET FN MDE Process" temporary;
        TempScanResult: Record "BET FN MDE Process" temporary;
        BETFNMDEPostDocuments: Codeunit "BET FN MDE Post Documents";
        KnownIdentity: Boolean;
        BETFNMDEScannedValue: Enum "BET FN MDE Scanned Value";
        PendingScanErr: Label 'Picking %1, line %2 has no valid pending item scan for container %3. Scan the current bin and item again after changing the pick, trolley, container or quantity.', Comment = '%1 = pick, %2 = activity line, %3 = expected container';
    begin
        Clear(ErrorText);
        TempBeforeScan := TempBETFNMDEProcess;
        BETFNMDEScannedValue := BETFNMDEGeneralMgtGlobal.WhatIsScanned(Value);
        case BETFNMDEScannedValue of
            "BET FN MDE Scanned Value"::"Picking Trolley":
                begin
                    ClearPendingPickingIdentity(TempBETFNMDEProcess);
                    if not ScanPickingCarriage(BETFNPickingCarriageHeader, WarehouseActivityHeader, TempBETFNMDEProcess, Value) then begin
                        ErrorText := GetErrorMessageNoPickCarriageFound(Value);
                        exit(false);
                    end;
                    exit(true);
                end;
            "BET FN MDE Scanned Value"::Bin:
                begin
                    ClearPendingPickingIdentity(TempBETFNMDEProcess);
                    TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
                end;
            "BET FN MDE Scanned Value"::Container:
                begin
                    if (TempPendingPickingScan."Item No." = '') or
                       (TempPendingPickingScan."Process Type" <> TempBETFNMDEProcess."Process Type") or
                       (TempPendingPickingScan."Source Table" <> TempBETFNMDEProcess."Source Table") or
                       (TempPendingPickingScan."Source Document Type" <> TempBETFNMDEProcess."Source Document Type") or
                       (TempPendingPickingScan."Source Document No." <> TempBETFNMDEProcess."Source Document No.") or
                       (TempPendingPickingScan."Next Source Document Line No." <> TempBETFNMDEProcess."Next Source Document Line No.") or
                       (TempPendingPickingScan."Picking Carriage No." <> TempBETFNMDEProcess."Picking Carriage No.") or
                       (TempPendingPickingScan."Location Code" <> TempBETFNMDEProcess."Location Code") or
                       (TempPendingPickingScan."Bin Code" <> TempBETFNMDEProcess."Bin Code") or
                       (TempPendingPickingScan."Next Bin Code For Pick" <> TempBETFNMDEProcess."Next Bin Code For Pick") or
                       (TempPendingPickingScan."Curr. Package to Pick in" <> TempBETFNMDEProcess."Curr. Package to Pick in") or
                       (TempPendingPickingScan."Next Container No. For Pick" <> TempBETFNMDEProcess."Next Container No. For Pick") or
                       (TempPendingPickingScan."Whse. Shipment No." <> TempBETFNMDEProcess."Whse. Shipment No.") or
                       (TempPendingPickingScan."Item No." <> TempBETFNMDEProcess."Item No.") or
                       (TempPendingPickingScan."Variant Code" <> TempBETFNMDEProcess."Variant Code") or
                       (TempPendingPickingScan."Serial No." <> TempBETFNMDEProcess."Serial No.") or
                       (TempPendingPickingScan."Lot No." <> TempBETFNMDEProcess."Lot No.") or
                       (TempPendingPickingScan.Quantity <> TempBETFNMDEProcess.Quantity) then begin
                        ErrorText := StrSubstNo(PendingScanErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Next Source Document Line No.", TempBETFNMDEProcess."Next Container No. For Pick");
                        ClearPendingPickingIdentity(TempBETFNMDEProcess);
                        exit(false);
                    end;
                    if not FindCurrentActivityLine(TempBETFNMDEProcess, CurrentActivityLine) then begin
                        ErrorText := StrSubstNo(PendingScanErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Next Source Document Line No.", TempBETFNMDEProcess."Next Container No. For Pick");
                        ClearPendingPickingIdentity(TempBETFNMDEProcess);
                        exit(false);
                    end;
                    if (CurrentActivityLine.SystemId <> TempPendingActivityLine.SystemId) or
                       (CurrentActivityLine."Source Type" <> TempPendingActivityLine."Source Type") or
                       (CurrentActivityLine."Source Subtype" <> TempPendingActivityLine."Source Subtype") or
                       (CurrentActivityLine."Source No." <> TempPendingActivityLine."Source No.") or
                       (CurrentActivityLine."Source Line No." <> TempPendingActivityLine."Source Line No.") or
                       (CurrentActivityLine."Source Subline No." <> TempPendingActivityLine."Source Subline No.") or
                       (CurrentActivityLine."Whse. Document Type" <> TempPendingActivityLine."Whse. Document Type") or
                       (CurrentActivityLine."Whse. Document No." <> TempPendingActivityLine."Whse. Document No.") or
                       (CurrentActivityLine."Whse. Document Line No." <> TempPendingActivityLine."Whse. Document Line No.") or
                       (CurrentActivityLine."Serial No." <> TempPendingActivityLine."Serial No.") or
                       (CurrentActivityLine."Lot No." <> TempPendingActivityLine."Lot No.") then begin
                        ErrorText := StrSubstNo(PendingScanErr, TempBETFNMDEProcess."Source Document No.", TempBETFNMDEProcess."Next Source Document Line No.", TempBETFNMDEProcess."Next Container No. For Pick");
                        ClearPendingPickingIdentity(TempBETFNMDEProcess);
                        exit(false);
                    end;
                    TempScanResult := TempPendingPickingScan;
                    TempBETFNMDEProcess."Scan Input" := CopyStr(Value, 1, MaxStrLen(TempBETFNMDEProcess."Scan Input"));
                end;
            else begin
                ClearPendingPickingIdentity(TempBETFNMDEProcess);
                if not BETFNMDEGeneralMgtGlobal.ResolvePickingItemScan(Value, TempBETFNMDEProcess, TempScanResult, KnownIdentity, ErrorText) then
                    exit(false);
                TempScanResult."Next Bin Code For Pick" := TempBETFNMDEProcess."Next Bin Code For Pick";
                TempScanResult."Next Container No. For Pick" := TempBETFNMDEProcess."Next Container No. For Pick";
                TempScanResult."Whse. Shipment No." := TempBETFNMDEProcess."Whse. Shipment No.";
                FindCurrentActivityLine(TempBETFNMDEProcess, CurrentActivityLine);
                if TempScanResult."Serial No." <> '' then begin
                    TempScanResult.Quantity := 1;
                    TempBETFNMDEProcess.Quantity := 1;
                end;
                TempBETFNMDEProcess."Scan Input" := '';
            end;
        end;
        TempBETFNMDEProcess."Ready to Post" := false;
        BETFNMDEPostDocuments.SetPickingScanResult(TempScanResult);
        ClearLastError();
        if not BETFNMDEPostDocuments.Run(TempBETFNMDEProcess) then begin
            ErrorText := GetLastErrorText();
            TempBETFNMDEProcess := TempBeforeScan;
            ClearPendingPickingIdentity(TempBETFNMDEProcess);
            exit(false);
        end;
        if BETFNMDEScannedValue in [BETFNMDEScannedValue::Bin, BETFNMDEScannedValue::Container] then begin
            Clear(TempPendingPickingScan);
            Clear(TempPendingActivityLine);
        end else begin
            TempPendingPickingScan := TempScanResult;
            TempPendingActivityLine := CurrentActivityLine;
        end;
        exit(true);
    end;

    local procedure ClearPendingPickingIdentity(var MDEProcess: Record "BET FN MDE Process")
    begin
        Clear(TempPendingPickingScan);
        Clear(TempPendingActivityLine);
        MDEProcess."Ready to Post" := false;
        MDEProcess."Scan Input" := '';
        MDEProcess."Container No." := '';
        MDEProcess."Item No." := '';
        MDEProcess."Variant Code" := '';
        MDEProcess.Colour := '';
        MDEProcess."Size Run" := '';
        MDEProcess.Size := '';
        MDEProcess."Item Descr." := '';
        MDEProcess."Colour Description" := '';
        MDEProcess."Serial No." := '';
        MDEProcess."Lot No." := '';
        MDEProcess.GTIN := '';
        MDEProcess.Barcode := '';
    end;

    /// <summary>
    /// Handle Scan of Picking Carriage MDE Pick Multi Order
    /// </summary>
    /// <param name="BETFNPickingCarriageHeader"></param>
    /// <param name="WarehouseActivityHeader"></param>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <param name="Value_P"></param>
    /// <returns></returns>
    local procedure ScanPickingCarriage(var BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header"
                                        ; var WarehouseActivityHeader: Record "Warehouse Activity Header"
                                        ; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary
                                        ; Value_P: Text): Boolean
    begin
        if not LookupPickingCarriage(BETFNPickingCarriageHeader, Value_P, 0) then
            exit(false);
        InitMDEProcessFromMultiOrder(TempBETFNMDEProcess, BETFNPickingCarriageHeader, WarehouseActivityHeader);

        exit(true);
    end;

    procedure AssignPickingContainerToNextWhseShpm(BETFNPackageHeader: Record "BET FN Package Header")
    var
        BETFNPackageHeader2: Record "BET FN Package Header";
        BETFNPackageLine: Record "BET FN Package Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
    begin

        WarehouseShipmentHeader.Get(BETFNPackageHeader."Shipment No.");
        if WarehouseShipmentHeader."BET FN Picking Type" <> WarehouseShipmentHeader."BET FN Picking Type"::"One Item Order" then
            exit;

        BETFNPackageHeader2.Reset();
        BETFNPackageHeader2.SetRange("Shipment No.", WarehouseShipmentHeader."No.");
#pragma warning disable AA0210
        BETFNPackageHeader2.SetRange("Is Picking Container", true);
#pragma warning restore AA0210
        if BETFNPackageHeader2.IsEmpty() then
            exit;

        // Finde Containerpaket, da es ja an diesem WA hängt
        BETFNPackageHeader2.Reset();
        BETFNPackageHeader2.SetRange("Shipment No.", WarehouseShipmentHeader."No.");
#pragma warning disable AA0210
        BETFNPackageHeader2.SetRange("Is Picking Container", true);
#pragma warning restore AA0210
        BETFNPackageHeader2.ReadIsolation(IsolationLevel::UpdLock);
        BETFNPackageHeader2.FindFirst();

        // Prüfe ob noch weitere Zeilen im Paket existieren
        BETFNPackageLine.Reset();
        BETFNPackageLine.SetRange("Document No.", BETFNPackageHeader2."No.");
        BETFNPackageLine.SetFilter("Shipment No.", '<>%1', WarehouseShipmentHeader."No.");
        if BETFNPackageLine.IsEmpty() then
            exit; //bin ich der letzte!

        BETFNPackageLine.FindFirst();
        BETFNPackageHeader2."Shipment No." := BETFNPackageLine."Shipment No.";
        BETFNPackageHeader2.Modify();
    end;

    #endregion Handle Scan

    #region Label & Messages

    /// <summary>
    /// Get Put Box Label MDE Pick Multi Order depending on scan state
    /// </summary>
    /// <param name="TempBETFNMDEProcess"></param>
    /// <returns></returns>
    procedure GetPutBoxLabelPickMulitOrder(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        ScanContainerLbl: Label 'Scan Container';
        ScanRecordPickingCarriageLbl: Label 'Scan/Record Picking Carriage';
    begin

        case true of
            TempBETFNMDEProcess."Picking Carriage No." = '':
                exit(ScanRecordPickingCarriageLbl);
            TempBETFNMDEProcess."Bin Code" = '':
                exit(BETFNMDEGeneralMgt.GetScanBinLabel());
            TempBETFNMDEProcess."Item No." = '':
                exit(BETFNMDEGeneralMgt.GetScanEANLabel());
            else
                exit(ScanContainerLbl);
        end;
    end;

    /// <summary>
    /// Get Error Message "No Picking Carriage found for scanned input"
    /// </summary>
    /// <param name="Value"></param>
    /// <returns></returns>
    procedure GetErrorMessageNoPickCarriageFound(Value: Text[50]): Text
    var
        NoPickCarriageFoundErr: Label 'No Picking Carriage found for scanned input %1', Comment = '%1 is scanned value text';
    begin
        exit(NoPickCarriageFoundErr);
    end;

    #endregion Label & Messages

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPickingCarriageFromContainerNo(var PickingCarriageHeader: Record "BET FN Picking Carriage Header"; var ContainerNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnRepackContainerOnBeforeWhseShipPackageInsert(var BETFNPackageHeader: Record "BET FN Package Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcIsMultiOrder(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsMultiOrder: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCollectWhseShipmentsForMultiPicking(PickingCarriageHeader: Record "BET FN Picking Carriage Header"; LocationCode: Code[10]; var ReturnValue: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header"; LocationCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnlyChecks(var WarehouseActivityHeader: Record "Warehouse Activity Header"; BETFNPickingCarriageHeader: Record "BET FN Picking Carriage Header"; OnlyCheck: Boolean; ShowError: Boolean; var IsHandled: Boolean; var IsHandledOutPut: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhsePickFromWhseWorksheetLineBeforeRunReport(var WhseShipmentsCreatePick: Report "BET FN Whse Shipments Crt Pick"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; LocationCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitMDEProcessFromMultiOrder(var MDEProcess: Record "BET FN MDE Process"; var PickingCarriageHeader: Record "BET FN Picking Carriage Header"; var WarehouseActivityHeader: Record "Warehouse Activity Header")
    begin
    end;
}

