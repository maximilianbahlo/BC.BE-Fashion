/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407679 "BET FN MDE Warehouse Cor Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Logistic Correction Ln" = rm,
        tabledata "BET FN MDE Process" = rmid,
        tabledata "Bin" = r,
        tabledata "Item" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Tracking Code" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Warehouse Employee" = r,
        tabledata "Warehouse Journal Batch" = r,
        tabledata "Warehouse Journal Template" = r;

    /// <summary>
    /// InitMDEWarehouseCorrection.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    procedure InitMDEWarehouseCorrection(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        WarehouseEmployee_LT: Record "Warehouse Employee";
    begin
        MDEProcess_PT."Entry No." := 10000;
        MDEProcess_PT."Process Type" := MDEProcess_PT."Process Type"::"Warehouse Correction";

        WarehouseEmployee_LT.Reset();
        WarehouseEmployee_LT.SetRange("User ID", UserId());
        WarehouseEmployee_LT.SetRange(Default, true);
        if WarehouseEmployee_LT.FindFirst() then
            MDEProcess_PT."Location Code" := WarehouseEmployee_LT."Location Code";
        FashionSetup_LT.Get();
        MDEProcess_PT."Reason Code" := FashionSetup_LT."Logistic Corr. Reason Code";
    end;


    /// <summary>
    /// SelectLocation.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure SelectLocation(var MDEProcess_PT: Record "BET FN MDE Process"): Boolean
    var
        Location_LT: Record Location;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        NoLocationsMsg: Label 'The user %1 assigned locations are not setup to use with an ADCS.', Comment = '%1';
        NoWhseEmplMsg: Label 'There is no warehouse employee setup for User %1.', Comment = '%1';
        LocationFilter_L: Text;
    begin
        MDEProcess_PT.TestField("Item No.", '');
        MDEProcess_PT.TestField("Bin Code", '');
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
            Message(NoWhseEmplMsg, UserId());
            exit(false);
        end;

        Location_LT.Reset();
        Location_LT.SetFilter(Code, LocationFilter_L);
        if Location_LT.IsEmpty() then begin
            Message(NoLocationsMsg, UserId());
            exit(false);
        end;
        if Page.RunModal(Page::"Location List", Location_LT) = Action::LookupOK then begin
            MDEProcess_PT."Location Code" := Location_LT.Code;
            MDEProcess_PT.Modify();
            exit(true);
        end;
        exit(false);
    end;


    /// <summary>
    /// SelectReasonCode.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    procedure SelectReasonCode(var MDEProcess_PT: Record "BET FN MDE Process")
    var
        ReasonCode_LT: Record "Reason Code";
    begin
        ReasonCode_LT.Reset();
        if Page.RunModal(Page::"Reason Codes", ReasonCode_LT) = Action::LookupOK then begin
            MDEProcess_PT."Reason Code" := ReasonCode_LT.Code;
            MDEProcess_PT.Modify();
        end;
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
        BinMissingTxt: Label 'Bin %1 does not exist in location %2.', Comment = '%1 %2';
    begin
        MDEProcess_PT.TestField("Location Code");
        if Bin_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Bin_LT."Location Code")), CopyStr(Value_P, 1, MaxStrLen(Bin_LT.Code))) then begin
            MDEProcess_PT."Zone Code" := Bin_LT."Zone Code";
            MDEProcess_PT."Bin Code" := Bin_LT.Code;
            MDEProcess_PT.Modify();
            exit(true);
        end else
            ErrorMessage_P := StrSubstNo(BinMissingTxt, Value_P, MDEProcess_PT."Location Code");
        exit(false);
    end;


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
        ScanResult: Record "BET FN MDE Process";
        MDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        EmptyScanTxt: Label 'Empty scan.';
    begin
        MDEProcess_PT.TestField("Location Code");
        if Value_P = '' then begin
            ErrorMessage_P := EmptyScanTxt;
            exit(false);
        end;

        if not MDEGeneralMgt.ResolveCorrectionItemScan(Value_P, CopyStr(MDEProcess_PT."Location Code", 1, 10), ScanResult, ErrorMessage_P) then
            exit(false);
        CreateMDEScanBuffer(MDEProcess_PT, MDEProcess2_PT, CopyStr(ScanResult.GTIN, 1, 20), ScanResult."Item No.", ScanResult."Variant Code", 1, ScanResult."Serial No.", ScanResult."Lot No.", Cancel_P);
        MDEProcess_PT.Modify();
        exit(true);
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
        LocMissingTxt: Label 'Location %1 doesn''t exists.', Comment = '%1';
        LocNotConfiguredTxt: Label 'Location %1 for %2 %3 not setup.', Comment = '%1 %2 %3';
    begin
        if not Location_LT.Get(CopyStr(Value_P, 1, MaxStrLen(Location_LT.Code))) then begin
            ErrorMessage_P := StrSubstNo(LocMissingTxt, Value_P);
            exit(false);
        end;

        if not WarehouseEmployee_LT.Get(UserId(), CopyStr(Value_P, 1, MaxStrLen(WarehouseEmployee_LT."Location Code"))) then begin
            ErrorMessage_P := StrSubstNo(LocNotConfiguredTxt, Value_P, WarehouseEmployee_LT.TableCaption(), UserId());
            exit(false);
        end;

        MDEProcess_PT."Location Code" := CopyStr(Value_P, 1, MaxStrLen(MDEProcess_PT."Location Code"));
        MDEProcess_PT.Modify();
        exit(true);
    end;


    /// <summary>
    /// CreateAndPostWhseCorrection.
    /// </summary>
    /// <param name="MDEProcess_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="MDEProcess2_PT">VAR Record "BET FN MDE Process".</param>
    /// <param name="ErrorMessage_P">VAR Text.</param>
    /// <param name="NegAdjustment_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CreateAndPostWhseCorrection(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process"; var ErrorMessage_P: Text; NegAdjustment_P: Boolean): Boolean
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        ConfirmationHeader: Record "BET FN Logistic Correction Hdr";
        Location_LT: Record Location;
        WarehouseJournalBatch_LT: Record "Warehouse Journal Batch";
        TempInputScan: Record "BET FN MDE Process" temporary;
        TempWorkingScan: Record "BET FN MDE Process" temporary;
        TempWorkingHeader: Record "BET FN MDE Process" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        PostLogisticCorrection_LC: Codeunit "BET FN Posting Logistic Cor";
        NothingToPostTxt: Label 'There is nothing to post.';
        PostWhseJournalQst: Label 'Do you want to post warehouse journal %1?', Comment = '%1';
    begin
        Clear(ErrorMessage_P);
        TempWorkingHeader := MDEProcess_PT;
        TempWorkingHeader.Insert();
        TempInputScan.Copy(MDEProcess2_PT, true);
        TempInputScan.Reset();
        if TempInputScan.FindSet() then
            repeat
                TempWorkingScan := TempInputScan;
                TempWorkingScan.Insert();
            until TempInputScan.Next() = 0;
        if TempWorkingScan.IsEmpty() then begin
            ErrorMessage_P := NothingToPostTxt;
            exit(false);
        end;
        CheckScanBuffer(TempWorkingHeader, TempWorkingScan);
        Location_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Location_LT.Code)));
        if Location_LT."Directed Put-away and Pick" then begin
            BEWarehouseSetup_LT.Get();
            BEWarehouseSetup_LT.TestField("Whse. Cor. J. Template");
            BEWarehouseSetup_LT.TestField("Whse. Cor. J. Batch Name");
            WarehouseJournalBatch_LT.Get(BEWarehouseSetup_LT."Whse. Cor. J. Template", BEWarehouseSetup_LT."Whse. Cor. J. Batch Name", CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Location_LT.Code)));
            if not ConfirmManagement.GetResponse(StrSubstNo(PostWhseJournalQst, WarehouseJournalBatch_LT.Name), false) then
                exit(false);
        end else begin
            ConfirmationHeader."Location Code" := Location_LT.Code;
            if NegAdjustment_P then
                ConfirmationHeader."Entry Type" := ConfirmationHeader."Entry Type"::"Negative Adjmt."
            else
                ConfirmationHeader."Entry Type" := ConfirmationHeader."Entry Type"::"Positive Adjmt.";
            ConfirmationHeader."Posting Date" := WorkDate();
            ConfirmationHeader."Reason Code" := MDEProcess_PT."Reason Code";
            if not PostLogisticCorrection_LC.ConfirmPosting(ConfirmationHeader) then
                exit(false);
        end;
        PostCorrectionCore(TempWorkingHeader, TempWorkingScan, NegAdjustment_P);
        ClearScanBufferAfterPosting(MDEProcess_PT, MDEProcess2_PT);
        Commit();   // Commit the transaction after posting the correction and clearing the scan buffer
        exit(true);
    end;

    local procedure CheckScanBuffer(MDEProcess: Record "BET FN MDE Process"; var TempScan: Record "BET FN MDE Process" temporary)
    var
        CorrectionLine: Record "BET FN Logistic Correction Ln";
        InvalidBufferErr: Label 'Warehouse correction in location %1 has an invalid scan for item %2 at bin %3. Check its location, positive quantity and identification before posting.', Comment = '%1 = location, %2 = item, %3 = bin';
        MissingReasonErr: Label 'Select a reason code before posting warehouse correction in location %1.', Comment = '%1 = location';
    begin
        if MDEProcess."Reason Code" = '' then
            Error(MissingReasonErr, MDEProcess."Location Code");
        TempScan.Reset();
        if TempScan.FindSet() then
            repeat
                if (TempScan."Location Code" <> MDEProcess."Location Code") or (TempScan.Quantity <= 0) then
                    Error(InvalidBufferErr, MDEProcess."Location Code", TempScan."Item No.", TempScan."Bin Code");
                Clear(CorrectionLine);
                CorrectionLine."Document No." := 'MDE';
                CorrectionLine."Line No." := TempScan."Entry No.";
                CorrectionLine."Item No." := TempScan."Item No.";
                CorrectionLine."Variant Code" := TempScan."Variant Code";
                CorrectionLine."Location Code" := CopyStr(TempScan."Location Code", 1, 10);
                CorrectionLine."Unit of Measure Code" := TempScan."Unit of Measure Code";
                CorrectionLine.Quantity := TempScan.Quantity;
                CorrectionLine."Serial No." := TempScan."Serial No.";
                CorrectionLine."Lot No." := TempScan."Lot No.";
                CorrectionLine.CheckItemTracking(true);
            until TempScan.Next() = 0;
    end;

    [CommitBehavior(CommitBehavior::Ignore)]
    local procedure PostCorrectionCore(var MDEProcess_PT: Record "BET FN MDE Process" temporary; var MDEProcess2_PT: Record "BET FN MDE Process" temporary; NegAdjustment_P: Boolean)
    var
        LogisticCorrectionHeader_LT: Record "BET FN Logistic Correction Hdr";
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        Location: Record Location;
        LogisticCorrectionMgt_LC: Codeunit "BET FN Logistic Correction Mgt";
        PostLogisticCorrection_LC: Codeunit "BET FN Posting Logistic Cor";
        EntryType_L: Option "Positive Adjmt.","Negative Adjmt.";
        NextLineNo_L: Integer;
    begin
        Location.Get(CopyStr(MDEProcess_PT."Location Code", 1, 10));
        if Location."Directed Put-away and Pick" then begin
            CreateAndPostWhseCorrectionByWhseJournal(MDEProcess_PT, MDEProcess2_PT, NegAdjustment_P);
            exit;
        end;
        if NegAdjustment_P then
            EntryType_L := EntryType_L::"Negative Adjmt."
        else
            EntryType_L := EntryType_L::"Positive Adjmt.";
        MDEProcess2_PT.SetCurrentKey("Item No.", "Variant Code", "Lot No.", "Serial No.");  // Sortierung
        if MDEProcess2_PT.FindSet() then begin
            Clear(NextLineNo_L);
            LogisticCorrectionMgt_LC.CreateLogisticCorrectionHeader(LogisticCorrectionHeader_LT, CopyStr(MDEProcess_PT."Location Code", 1, 10), EntryType_L, WorkDate(), MDEProcess_PT."Reason Code", '', Database::"BET FN MDE Process", 0, '');
            repeat
                LogisticCorrectionLine_LT.Reset();
                LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_LT."No.");
                LogisticCorrectionLine_LT.SetRange("Item No.", MDEProcess2_PT."Item No.");
                LogisticCorrectionLine_LT.SetRange("Variant Code", MDEProcess2_PT."Variant Code");
                LogisticCorrectionLine_LT.SetRange("Location Code", MDEProcess2_PT."Location Code");
                LogisticCorrectionLine_LT.SetRange("Bin Code", MDEProcess2_PT."Bin Code");
                LogisticCorrectionLine_LT.SetRange("Entry Type", EntryType_L);
                LogisticCorrectionLine_LT.SetRange("Serial No.", MDEProcess2_PT."Serial No.");
                LogisticCorrectionLine_LT.SetRange("Lot No.", MDEProcess2_PT."Lot No.");
                if not LogisticCorrectionLine_LT.FindFirst() then begin
                    LogisticCorrectionLine_LT.Reset();
                    LogisticCorrectionMgt_LC.CreateLogisticCorrectionLine(LogisticCorrectionHeader_LT, LogisticCorrectionLine_LT, NextLineNo_L, CopyStr(MDEProcess2_PT."Location Code", 1, 10), MDEProcess2_PT."Bin Code", EntryType_L,
                                                                          MDEProcess_PT."Reason Code", '', MDEProcess2_PT."Item No.", MDEProcess2_PT."Variant Code", MDEProcess2_PT.Quantity, Database::"BET FN MDE Process", 0, '', 0);
                    LogisticCorrectionLine_LT.Validate("Serial No.", MDEProcess2_PT."Serial No.");
                    LogisticCorrectionLine_LT.Validate("Lot No.", MDEProcess2_PT."Lot No.");
                    LogisticCorrectionLine_LT.Modify();
                end else begin
                    LogisticCorrectionLine_LT.Validate(Quantity, LogisticCorrectionLine_LT.Quantity + MDEProcess2_PT.Quantity);
                    LogisticCorrectionLine_LT.Modify();
                end;

            until MDEProcess2_PT.Next() = 0;
        end;

        PostLogisticCorrection_LC.SetStatus(LogisticCorrectionHeader_LT, LogisticCorrectionHeader_LT.Status::Released);
        PostLogisticCorrection_LC.SetHideDialog(true);
        PostLogisticCorrection_LC.PostCorrectionDoc(LogisticCorrectionHeader_LT);

    end;

    local procedure CreateAndPostWhseCorrectionByWhseJournal(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process"; NegAdjustment_P: Boolean): Boolean
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        ItemVariant_LT: Record "Item Variant";
        WarehouseJournalBatch_LT: Record "Warehouse Journal Batch";
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        WarehouseJournalTemplate_LT: Record "Warehouse Journal Template";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
        WarehouseJnlLnFuncs_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        WhseGoodDataMgt: Codeunit "BET FN Whse Good Data Mgt";
    begin
        BEWarehouseSetup_LT.Get();
        if BEWarehouseSetup_LT."Whse. Cor. J. Template" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("Whse. Cor. J. Template"));
        if BEWarehouseSetup_LT."Whse. Cor. J. Batch Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("Whse. Cor. J. Batch Name"));

        WarehouseJournalTemplate_LT.Get(BEWarehouseSetup_LT."Whse. Cor. J. Template");
        WarehouseJournalBatch_LT.ReadIsolation(IsolationLevel::UpdLock);
        WarehouseJournalBatch_LT.Get(BEWarehouseSetup_LT."Whse. Cor. J. Template", BEWarehouseSetup_LT."Whse. Cor. J. Batch Name", CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(WarehouseJournalBatch_LT."Location Code")));
        WhseGoodDataMgt.CheckCorrectionJournalBatchIsEmpty(WarehouseJournalBatch_LT);

        MDEProcess2_PT.SetCurrentKey("Item No.", "Variant Code", "Lot No.", "Serial No.");
        if MDEProcess2_PT.FindSet() then
            repeat
                Clear(WarehouseJournalLine_LT);
                WarehouseJournalLine_LT.Init();
                WarehouseJournalLine_LT.Validate("Journal Template Name", BEWarehouseSetup_LT."Whse. Cor. J. Template");
                WarehouseJournalLine_LT.Validate("Journal Batch Name", BEWarehouseSetup_LT."Whse. Cor. J. Batch Name");
                WarehouseJournalLine_LT.Validate("Location Code", CopyStr(MDEProcess2_PT."Location Code", 1, 10));
                WarehouseJournalLine_LT.Validate("Line No.", MDEProcess2_PT."Entry No.");
                WarehouseJournalLine_LT."Source Code" := WarehouseJournalTemplate_LT."Source Code";
                WarehouseJournalLine_LT.Validate("Reason Code", MDEProcess_PT."Reason Code");
                WarehouseJournalLine_LT."Registering No. Series" := WarehouseJournalBatch_LT."Registering No. Series";
                if NegAdjustment_P then
                    WarehouseJournalLine_LT."Entry Type" := WarehouseJournalLine_LT."Entry Type"::"Negative Adjmt."
                else
                    WarehouseJournalLine_LT."Entry Type" := WarehouseJournalLine_LT."Entry Type"::"Positive Adjmt.";
                WarehouseJournalLine_LT.SetUpAdjustmentBin();
                WarehouseJournalLine_LT."Whse. Document Type" := WarehouseJournalLine_LT."Whse. Document Type"::"Whse. Journal";
                WarehouseJournalLine_LT."Registering Date" := WorkDate();

                WarehouseJournalLine_LT.Validate("Item No.", MDEProcess2_PT."Item No.");
                WarehouseJournalLine_LT.Validate("Variant Code", MDEProcess2_PT."Variant Code");
                if MDEProcess2_PT."Variant Code" <> '' then
                    WarehouseJnlLnFuncs_LC.FillVariantFieldsOnWhseJnlLine(WarehouseJournalLine_LT, ItemVariant_LT);
                WarehouseJournalLine_LT.Validate("Unit of Measure Code", MDEProcess2_PT."Unit of Measure Code");
                WarehouseJournalLine_LT.Validate(Quantity, MDEProcess2_PT.Quantity);
                if NegAdjustment_P then
                    WarehouseJournalLine_LT.Validate("From Bin Code", MDEProcess2_PT."Bin Code")
                else
                    WarehouseJournalLine_LT.Validate("To Bin Code", MDEProcess2_PT."Bin Code");
                if MDEProcess2_PT."Serial No." <> '' then
                    WarehouseJournalLine_LT.Validate("Serial No.", MDEProcess2_PT."Serial No.");
                WarehouseJournalLine_LT.Validate("Lot No.", MDEProcess2_PT."Lot No.");

                WhseJnlRegisterLine_LC.Run(WarehouseJournalLine_LT);
            until MDEProcess2_PT.Next() = 0;

        exit(true);
    end;

    local procedure ClearScanBufferAfterPosting(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process")
    begin
        MDEProcess_PT."Item No." := '';
        MDEProcess_PT."Variant Code" := '';
        MDEProcess_PT.Colour := '';
        MDEProcess_PT."Size Run" := '';
        MDEProcess_PT.Size := '';
        MDEProcess_PT."Lot No." := '';
        MDEProcess_PT."Serial No." := '';
        MDEProcess_PT."Zone Code" := '';
        MDEProcess_PT."Bin Code" := '';
        MDEProcess_PT.Quantity := 0;
        MDEProcess_PT."Total Quantity" := 0;
        MDEProcess_PT.Modify();
        MDEProcess2_PT.Reset();
        MDEProcess2_PT.DeleteAll();
    end;


    local procedure CreateMDEScanBuffer(var MDEProcess_PT: Record "BET FN MDE Process"; var MDEProcess2_PT: Record "BET FN MDE Process"; EAN_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal; SerialNo_P: Code[50]; LotNo_P: Code[50]; Cancel_P: Boolean)
    var
        Bin_LT: Record Bin;
        Item_LT: Record Item;
        ItemTrackingCode_LT: Record "Item Tracking Code";
        ItemVariant_LT: Record "Item Variant";
        NextLineNo_L: Integer;
        CantCancelErr: Label 'There is nothing to cancel.';
        MissingLotNoErr: Label 'Lot No. must be inserted.';
        MissingQtyErr: Label 'Quantity must be 0 or 1 for serial no. tracking.';
        MissingSerialNoErr: Label 'Serial No. must be inserted.';
        DuplicateSerialErr: Label 'Serial %1 for item %2 has already been scanned in correction location %3. Cancel the existing scan before scanning it again.', Comment = '%1 = serial, %2 = item, %3 = location';
    begin
        Item_LT.Get(ItemNo_P);
        if ItemTrackingCode_LT.Get(Item_LT."Item Tracking Code") then begin
            if ItemTrackingCode_LT."SN Warehouse Tracking" and (SerialNo_P = '') then
                Error(MissingSerialNoErr);
            if ItemTrackingCode_LT."Lot Warehouse Tracking" and (LotNo_P = '') then
                Error(MissingLotNoErr);
        end;

        if (SerialNo_P <> '') and not (Quantity_P in [0, 1]) then
            Error(MissingQtyErr);

        MDEProcess2_PT.Reset();
        MDEProcess2_PT.SetRange("Location Code", MDEProcess_PT."Location Code");
        MDEProcess2_PT.SetRange("Bin Code", MDEProcess_PT."Bin Code");
        MDEProcess2_PT.SetRange("Item No.", ItemNo_P);
        MDEProcess2_PT.SetRange("Variant Code", VariantCode_P);
        MDEProcess2_PT.SetRange("Serial No.", SerialNo_P);
        MDEProcess2_PT.SetRange("Lot No.", LotNo_P);
        if MDEProcess2_PT.FindFirst() then begin
            if not Cancel_P then
                if (SerialNo_P <> '') and (MDEProcess2_PT.Quantity > 0) then
                    Error(DuplicateSerialErr, SerialNo_P, ItemNo_P, MDEProcess_PT."Location Code");
            if Cancel_P then begin
                MDEProcess2_PT.Quantity -= Quantity_P;
                if MDEProcess2_PT.Quantity < 0 then
                    MDEProcess2_PT.Quantity := 0;
            end else
                MDEProcess2_PT.Quantity += Quantity_P;
            SetItemInfoOnMDEProcess(MDEProcess_PT, MDEProcess2_PT);
            if MDEProcess2_PT.Quantity = 0 then
                MDEProcess2_PT.Delete()
            else
                MDEProcess2_PT.Modify();
            exit;
        end;

        if Cancel_P then
            Error(CantCancelErr);

        Clear(NextLineNo_L);
        MDEProcess2_PT.Reset();
        if MDEProcess2_PT.FindLast() then
            NextLineNo_L := MDEProcess2_PT."Entry No.";

        MDEProcess2_PT.Init();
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

        MDEProcess2_PT."Process Type" := MDEProcess2_PT."Process Type"::"Warehouse Correction";
        MDEProcess2_PT."Unit of Measure Code" := Item_LT."Base Unit of Measure";
        MDEProcess2_PT."Location Code" := MDEProcess_PT."Location Code";
        MDEProcess2_PT."Bin Code" := MDEProcess_PT."Bin Code";
        if Bin_LT.Get(CopyStr(MDEProcess_PT."Location Code", 1, MaxStrLen(Bin_LT."Location Code")), MDEProcess_PT."Bin Code") then
            MDEProcess2_PT."Zone Code" := Bin_LT."Zone Code";
        MDEProcess2_PT.Insert();
        SetItemInfoOnMDEProcess(MDEProcess_PT, MDEProcess2_PT);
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
}

