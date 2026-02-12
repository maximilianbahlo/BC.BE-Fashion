/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407679 "BET FN MDE Warehouse Cor Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Logistic Correction Hdr" = r,
                      tabledata "BET FN Logistic Correction Ln" = rm,
                      tabledata "BET FN MDE Process" = rmid,
                      tabledata "Bin" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Tracking Code" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Reason Code" = r,
                      tabledata "Warehouse Employee" = r;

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
        WarehouseEmployee_LT.SetRange("User ID", UserId);
        //WarehouseEmployee_LT.SetRange(Default,true);
        if WarehouseEmployee_LT.Count = 1 then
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
        WarehouseEmployee_LT.SetRange("User ID", UserId);
        if WarehouseEmployee_LT.FindSet() then
            repeat
                if LocationFilter_L = '' then
                    LocationFilter_L := WarehouseEmployee_LT."Location Code"
                else
                    LocationFilter_L += '|' + WarehouseEmployee_LT."Location Code";
            until WarehouseEmployee_LT.Next() = 0
        else begin
            Message(NoWhseEmplMsg, UserId);
            exit(false);
        end;

        Location_LT.Reset();
        Location_LT.SetFilter(Code, LocationFilter_L);
        if Location_LT.IsEmpty() then begin
            Message(NoLocationsMsg, UserId);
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
        if Bin_LT.Get(MDEProcess_PT."Location Code", Value_P) then begin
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
        ItemReference: Record "Item Reference";
        EanUnkownTxt: Label 'EAN unknown.';
        EmptyScanTxt: Label 'Empty scan.';
    begin
        MDEProcess_PT.TestField("Location Code");
        if Value_P = '' then begin
            ErrorMessage_P := EmptyScanTxt;
            exit(false);
        end;

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", Value_P);

        if ItemReference.FindFirst() then begin
            CreateMDEScanBuffer(MDEProcess_PT, MDEProcess2_PT, CopyStr(ItemReference."Reference No.", 1, 20), ItemReference."Item No.", ItemReference."Variant Code", 1, MDEProcess_PT."Serial No.", MDEProcess_PT."Lot No.", Cancel_P);
            MDEProcess_PT.Modify();
            exit(true);
        end else begin
            ErrorMessage_P := EanUnkownTxt;
            exit(false);
        end;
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
        if not Location_LT.Get(Value_P) then begin
            ErrorMessage_P := StrSubstNo(LocMissingTxt, Value_P);
            exit(false);
        end;

        if not WarehouseEmployee_LT.Get(UserId, Value_P) then begin
            ErrorMessage_P := StrSubstNo(LocNotConfiguredTxt, Value_P, WarehouseEmployee_LT.TableCaption, UserId);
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
        LogisticCorrectionHeader_LT: Record "BET FN Logistic Correction Hdr";
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        LogisticCorrectionMgt_LC: Codeunit "BET FN Logistic Correction Mgt";
        PostLogisticCorrection_LC: Codeunit "BET FN Posting Logistic Cor";
        EntryType_L: Integer;
        NextLineNo_L: Integer;
        // Text002_L: Label 'Do you really want to post a %2 for %1 items?';
        NothingToPostTxt: Label 'There is nothing to post.';
        EntryTypeTxt: Text;
    begin
        MDEProcess2_PT.Reset();
        MDEProcess2_PT.CalcSums(Quantity);
        if MDEProcess2_PT.Quantity = 0 then begin
            ErrorMessage_P := NothingToPostTxt;
            exit(false);
        end;

        if NegAdjustment_P then begin
            EntryTypeTxt := Format(LogisticCorrectionHeader_LT."Entry Type"::"Negative Adjmt.");
            EntryType_L := 1;
        end else begin
            EntryTypeTxt := Format(LogisticCorrectionHeader_LT."Entry Type"::"Positive Adjmt.");
            EntryType_L := 0;
        end;

        // if not Confirm(Text002_L,false,MDEProcess2_PT.Quantity,EntryTypeText_L) then
        //  exit(false);

        MDEProcess_PT.TestField("Location Code");
        MDEProcess_PT.TestField("Item No.");
        MDEProcess_PT.TestField("Reason Code");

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
                if not LogisticCorrectionLine_LT.FindFirst() then begin
                    LogisticCorrectionLine_LT.Reset();
                    LogisticCorrectionMgt_LC.CreateLogisticCorrectionLine(LogisticCorrectionHeader_LT, LogisticCorrectionLine_LT, NextLineNo_L, CopyStr(MDEProcess_PT."Location Code", 1, 10), MDEProcess_PT."Bin Code", EntryType_L,
                                                                          MDEProcess_PT."Reason Code", '', MDEProcess2_PT."Item No.", MDEProcess2_PT."Variant Code", MDEProcess2_PT.Quantity, Database::"BET FN MDE Process", 0, '', 0);
                end else begin
                    LogisticCorrectionLine_LT.Validate(Quantity, LogisticCorrectionLine_LT.Quantity + MDEProcess2_PT.Quantity);
                    LogisticCorrectionLine_LT.Modify();
                end;

            // Tracking kann an dieser Stelle noch ergänzt werden
            until MDEProcess2_PT.Next() = 0;
        end;

        PostLogisticCorrection_LC.PostCorrectionDoc(LogisticCorrectionHeader_LT);

        MDEProcess2_PT.Reset();
        MDEProcess2_PT.DeleteAll();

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
        exit(true);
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
            if (SerialNo_P <> '') and (MDEProcess2_PT.Quantity > 0) then
                Error(MissingSerialNoErr);
            if Cancel_P then begin
                MDEProcess2_PT.Quantity -= Quantity_P;
                if MDEProcess2_PT.Quantity < 0 then
                    MDEProcess2_PT.Quantity := 0;
            end else
                MDEProcess2_PT.Quantity += Quantity_P;
            MDEProcess2_PT.Modify();
            SetItemInfoOnMDEProcess(MDEProcess_PT, MDEProcess2_PT);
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
        if Bin_LT.Get(MDEProcess_PT."Location Code", MDEProcess_PT."Bin Code") then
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

