/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407676 "BET FN MDE Phys Inventory Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN MDE Process" = rimd,
        tabledata "Bin" = r,
        tabledata "Bin Content" = r,
        tabledata "Item" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Tracking Code" = r,
        tabledata "Item Unit of Measure" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Phys. Invt. Order Header" = r,
        tabledata "Phys. Invt. Record Header" = ri,
        tabledata "Phys. Invt. Record Line" = rmi,
        tabledata "Source Code Setup" = r,
        tabledata "Warehouse Employee" = r,
        tabledata "Warehouse Journal Batch" = r,
        tabledata "Warehouse Journal Line" = id,
        tabledata "Warehouse Activity Line" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";



    /// <summary>
    /// ScannedItemCodeIsValid.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="MDEProcess2_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="Value_P">Text.</param>
    /// <param name="ErrorMessage_P">VAR Text.</param>
    /// <param name="Cancel_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure ScannedItemCodeIsValid(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process"; Value_P: Text; var ErrorMessage_P: Text; Cancel_P: Boolean): Boolean
    var
        TempScanResult: Record "BET FN MDE Process" temporary;
        MDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        OtherContext: Boolean;
        MissingLocationErr: Label 'Inventory order %1, recording %2 requires a location. Select the inventory location before scanning.', Comment = '%1 = order, %2 = recording';
        BufferContextErr: Label 'Inventory for location %1, bin %2 still contains counts for another location or bin. Register the original bin before changing the inventory context.', Comment = '%1 = location, %2 = bin';
    begin
        if MDEProcess_PT."Location Code" = '' then begin
            ErrorMessage_P := StrSubstNo(MissingLocationErr, MDEProcess_PT."Phys. Inventory Order No.", MDEProcess_PT."Phys. Inventory Recording No.");
            exit(false);
        end;
        if MDEProcess_PT."Phys. Inventory Recording No." = 0 then begin
            MDEProcess2_PT.Reset();
            MDEProcess2_PT.SetFilter("Location Code", '<>%1', MDEProcess_PT."Location Code");
            OtherContext := not MDEProcess2_PT.IsEmpty();
            if not OtherContext then begin
                MDEProcess2_PT.Reset();
                MDEProcess2_PT.SetFilter("Bin Code", '<>%1', MDEProcess_PT."Bin Code");
                OtherContext := not MDEProcess2_PT.IsEmpty();
            end;
            MDEProcess2_PT.Reset();
            if OtherContext then begin
                ErrorMessage_P := StrSubstNo(BufferContextErr, MDEProcess_PT."Location Code", MDEProcess_PT."Bin Code");
                exit(false);
            end;
        end;
        if not MDEGeneralMgt.ResolveInventoryItemScan(Value_P, MDEProcess_PT, TempScanResult, ErrorMessage_P) then begin
            ClearInventoryItem(MDEProcess_PT);
            MDEProcess_PT.Modify();
            exit(false);
        end;
        if MDEProcess_PT."Phys. Inventory Recording No." = 0 then
            CreateMDEScanBuffer(MDEProcess_PT, MDEProcess2_PT, TempScanResult.GTIN, TempScanResult."Item No.", TempScanResult."Variant Code", 1, TempScanResult."Serial No.", TempScanResult."Lot No.", Cancel_P)
        else
            CreateOrModifyPhysInvtRecLine(MDEProcess_PT, TempScanResult.GTIN, TempScanResult."Item No.", TempScanResult."Variant Code", 1, TempScanResult."Serial No.", TempScanResult."Lot No.", Cancel_P);
        MDEProcess_PT.Modify();
        exit(true);
    end;


    /// <summary>
    /// BinCodeIsValid.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="Value_P">Text.</param>
    /// <param name="ErrorMessage_P">VAR Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure BinCodeIsValid(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text; var ErrorMessage_P: Text): Boolean
    var
        Bin_LT: Record Bin;
        WarehouseEntry_LT: Record "Warehouse Entry";
        BinNotExistingTxt: Label 'Bin %1 does not exist in location %2.', Comment = '%1 %2';
        BinExistingWhseActTxt: Label 'Bin %1 has existing warehouse activity in location %2.', Comment = '%1 %2';
        IsHandled: Boolean;
    begin
        MDEProcess_PT.TestField("Location Code");
        if Bin_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Bin_LT."Location Code")), CopyStr(Value_P, 1, MaxStrLen(Bin_LT.Code))) then begin
            OnBeforeExistWarehouseActivity(MDEProcess_PT, IsHandled);
            if not IsHandled then
                if ExistWarehouseActivity(MDEProcess_PT."Location Code", Bin_LT.Code) then begin
                    ErrorMessage_P := StrSubstNo(BinExistingWhseActTxt, Bin_LT.Code, MDEProcess_PT."Location Code");
                    exit(false);
                end;

            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetCurrentKey("Bin Code", "Location Code", "Item No.");
            WarehouseEntry_LT.SetRange("Bin Code", Bin_LT.Code);
            WarehouseEntry_LT.SetRange("Location Code", Bin_LT."Location Code");
            WarehouseEntry_LT.CalcSums("Qty. (Base)");

            ClearInventoryItem(MDEProcess_PT);
            MDEProcess_PT."Zone Code" := Bin_LT."Zone Code";
            MDEProcess_PT."Bin Code" := Bin_LT.Code;
            MDEProcess_PT."Total Quantity Expected" := WarehouseEntry_LT."Qty. (Base)";
            MDEProcess_PT.Modify();
            exit(true);
        end else
            ErrorMessage_P := StrSubstNo(BinNotExistingTxt, Value_P, MDEProcess_PT."Location Code");
        exit(false);
    end;


    /// <summary>
    /// LocationCodeIsValid.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="Value_P">Text.</param>
    /// <param name="ErrorMessage_P">VAR Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure LocationCodeIsValid(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text; var ErrorMessage_P: Text): Boolean
    var
        Location_LT: Record Location;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        LocNotConfiguredTxt: Label 'Location %1 for %2 %3 not setup.', Comment = '%1 %2 %3';
        LocNotExistingTxt: Label 'Location %1 doesn''t exists.', Comment = '%1';
    begin
        if not Location_LT.Get(CopyStr(Value_P, 1, 10)) then begin
            ErrorMessage_P := StrSubstNo(LocNotExistingTxt, Value_P);
            exit(false);
        end;

        if not WarehouseEmployee_LT.Get(UserId(), CopyStr(Value_P, 1, 10)) then begin
            ErrorMessage_P := StrSubstNo(LocNotConfiguredTxt, Value_P, WarehouseEmployee_LT.TableCaption(), UserId());
            exit(false);
        end;

        if MDEProcess_PT."Location Code" <> Location_LT.Code then begin
            ResetMDEProcess(MDEProcess_PT);
            MDEProcess_PT."Phys. Inventory Order No." := '';
            MDEProcess_PT."Phys. Inventory Recording No." := 0;
        end;
        MDEProcess_PT."Location Code" := Location_LT.Code;
        MDEProcess_PT.Modify();
        exit(true);
    end;


    /// <summary>
    /// PhysInvOrderCodeIsValid.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="Value_P">Text.</param>
    /// <param name="ErrorMessage_P">VAR Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure PhysInvOrderCodeIsValid(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text; var ErrorMessage_P: Text): Boolean
    var
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
        PhysInvNotFoundTxt: Label '%1 (%2) was not found.', Comment = '%1 %2';
    begin
        if not PhysInvtOrderHeader_LT.Get(CopyStr(Value_P, 1, 10)) then begin
            ErrorMessage_P := StrSubstNo(PhysInvNotFoundTxt, PhysInvtOrderHeader_LT.TableCaption(), Value_P);
            exit(false);
        end;

        if MDEProcess_PT."Phys. Inventory Order No." <> PhysInvtOrderHeader_LT."No." then
            MDEProcess_PT."Phys. Inventory Recording No." := 0;
        ResetMDEProcess(MDEProcess_PT);
        MDEProcess_PT."Phys. Inventory Order No." := PhysInvtOrderHeader_LT."No.";
        MDEProcess_PT.Modify();
        exit(true);
    end;

    /// <summary>
    /// PhysInvRecordingCodeIsValidWrapper.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="Value_P">Integer.</param>
    /// <param name="ErrorMessage_P">VAR Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure PhysInvRecordingCodeIsValidWrapper(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Integer; var ErrorMessage_P: Text): Boolean
    var
    begin
        exit(PhysInvRecordingCodeIsValid(MDEProcess_PT, Format(Value_P), ErrorMessage_P));
    end;

    /// <summary>
    /// PhysInvRecordingCodeIsValid.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="Value_P">Text.</param>
    /// <param name="ErrorMessage_P">VAR Text.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure PhysInvRecordingCodeIsValid(var MDEProcess_PT: Record "BET FN MDE Process"; Value_P: Text; var ErrorMessage_P: Text): Boolean
    var
        PhysInvtRecordHeader_LT: Record "Phys. Invt. Record Header";
        RecordingNo_L: Integer;
        PhysInvNotFoundTxt: Label '%1 (%2) was not found.', Comment = '%1 %2';
    begin
        if not Evaluate(RecordingNo_L, Value_P) then begin
            ErrorMessage_P := StrSubstNo(PhysInvNotFoundTxt, PhysInvtRecordHeader_LT.TableCaption(), Value_P);
            exit(false);
        end;

        if not PhysInvtRecordHeader_LT.Get(MDEProcess_PT."Phys. Inventory Order No.", RecordingNo_L) then begin
            ErrorMessage_P := StrSubstNo(PhysInvNotFoundTxt, PhysInvtRecordHeader_LT.TableCaption(), Value_P);
            exit(false);
        end;

        ResetMDEProcess(MDEProcess_PT);
        MDEProcess_PT."Phys. Inventory Recording No." := PhysInvtRecordHeader_LT."Recording No.";
        MDEProcess_PT.Modify();
        exit(true);
    end;


    /// <summary>
    /// InitMDEPhysInvt.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="BinMandantory_P">Boolean.</param>
    procedure InitMDEPhysInvt(var MDEProcess_PT: Record "BET FN MDE Process"; BinMandantory_P: Boolean)
    var
        Location_LT: Record Location;
        WarehouseEmployee_LT: Record "Warehouse Employee";
    begin
        MDEProcess_PT."Entry No." := 10000;
        MDEProcess_PT."Process Type" := MDEProcess_PT."Process Type"::"Phys. Inventory";

        WarehouseEmployee_LT.Reset();
        WarehouseEmployee_LT.SetRange("User ID", UserId());
        WarehouseEmployee_LT.SetRange(Default, true);
        if WarehouseEmployee_LT.FindFirst() then
            if WarehouseEmployee_LT.Count() = 1 then
                if Location_LT.Get(WarehouseEmployee_LT."Location Code") then
                    if (Location_LT."Bin Mandatory" and BinMandantory_P) or ((not Location_LT."Bin Mandatory") and (not BinMandantory_P)) then
                        MDEProcess_PT."Location Code" := WarehouseEmployee_LT."Location Code";
    end;


    /// <summary>
    /// RegisterWhsePhysInvt.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="MDEProcess2_PT">VAR Record "BET FN MDE Process".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure RegisterWhsePhysInvt(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process"): Boolean
    var
        Bin_LT: Record Bin;
        TempInventoryBuffer_LTT: Record "Inventory Buffer" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        WhseGoodDataMgt: Codeunit "BET FN Whse Good Data Mgt";
        BETFNGetBinContentsForPhysInventory_LQ: Query "BET FN GetBinCtntForPhysInvt";
        ItemMissed_L: Boolean;
        Quantity_L: Decimal;
        UnscannedItemsQst: Label 'There are expected items on bin %1 that are not scanned. These items will be registered as negative adjustment. Do you want to continue?', Comment = '%1';
        BufferContextErr: Label 'Inventory for location %1, bin %2 contains counts for location %3, bin %4. Return to that bin and register its counts before continuing.', Comment = '%1 = selected location, %2 = selected bin, %3 = counted location, %4 = counted bin';
    begin
        // The whole bin is always inventoried. Any unrecorded item variants are posted with zero quantity.
        // (Es wird immer der gesamte Lagerplatz inventiert. Nicht erfasste Artikelvarianten werden zu Null ausgebucht.)
        MDEProcess_PT.TestField("Location Code");
        MDEProcess_PT.TestField("Bin Code");

        TempInventoryBuffer_LTT.Reset();
        TempInventoryBuffer_LTT.DeleteAll();
        MDEProcess2_PT.Reset();
        if MDEProcess2_PT.FindSet() then
            repeat
                if (MDEProcess2_PT."Location Code" <> MDEProcess_PT."Location Code") or (MDEProcess2_PT."Bin Code" <> MDEProcess_PT."Bin Code") then
                    Error(BufferContextErr, MDEProcess_PT."Location Code", MDEProcess_PT."Bin Code", MDEProcess2_PT."Location Code", MDEProcess2_PT."Bin Code");
                if not TempInventoryBuffer_LTT.Get(MDEProcess2_PT."Item No.", MDEProcess2_PT."Variant Code", 0, CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(TempInventoryBuffer_LTT."Location Code")), MDEProcess_PT."Bin Code", MDEProcess2_PT."Lot No.", MDEProcess2_PT."Serial No.")
                then begin
                    TempInventoryBuffer_LTT.Init();
                    TempInventoryBuffer_LTT."Item No." := MDEProcess2_PT."Item No.";
                    TempInventoryBuffer_LTT."Variant Code" := MDEProcess2_PT."Variant Code";
                    TempInventoryBuffer_LTT."Location Code" := CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(TempInventoryBuffer_LTT."Location Code"));
                    TempInventoryBuffer_LTT."Bin Code" := MDEProcess_PT."Bin Code";
                    TempInventoryBuffer_LTT."Lot No." := MDEProcess2_PT."Lot No.";
                    TempInventoryBuffer_LTT."Serial No." := MDEProcess2_PT."Serial No.";
                    TempInventoryBuffer_LTT.Insert();
                end;

                TempInventoryBuffer_LTT.Quantity += MDEProcess2_PT.Quantity;
                TempInventoryBuffer_LTT.Modify();
            until MDEProcess2_PT.Next() = 0;

        // save missing expected items with quantity 0 (Fehlende, erwartete Artikel mit Menge 0 merken)
        Clear(BETFNGetBinContentsForPhysInventory_LQ);
        BETFNGetBinContentsForPhysInventory_LQ.SetRange(Location_Code, MDEProcess_PT."Location Code");
        BETFNGetBinContentsForPhysInventory_LQ.SetRange(Bin_Code, MDEProcess_PT."Bin Code");
        BETFNGetBinContentsForPhysInventory_LQ.Open();
        while BETFNGetBinContentsForPhysInventory_LQ.Read() do
            if BETFNGetBinContentsForPhysInventory_LQ.Sum_Quantity <> 0 then
                if not TempInventoryBuffer_LTT.Get(BETFNGetBinContentsForPhysInventory_LQ.Item_No, BETFNGetBinContentsForPhysInventory_LQ.Variant_Code, 0, BETFNGetBinContentsForPhysInventory_LQ.Location_Code, BETFNGetBinContentsForPhysInventory_LQ.Bin_Code,
                                               BETFNGetBinContentsForPhysInventory_LQ.Lot_No, BETFNGetBinContentsForPhysInventory_LQ.Serial_No)
                then begin
                    TempInventoryBuffer_LTT.Init();
                    TempInventoryBuffer_LTT."Item No." := BETFNGetBinContentsForPhysInventory_LQ.Item_No;
                    TempInventoryBuffer_LTT."Variant Code" := BETFNGetBinContentsForPhysInventory_LQ.Variant_Code;
                    TempInventoryBuffer_LTT."Location Code" := BETFNGetBinContentsForPhysInventory_LQ.Location_Code;
                    TempInventoryBuffer_LTT."Bin Code" := BETFNGetBinContentsForPhysInventory_LQ.Bin_Code;
                    TempInventoryBuffer_LTT."Lot No." := BETFNGetBinContentsForPhysInventory_LQ.Lot_No;
                    TempInventoryBuffer_LTT."Serial No." := BETFNGetBinContentsForPhysInventory_LQ.Serial_No;
                    TempInventoryBuffer_LTT.Quantity := 0;
                    TempInventoryBuffer_LTT.Insert();
                    ItemMissed_L := true;
                end;

        BETFNGetBinContentsForPhysInventory_LQ.Close();

        // If not a single variant of an expected item was scanned, then inquire. (Wenn keine einzige Variante eines erwarteten Artikels gescannt wurde, dann nachfragen)
        if ItemMissed_L then
            if not ConfirmManagement.GetResponse(StrSubstNo(UnscannedItemsQst, MDEProcess_PT."Bin Code"), false) then
                exit(false);

        // post phys. inventory (Registrieren)
        TempInventoryBuffer_LTT.Reset();
        if TempInventoryBuffer_LTT.FindSet() then
            repeat
                CreateAndRegPhysInvtMDE(TempInventoryBuffer_LTT, WorkDate(), TempInventoryBuffer_LTT.Quantity, Quantity_L, '', true);
            until TempInventoryBuffer_LTT.Next() = 0
        else begin
            // if there is nothing to register (no inventory buffer entries), we still want to mark the bin as inventoried
            // set phys. inventory time stamps (Inventurkennzeichnung setzen)
            Clear(WhseGoodDataMgt);
            WhseGoodDataMgt.SetInventoryDataOnBin(CopyStr(MDEProcess_PT."Location Code", 1, 10), MDEProcess_PT."Bin Code", WorkDate(), Time(), BETFNHelpersGeneral.ReturnUserId());

            Bin_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Bin_LT."Location Code")), MDEProcess_PT."Bin Code");
            WhseGoodDataMgt.SetInventoryDataOnBinContent(CopyStr(MDEProcess_PT."Location Code", 1, 10), MDEProcess_PT."Bin Code", '', '', Bin_LT."BET FN Last Physical Invt Date", Bin_LT."BET FN Last Physical Invt Time", Bin_LT."BET FN Last Physical Invt User");
        end;

        // reset data entry page (Erfassungsmaske zurücksetzen)
        MDEProcess2_PT.Reset();
        MDEProcess2_PT.DeleteAll();
        ResetMDEProcess(MDEProcess_PT);
        MDEProcess_PT.Modify();
        exit(true);
    end;


    /// <summary>
    /// SetParametersBeforeRegister.
    /// </summary>
    /// <param name="WarehouseJournalLine_PT">VAR Record "Warehouse Journal Line".</param>
    /// <param name="HideDialog_P">VAR Boolean.</param>
    procedure SetParametersBeforeRegister(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; var HideDialog_P: Boolean)
    begin
        if (WarehouseJournalLine_PT."Whse. Document Type" = WarehouseJournalLine_PT."Whse. Document Type"::"Whse. Phys. Inventory") and WarehouseJournalLine_PT."Phys. Inventory" and
           (WarehouseJournalLine_PT."Source Type" = Database::"BET FN MDE Process")
        then
            HideDialog_P := true;
    end;


    /// <summary>
    /// SelectLocation.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="BinMandatory_P">Boolean.</param>
    procedure SelectLocation(var MDEProcess_PT: Record "BET FN MDE Process"; BinMandatory_P: Boolean)
    var
        Location_LT: Record Location;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        NoLocationFoundMsg: Label 'The user %1 assigned locations are not setup to use with an ADCS.', Comment = '%1';
        NoWhseEmplExistMsg: Label 'There is no warehouse employee setup for User %1.', Comment = '%1';
        LocationFilter_L: Text;
    begin
        MDEProcess_PT.TestField("Bin Code", '');
        MDEProcess_PT.TestField("Phys. Inventory Order No.", '');
        MDEProcess_PT.TestField("Phys. Inventory Recording No.", 0);
        WarehouseEmployee_LT.Reset();
        WarehouseEmployee_LT.SetRange("User ID", UserId());
        if WarehouseEmployee_LT.FindSet() then
            repeat
                if LocationFilter_L = '' then
                    LocationFilter_L := WarehouseEmployee_LT."Location Code"
                else
                    LocationFilter_L += '|' + WarehouseEmployee_LT."Location Code";
            until WarehouseEmployee_LT.Next() = 0
        else begin
            Message(NoWhseEmplExistMsg, UserId());
            exit;
        end;

        Location_LT.Reset();
        Location_LT.SetFilter(Code, LocationFilter_L);
        Location_LT.SetRange("Bin Mandatory", BinMandatory_P);
        if Location_LT.IsEmpty() then begin
            Message(NoLocationFoundMsg, UserId());
            exit;
        end;
        if Page.RunModal(Page::"Location List", Location_LT) = Action::LookupOK then begin
            MDEProcess_PT."Location Code" := Location_LT.Code;
            MDEProcess_PT.Modify();
        end;
    end;


    /// <summary>
    /// ShowScanBuffer.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    procedure ShowScanBuffer(var MDEProcess_PT: Record "BET FN MDE Process")
    begin
        MDEProcess_PT.Reset();
        MDEProcess_PT.SetCurrentKey("Item No.", Colour, "Size Run", Size, "Lot No.", "Serial No.");
        Page.Run(Page::"BET FN MDE Scans", MDEProcess_PT);
    end;


    /// <summary>
    /// ShowPhysInvtRecLines.
    /// </summary>
    /// <param name="MDEProcess_PT">Record "BET FN MDE Process".</param>
    procedure ShowPhysInvtRecLines(MDEProcess_PT: Record "BET FN MDE Process")
    var
        PhysInvtRecordLine_LT: Record "Phys. Invt. Record Line";
    begin
        PhysInvtRecordLine_LT.Reset();
        PhysInvtRecordLine_LT.SetRange("Order No.", MDEProcess_PT."Phys. Inventory Order No.");
        PhysInvtRecordLine_LT.SetRange("Recording No.", MDEProcess_PT."Phys. Inventory Recording No.");
        Page.Run(Page::"BET FN MDE Phys Invt Rcdgs", PhysInvtRecordLine_LT);
    end;


    /// <summary>
    /// SetQuantity.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="MDEProcess2_PT">VAR Record "BET FN MDE Process".</param>
    procedure SetQuantity(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process")
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        MDEProcess_PT.TestField("Item No.");
        ApplyQuantity(MDEProcess_PT, MDEProcess2_PT, MDEGeneralMgt_LC.LookupNumpad(MDEProcess_PT.Quantity));
    end;

    procedure SetInventoryQuantity(var Process: Record "BET FN MDE Process"; var ScanLines: Record "BET FN MDE Process"; NewQuantity: Decimal)
    var
        InvalidQuantityErr: Label 'Inventory quantity %1 for item %2, serial %3, order %4, recording %5 in location %6 is invalid. Use quantity 0 or 1 for a serial identity and nonnegative quantities otherwise.', Comment = '%1 = quantity, %2 = item, %3 = serial, %4 = order, %5 = recording, %6 = location';
        MissingContextErr: Label 'Inventory order %1, recording %2 in location %3 requires a counted item before its quantity can be changed. Scan the item first.', Comment = '%1 = order, %2 = recording, %3 = location';
    begin
        if (Process."Process Type" <> Process."Process Type"::"Phys. Inventory") or (Process."Item No." = '') then
            Error(MissingContextErr, Process."Phys. Inventory Order No.", Process."Phys. Inventory Recording No.", Process."Location Code");
        if NewQuantity < 0 then
            Error(InvalidQuantityErr, NewQuantity, Process."Item No.", Process."Serial No.", Process."Phys. Inventory Order No.", Process."Phys. Inventory Recording No.", Process."Location Code");
        if Process."Serial No." <> '' then
            if not (NewQuantity in [0, 1]) then
                Error(InvalidQuantityErr, NewQuantity, Process."Item No.", Process."Serial No.", Process."Phys. Inventory Order No.", Process."Phys. Inventory Recording No.", Process."Location Code");
        ApplyQuantity(Process, ScanLines, NewQuantity);
    end;

    local procedure ApplyQuantity(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process"; NewQuantity: Decimal)
    var
        PhysInvtRecordLine_LT: Record "Phys. Invt. Record Line";
    begin
        if MDEProcess_PT."Phys. Inventory Recording No." = 0 then begin
            MDEProcess2_PT.Reset();
            MDEProcess2_PT.SetRange("Location Code", MDEProcess_PT."Location Code");
            MDEProcess2_PT.SetRange("Bin Code", MDEProcess_PT."Bin Code");
            MDEProcess2_PT.SetRange("Item No.", MDEProcess_PT."Item No.");
            MDEProcess2_PT.SetRange("Variant Code", MDEProcess_PT."Variant Code");
            MDEProcess2_PT.SetRange("Serial No.", MDEProcess_PT."Serial No.");
            MDEProcess2_PT.SetRange("Lot No.", MDEProcess_PT."Lot No.");
            MDEProcess2_PT.FindFirst();
            MDEProcess2_PT.Quantity := NewQuantity;
            MDEProcess2_PT.Modify();
        end else begin
            PhysInvtRecordLine_LT.Reset();
            PhysInvtRecordLine_LT.ReadIsolation(IsolationLevel::UpdLock);
            PhysInvtRecordLine_LT.SetRange("Order No.", MDEProcess_PT."Phys. Inventory Order No.");
            PhysInvtRecordLine_LT.SetRange("Recording No.", MDEProcess_PT."Phys. Inventory Recording No.");
            PhysInvtRecordLine_LT.SetRange("Item No.", MDEProcess_PT."Item No.");
            PhysInvtRecordLine_LT.SetRange("Variant Code", MDEProcess_PT."Variant Code");
            PhysInvtRecordLine_LT.SetRange("Serial No.", MDEProcess_PT."Serial No.");
            PhysInvtRecordLine_LT.SetRange("Lot No.", MDEProcess_PT."Lot No.");
            PhysInvtRecordLine_LT.FindFirst();
            PhysInvtRecordLine_LT.Validate(Quantity, NewQuantity);
            PhysInvtRecordLine_LT.Modify();
        end;
        MDEProcess_PT.Quantity := NewQuantity;
        MDEProcess_PT.Modify();
    end;


    /// <summary>
    /// SelectPhysInvtOrder.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    procedure SelectPhysInvtOrder(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
    begin
        MDEProcess_PT.TestField("Location Code");
        PhysInvtOrderHeader_LT.Reset();
        PhysInvtOrderHeader_LT.SetRange("Location Code", MDEProcess_PT."Location Code");
        PhysInvtOrderHeader_LT.SetRange(Status, PhysInvtOrderHeader_LT.Status::Open);
        if Page.RunModal(Page::"Physical Inventory Orders", PhysInvtOrderHeader_LT) = Action::LookupOK then begin
            MDEProcess_PT."Phys. Inventory Order No." := PhysInvtOrderHeader_LT."No.";
            MDEProcess_PT."Phys. Inventory Recording No." := 0;
            ResetMDEProcess(MDEProcess_PT);
            MDEProcess_PT.Modify();
        end;
    end;


    /// <summary>
    /// SelectPhysInvtRecording.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    procedure SelectPhysInvtRecording(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        PhysInvtRecordHeader_LT: Record "Phys. Invt. Record Header";
    begin
        MDEProcess_PT.TestField("Location Code");
        MDEProcess_PT.TestField("Phys. Inventory Order No.");
        PhysInvtRecordHeader_LT.Reset();
        PhysInvtRecordHeader_LT.SetRange("Order No.", MDEProcess_PT."Phys. Inventory Order No.");
        PhysInvtRecordHeader_LT.SetRange(Status, PhysInvtRecordHeader_LT.Status::Open);
        if Page.RunModal(Page::"Phys. Inventory Recording List", PhysInvtRecordHeader_LT) = Action::LookupOK then begin
            MDEProcess_PT."Phys. Inventory Recording No." := PhysInvtRecordHeader_LT."Recording No.";
            ResetMDEProcess(MDEProcess_PT);
            MDEProcess_PT.Modify();
        end;
    end;


    /// <summary>
    /// CreateNewPhysInvtRecording.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    procedure CreateNewPhysInvtRecording(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        PhysInvtRecordHeader_LT: Record "Phys. Invt. Record Header";
    begin
        MDEProcess_PT.TestField("Location Code");
        MDEProcess_PT.TestField("Phys. Inventory Order No.");
        PhysInvtRecordHeader_LT.Init();
        PhysInvtRecordHeader_LT."Order No." := MDEProcess_PT."Phys. Inventory Order No.";
        PhysInvtRecordHeader_LT."Recording No." := 0;
#pragma warning disable AL0432
        PhysInvtRecordHeader_LT."BET FN User Recorded" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
        PhysInvtRecordHeader_LT."Date Recorded" := WorkDate();
        PhysInvtRecordHeader_LT."Time Recorded" := Time();
        PhysInvtRecordHeader_LT."Allow Recording Without Order" := true;
        PhysInvtRecordHeader_LT.Insert(true);
        MDEProcess_PT."Phys. Inventory Recording No." := PhysInvtRecordHeader_LT."Recording No.";
        ResetMDEProcess(MDEProcess_PT);
        MDEProcess_PT.Modify();
    end;

    local procedure CreateMDEScanBuffer(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process"; EAN_P: Code[50]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal; SerialNo_P: Code[50]; LotNo_P: Code[50]; Cancel_P: Boolean)
    var
        Bin_LT: Record Bin;
        BinContent_LT: Record "Bin Content";
        Item_LT: Record Item;
        ItemTrackingCode_LT: Record "Item Tracking Code";
        ItemVariant_LT: Record "Item Variant";
        NextLineNo_L: Integer;
        CantCancelErr: Label 'Inventory item %1 in location %2, bin %3 has no matching count to cancel. Check the scanned identity and selected bin.', Comment = '%1 = item, %2 = location, %3 = bin';
        MissingLotNoErr: Label 'Inventory item %1 in location %2, bin %3 requires a lot number. Scan its existing lot identity.', Comment = '%1 = item, %2 = location, %3 = bin';
        MissingQtyErr: Label 'Inventory serial for item %1 in location %2, bin %3 can only have quantity 0 or 1. Cancel the existing count before recounting it.', Comment = '%1 = item, %2 = location, %3 = bin';
        MissingSerialNoErr: Label 'Inventory item %1 in location %2, bin %3 requires a serial number. Scan its existing serial identity.', Comment = '%1 = item, %2 = location, %3 = bin';
    begin
        Item_LT.Get(ItemNo_P);
        if ItemTrackingCode_LT.Get(Item_LT."Item Tracking Code") then begin
            if ItemTrackingCode_LT."SN Warehouse Tracking" and (SerialNo_P = '') then
                Error(MissingSerialNoErr, ItemNo_P, MDEProcess_PT."Location Code", MDEProcess_PT."Bin Code");
            if ItemTrackingCode_LT."Lot Warehouse Tracking" and (LotNo_P = '') then
                Error(MissingLotNoErr, ItemNo_P, MDEProcess_PT."Location Code", MDEProcess_PT."Bin Code");
        end;

        if (SerialNo_P <> '') and not (Quantity_P in [0, 1]) then
            Error(MissingQtyErr, ItemNo_P, MDEProcess_PT."Location Code", MDEProcess_PT."Bin Code");

        MDEProcess2_PT.Reset();
        MDEProcess2_PT.SetRange("Location Code", MDEProcess_PT."Location Code");
        MDEProcess2_PT.SetRange("Bin Code", MDEProcess_PT."Bin Code");
        MDEProcess2_PT.SetRange("Item No.", ItemNo_P);
        MDEProcess2_PT.SetRange("Variant Code", VariantCode_P);
        MDEProcess2_PT.SetRange("Serial No.", SerialNo_P);
        MDEProcess2_PT.SetRange("Lot No.", LotNo_P);
        if MDEProcess2_PT.FindFirst() then begin
            if Cancel_P then begin
                MDEProcess2_PT.Quantity -= Quantity_P;
                if MDEProcess2_PT.Quantity < 0 then
                    MDEProcess2_PT.Quantity := 0;
            end else begin
                if SerialNo_P <> '' then
                    if MDEProcess2_PT.Quantity > 0 then
                        Error(MissingQtyErr, ItemNo_P, MDEProcess_PT."Location Code", MDEProcess_PT."Bin Code");
                MDEProcess2_PT.Quantity += Quantity_P;
            end;
            MDEProcess2_PT.Modify();
            SetItemInfoOnMDEProcess(MDEProcess_PT, MDEProcess2_PT);
            exit;
        end;

        if Cancel_P then
            Error(CantCancelErr, ItemNo_P, MDEProcess_PT."Location Code", MDEProcess_PT."Bin Code");

        Clear(NextLineNo_L);
        MDEProcess2_PT.Reset();
        if MDEProcess2_PT.FindLast() then
            NextLineNo_L := MDEProcess2_PT."Entry No.";

        MDEProcess2_PT.Init();
        MDEProcess2_PT.Colour := '';
        MDEProcess2_PT."Size Run" := '';
        MDEProcess2_PT.Size := '';
        MDEProcess2_PT."Total Quantity Expected" := 0;
        NextLineNo_L += 10000;
        MDEProcess2_PT."Entry No." := NextLineNo_L;
        MDEProcess2_PT.GTIN := EAN_P;
        MDEProcess2_PT."Item No." := ItemNo_P;
        MDEProcess2_PT."Variant Code" := VariantCode_P;
        if ItemVariant_LT.Get(ItemNo_P, VariantCode_P) then begin
            MDEProcess2_PT.Colour := ItemVariant_LT."BET FN Colour";
            MDEProcess2_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
            MDEProcess2_PT.Size := ItemVariant_LT."BET FN Size";
        end;
        MDEProcess2_PT."Serial No." := SerialNo_P;
        MDEProcess2_PT."Lot No." := LotNo_P;
        MDEProcess2_PT.Quantity := Quantity_P;

        MDEProcess2_PT."Process Type" := MDEProcess2_PT."Process Type"::"Phys. Inventory";
        MDEProcess2_PT."Unit of Measure Code" := Item_LT."Base Unit of Measure";
        MDEProcess2_PT."Location Code" := MDEProcess_PT."Location Code";
        MDEProcess2_PT."Bin Code" := MDEProcess_PT."Bin Code";
        if Bin_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Bin_LT."Location Code")), MDEProcess_PT."Bin Code") then begin
            MDEProcess2_PT."Zone Code" := Bin_LT."Zone Code";
            if BinContent_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(BinContent_LT."Location Code")), MDEProcess_PT."Bin Code", ItemNo_P, VariantCode_P, MDEProcess2_PT."Unit of Measure Code") then begin
                if SerialNo_P <> '' then
                    BinContent_LT.SetFilter("Serial No. Filter", SerialNo_P);
                if LotNo_P <> '' then
                    BinContent_LT.SetFilter("Lot No. Filter", LotNo_P);
                BinContent_LT.CalcFields("Quantity (Base)");
                MDEProcess2_PT."Total Quantity Expected" := BinContent_LT."Quantity (Base)";
            end;
        end;
        MDEProcess2_PT.Insert();
        SetItemInfoOnMDEProcess(MDEProcess_PT, MDEProcess2_PT);
    end;

    local procedure CreateAndRegPhysInvtMDE(InventoryBuffer_PT: Record "Inventory Buffer"; RegisteringDate_P: Date; PhysInventoryQty_P: Decimal; var InventoryQty_P: Decimal; DocumentNo_P: Code[20]; CalcWhseInventory_P: Boolean)
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        MDEProcess_LT: Record "BET FN MDE Process";
        Bin2_LT: Record Bin;
        Bin_LT: Record Bin;
        Item_LT: Record Item;
        ItemUnitofMeasure_LT: Record "Item Unit of Measure";
        ItemVariant: Record "Item Variant";
        Location_LT: Record Location;
        SourceCodeSetup_LT: Record "Source Code Setup";
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseJournalBatch_LT: Record "Warehouse Journal Batch";
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNWarehouseJnlLnFuncs: Codeunit "BET FN Warehouse Jnl Ln Funcs";
        WhseJnlRegisterBatch_LC: Codeunit "Whse. Jnl.-Register Batch";
        DocumentNo_L: Code[20];
    begin
        BEWarehouseSetup_LT.Get();
        if BEWarehouseSetup_LT."Phys. Invt. W. T. Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("Phys. Invt. W. T. Name"));
        if BEWarehouseSetup_LT."Phys. Invt. W. B. Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("Phys. Invt. W. B. Name"));
        SourceCodeSetup_LT.Get();
        WarehouseJournalBatch_LT.Get(BEWarehouseSetup_LT."Phys. Invt. W. T. Name", BEWarehouseSetup_LT."Phys. Invt. W. B. Name", InventoryBuffer_PT."Location Code");
        WarehouseJournalBatch_LT.TestField("No. Series", '');
        if DocumentNo_P = '' then
            DocumentNo_L := 'MDE-INVT-' + Format(RegisteringDate_P)
        else
            DocumentNo_L := DocumentNo_P;

        Item_LT.Get(InventoryBuffer_PT."Item No.");
        ItemUnitofMeasure_LT.Get(InventoryBuffer_PT."Item No.", Item_LT."Base Unit of Measure");
        Location_LT.Get(InventoryBuffer_PT."Location Code");
        Location_LT.TestField("Bin Mandatory");
        Location_LT.TestField("Directed Put-away and Pick");
        Location_LT.TestField("Adjustment Bin Code");
        Bin_LT.Get(Location_LT.Code, Location_LT."Adjustment Bin Code");
        Bin2_LT.Get(InventoryBuffer_PT."Location Code", InventoryBuffer_PT."Bin Code");

        WarehouseJournalLine_LT.Reset();
        WarehouseJournalLine_LT.SetRange("Journal Template Name", WarehouseJournalBatch_LT."Journal Template Name");
        WarehouseJournalLine_LT.SetRange("Journal Batch Name", WarehouseJournalBatch_LT.Name);
        WarehouseJournalLine_LT.SetRange("Location Code", WarehouseJournalBatch_LT."Location Code");
        WarehouseJournalLine_LT.DeleteAll(true);

        if CalcWhseInventory_P then begin
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetCurrentKey("Item No.", "Bin Code", "Location Code", "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.", "Entry Type", Dedicated);
            WarehouseEntry_LT.SetRange("Item No.", InventoryBuffer_PT."Item No.");
            WarehouseEntry_LT.SetRange("Bin Code", InventoryBuffer_PT."Bin Code");
            WarehouseEntry_LT.SetRange("Location Code", InventoryBuffer_PT."Location Code");
            WarehouseEntry_LT.SetRange("Variant Code", InventoryBuffer_PT."Variant Code");
            WarehouseEntry_LT.SetRange("Unit of Measure Code", Item_LT."Base Unit of Measure");
            WarehouseEntry_LT.SetRange("Serial No.", InventoryBuffer_PT."Serial No.");
            WarehouseEntry_LT.SetRange("Lot No.", InventoryBuffer_PT."Lot No.");
            WarehouseEntry_LT.CalcSums("Qty. (Base)");
            InventoryQty_P := WarehouseEntry_LT."Qty. (Base)";
        end;

        WarehouseJournalLine_LT.Init();
        WarehouseJournalLine_LT."Journal Template Name" := WarehouseJournalBatch_LT."Journal Template Name";
        WarehouseJournalLine_LT."Journal Batch Name" := WarehouseJournalBatch_LT.Name;
        WarehouseJournalLine_LT."Location Code" := WarehouseJournalBatch_LT."Location Code";
        WarehouseJournalLine_LT."Line No." := 10000;
        WarehouseJournalLine_LT.Validate("Registering Date", RegisteringDate_P);
        WarehouseJournalLine_LT.Validate("Entry Type", WarehouseJournalLine_LT."Entry Type"::"Positive Adjmt.");
        WarehouseJournalLine_LT.Validate("Whse. Document No.", DocumentNo_L);
        WarehouseJournalLine_LT.Validate("Item No.", InventoryBuffer_PT."Item No.");
        WarehouseJournalLine_LT.Validate("Variant Code", InventoryBuffer_PT."Variant Code");
        if ItemVariant.Get(WarehouseJournalLine_LT."Item No.", WarehouseJournalLine_LT."Variant Code") then
            BETFNWarehouseJnlLnFuncs.FillVariantFieldsOnWhseJnlLine(WarehouseJournalLine_LT, ItemVariant);
        if InventoryBuffer_PT."Serial No." <> '' then
            WarehouseJournalLine_LT.Validate("Serial No.", InventoryBuffer_PT."Serial No.");
        if InventoryBuffer_PT."Lot No." <> '' then
            WarehouseJournalLine_LT.Validate("Lot No.", InventoryBuffer_PT."Lot No.");

        WarehouseJournalLine_LT.Validate("Location Code", InventoryBuffer_PT."Location Code");
        WarehouseJournalLine_LT."From Bin Code" := Location_LT."Adjustment Bin Code";
        WarehouseJournalLine_LT."From Zone Code" := Bin_LT."Zone Code";
        WarehouseJournalLine_LT."From Bin Type Code" := Bin_LT."Bin Type Code";
        WarehouseJournalLine_LT.Validate("To Zone Code", Bin2_LT."Zone Code");
        WarehouseJournalLine_LT.Validate("To Bin Code", InventoryBuffer_PT."Bin Code");
        WarehouseJournalLine_LT.Validate("Zone Code", Bin2_LT."Zone Code");
        WarehouseJournalLine_LT.Validate("Bin Code", InventoryBuffer_PT."Bin Code");

        WarehouseJournalLine_LT.Validate("Source Code", SourceCodeSetup_LT."Whse. Phys. Invt. Journal");
        WarehouseJournalLine_LT.Validate("Unit of Measure Code", Item_LT."Base Unit of Measure");
        WarehouseJournalLine_LT."Phys. Inventory" := true;
        WarehouseJournalLine_LT."Source Type" := Database::"BET FN MDE Process";
        WarehouseJournalLine_LT."Source Subtype" := MDEProcess_LT."Process Type"::"Phys. Inventory".AsInteger();
        WarehouseJournalLine_LT."Source No." := '';
        WarehouseJournalLine_LT."Source Line No." := 0;
        WarehouseJournalLine_LT."Reference No." := DocumentNo_L;

        WarehouseJournalLine_LT.Validate("Qty. (Calculated)", InventoryQty_P);
        WarehouseJournalLine_LT."Qty. (Calculated) (Base)" := InventoryQty_P;
        WarehouseJournalLine_LT.Validate("Qty. (Phys. Inventory)", PhysInventoryQty_P);
        WarehouseJournalLine_LT."Registering No. Series" := WarehouseJournalBatch_LT."Registering No. Series";
        WarehouseJournalLine_LT."Whse. Document Type" := WarehouseJournalLine_LT."Whse. Document Type"::"Whse. Phys. Inventory";
        OnBeforeInsertWhseJnlLineBeforeRegister(WarehouseJournalLine_LT);
        WarehouseJournalLine_LT.Insert(true);

        Clear(WhseJnlRegisterBatch_LC);
        WhseJnlRegisterBatch_LC.Run(WarehouseJournalLine_LT);
    end;

    local procedure ResetMDEProcess(var MDEProcess_PT: Record "BET FN MDE Process")
    begin
        MDEProcess_PT."Zone Code" := '';
        MDEProcess_PT."Bin Code" := '';
        ClearInventoryItem(MDEProcess_PT);
        MDEProcess_PT."Total Quantity" := 0;
    end;

    local procedure ClearInventoryItem(var MDEProcess_PT: Record "BET FN MDE Process")
    begin
        MDEProcess_PT."Item No." := '';
        MDEProcess_PT."Variant Code" := '';
        MDEProcess_PT.Colour := '';
        MDEProcess_PT."Size Run" := '';
        MDEProcess_PT.Size := '';
        MDEProcess_PT.GTIN := '';
        MDEProcess_PT."Serial No." := '';
        MDEProcess_PT."Lot No." := '';
        MDEProcess_PT.Quantity := 0;
        MDEProcess_PT."Total Quantity Expected" := 0;
    end;

    local procedure CreateOrModifyPhysInvtRecLine(var MDEProcess_PT: Record "BET FN MDE Process"; EAN_P: Code[50]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal; SerialNo_P: Code[50]; LotNo_P: Code[50]; Cancel_P: Boolean)
    var
        PhysInvtRecordLine_LT: Record "Phys. Invt. Record Line";
        Quantity_L: Decimal;
        NextLineNo_L: Integer;
        CantCancelErr: Label 'Inventory item %1 in order %2, recording %3 has no matching count to cancel. Check the scanned identity and selected recording.', Comment = '%1 = item, %2 = order, %3 = recording';
        MissingQtyErr: Label 'Inventory serial for item %1 in order %2, recording %3 can only have quantity 0 or 1. Cancel the existing count before recounting it.', Comment = '%1 = item, %2 = order, %3 = recording';
    begin
        PhysInvtRecordLine_LT.Reset();
        PhysInvtRecordLine_LT.ReadIsolation(IsolationLevel::UpdLock);
        PhysInvtRecordLine_LT.SetRange("Order No.", MDEProcess_PT."Phys. Inventory Order No.");
        PhysInvtRecordLine_LT.SetRange("Recording No.", MDEProcess_PT."Phys. Inventory Recording No.");
        if PhysInvtRecordLine_LT.FindLast() then
            NextLineNo_L := PhysInvtRecordLine_LT."Line No.";

        PhysInvtRecordLine_LT.SetRange("Item No.", ItemNo_P);
        PhysInvtRecordLine_LT.SetRange("Variant Code", VariantCode_P);
        PhysInvtRecordLine_LT.SetRange("Serial No.", SerialNo_P);
        PhysInvtRecordLine_LT.SetRange("Lot No.", LotNo_P);
        if PhysInvtRecordLine_LT.FindFirst() then begin
            if Cancel_P then begin
                Quantity_L := PhysInvtRecordLine_LT.Quantity - Quantity_P;
                if Quantity_L < 0 then
                    Quantity_L := 0;
            end else begin
                if SerialNo_P <> '' then
                    if PhysInvtRecordLine_LT.Quantity > 0 then
                        Error(MissingQtyErr, ItemNo_P, MDEProcess_PT."Phys. Inventory Order No.", MDEProcess_PT."Phys. Inventory Recording No.");
                Quantity_L := PhysInvtRecordLine_LT.Quantity + Quantity_P;
            end;

            PhysInvtRecordLine_LT.Validate(Quantity, Quantity_L);
            PhysInvtRecordLine_LT.Modify();
            SetItemInfoOnMDEProcess2(MDEProcess_PT, PhysInvtRecordLine_LT);
            exit;
        end;

        if Cancel_P then
            Error(CantCancelErr, ItemNo_P, MDEProcess_PT."Phys. Inventory Order No.", MDEProcess_PT."Phys. Inventory Recording No.");

        PhysInvtRecordLine_LT.Init();
        PhysInvtRecordLine_LT."Order No." := MDEProcess_PT."Phys. Inventory Order No.";
        PhysInvtRecordLine_LT."Recording No." := MDEProcess_PT."Phys. Inventory Recording No.";
        NextLineNo_L += 10000;
        PhysInvtRecordLine_LT."Line No." := NextLineNo_L;

        PhysInvtRecordLine_LT.Validate("Item No.", ItemNo_P);
        PhysInvtRecordLine_LT.Validate("Variant Code", VariantCode_P);
        if EAN_P <> '' then
            PhysInvtRecordLine_LT."BET FN GTIN Code" := EAN_P;
        if SerialNo_P <> '' then
            PhysInvtRecordLine_LT.Validate("Serial No.", SerialNo_P);
        if LotNo_P <> '' then
            PhysInvtRecordLine_LT.Validate("Lot No.", LotNo_P);
        PhysInvtRecordLine_LT.Validate(Quantity, Quantity_P);
        PhysInvtRecordLine_LT.Insert();

        SetItemInfoOnMDEProcess2(MDEProcess_PT, PhysInvtRecordLine_LT);
    end;

    local procedure SetItemInfoOnMDEProcess(var MDEProcess_PT: Record "BET FN MDE Process"; MDEProcess2_PT: Record "BET FN MDE Process")
    begin
        MDEProcess_PT."Item No." := MDEProcess2_PT."Item No.";
        MDEProcess_PT."Variant Code" := MDEProcess2_PT."Variant Code";
        MDEProcess_PT.GTIN := MDEProcess2_PT.GTIN;
        MDEProcess_PT.Colour := MDEProcess2_PT.Colour;
        MDEProcess_PT."Size Run" := MDEProcess2_PT."Size Run";
        MDEProcess_PT.Size := MDEProcess2_PT.Size;
        MDEProcess_PT."Serial No." := MDEProcess2_PT."Serial No.";
        MDEProcess_PT."Lot No." := MDEProcess2_PT."Lot No.";
        MDEProcess_PT.Quantity := MDEProcess2_PT.Quantity;
    end;

    local procedure SetItemInfoOnMDEProcess2(var MDEProcess_PT: Record "BET FN MDE Process"; PhysInvtRecordLine_PT: Record "Phys. Invt. Record Line")
    begin
        MDEProcess_PT."Item No." := PhysInvtRecordLine_PT."Item No.";
        MDEProcess_PT."Variant Code" := PhysInvtRecordLine_PT."Variant Code";
        MDEProcess_PT.GTIN := PhysInvtRecordLine_PT."BET FN GTIN Code";
        MDEProcess_PT.Colour := PhysInvtRecordLine_PT."BET FN Colour";
        MDEProcess_PT."Size Run" := PhysInvtRecordLine_PT."BET FN Size Run";
        MDEProcess_PT.Size := PhysInvtRecordLine_PT."BET FN Size";
        MDEProcess_PT."Serial No." := PhysInvtRecordLine_PT."Serial No.";
        MDEProcess_PT."Lot No." := PhysInvtRecordLine_PT."Lot No.";
        MDEProcess_PT.Quantity := PhysInvtRecordLine_PT.Quantity;
    end;

    local procedure ExistWarehouseActivity(LocationCode: Code[20]; BinCode: Code[20]): Boolean
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Location Code", LocationCode);
        WarehouseActivityLine_LT.SetRange("Bin Code", BinCode);
        OnExistWarehouseActivityOnAfterFilterWarehouseActivityLine(WarehouseActivityLine_LT);
        exit(not WarehouseActivityLine_LT.IsEmpty());
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertWhseJnlLineBeforeRegister(var WarehouseJournalLine: Record "Warehouse Journal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExistWarehouseActivityOnAfterFilterWarehouseActivityLine(var WarehouseActivityLine: Record "Warehouse Activity Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExistWarehouseActivity(var MDEProcess_PT: Record "BET FN MDE Process"; var IsHandled: Boolean)
    begin
    end;

}

