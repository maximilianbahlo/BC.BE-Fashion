/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
codeunit 5232650 "BET FN Whse Good Data Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
        tabledata "BET FN Colours Assigned" = r,
        tabledata "Bin" = rm,
        tabledata "Bin Content" = rmd,
        tabledata "Item Journal Line" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Transfer Header" = m,
        tabledata "Transfer Line" = r,
        tabledata "Warehouse Journal Batch" = r,
        tabledata "Warehouse Journal Line" = rid,
        tabledata "Warehouse Journal Template" = r,
        tabledata "Zone" = r;

    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    procedure GetLocationsBinMandantory(): Code[100]
    var
        Location_LT: Record Location;
        CodeBuffer_L: Code[100];
    begin
        CodeBuffer_L := '';
        Location_LT.Reset();
        Location_LT.SetRange("Bin Mandatory", true);
        if Location_LT.Find('-') then
            repeat
                if CodeBuffer_L = '' then
                    CodeBuffer_L := Location_LT.Code
                else
                    CodeBuffer_L := CopyStr(CodeBuffer_L + '|' + Location_LT.Code, 1, 100);
            until Location_LT.Next() = 0;
        exit(CodeBuffer_L);
    end;

    [Obsolete('#37876 Pending removal - Not useful anymore (will be removed in 30.4)', '28.4')]
    procedure CreateBinDescription(var Bin_PT: Record Bin)
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        BinCode_L: Code[20];
        BinLen_L: Integer;
        BinCodeLengthInvalidErr: Label 'Bin code length has to be %1 signs (%2).', Comment = '%1 %2';
    begin
        if not BEWarehouseSetup_LT.Get() then
            exit;

        if Bin_PT.Code = '' then
            exit;

        BinLen_L := BEWarehouseSetup_LT."Field Length Bin Level 1" + BEWarehouseSetup_LT."Field Length Bin Level 2" + BEWarehouseSetup_LT."Field Length Bin Level 3" + BEWarehouseSetup_LT."Field Length Bin Level 4" +
                    BEWarehouseSetup_LT."Field Length Bin Level 5" + BEWarehouseSetup_LT."Field Length Bin Level 6";

        if BinLen_L = 0 then
            exit;

        if StrLen(Bin_PT.Code) <> BinLen_L then
            Error(BinCodeLengthInvalidErr, BinLen_L, BEWarehouseSetup_LT.TableCaption());

        BinCode_L := Bin_PT.Code;
        Bin_PT.Description := '';

        if BEWarehouseSetup_LT."Field Length Bin Level 1" > 0 then begin
            Bin_PT.Description := Bin_PT.Description + CopyStr(BinCode_L, 1, BEWarehouseSetup_LT."Field Length Bin Level 1") + '-';
#pragma warning disable AA0139
            BinCode_L := CopyStr(BinCode_L, BEWarehouseSetup_LT."Field Length Bin Level 1" + 1);
        end;

        if BEWarehouseSetup_LT."Field Length Bin Level 2" > 0 then begin
            Bin_PT.Description := Bin_PT.Description + CopyStr(BinCode_L, 1, BEWarehouseSetup_LT."Field Length Bin Level 2") + '-';
            BinCode_L := CopyStr(BinCode_L, BEWarehouseSetup_LT."Field Length Bin Level 2" + 1);
        end;

        if BEWarehouseSetup_LT."Field Length Bin Level 3" > 0 then begin
            Bin_PT.Description := Bin_PT.Description + CopyStr(BinCode_L, 1, BEWarehouseSetup_LT."Field Length Bin Level 3") + '-';
            BinCode_L := CopyStr(BinCode_L, BEWarehouseSetup_LT."Field Length Bin Level 3" + 1);
        end;

        if BEWarehouseSetup_LT."Field Length Bin Level 4" > 0 then begin
            Bin_PT.Description := Bin_PT.Description + CopyStr(BinCode_L, 1, BEWarehouseSetup_LT."Field Length Bin Level 4") + '-';
            BinCode_L := CopyStr(BinCode_L, BEWarehouseSetup_LT."Field Length Bin Level 4" + 1);
        end;

        if BEWarehouseSetup_LT."Field Length Bin Level 5" > 0 then begin
            Bin_PT.Description := Bin_PT.Description + CopyStr(BinCode_L, 1, BEWarehouseSetup_LT."Field Length Bin Level 5") + '-';
            BinCode_L := CopyStr(BinCode_L, BEWarehouseSetup_LT."Field Length Bin Level 5" + 1);
        end;

        if BEWarehouseSetup_LT."Field Length Bin Level 6" > 0 then
            Bin_PT.Description := Bin_PT.Description + CopyStr(BinCode_L, 1, BEWarehouseSetup_LT."Field Length Bin Level 6") + '-';
        Bin_PT.Description := CopyStr(Bin_PT.Description, 1, StrLen(Bin_PT.Description) - 1);
#pragma warning restore AA0139
    end;

    [Obsolete('#47111 Pending removal - Not used (29.1)', '27.1')]
    procedure CheckBinCodeUnique(Bin_PT: Record Bin)
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Bin_LT: Record Bin;
        BinAlreadyExistsErr: Label 'Bin %1 already exists.', Comment = '%1';
    begin
        if not BEWarehouseSetup_LT.Get() then
            exit;

        if not BEWarehouseSetup_LT."Unique Bin Code" then
            exit;

        Bin_LT.Reset();
        Bin_LT.SetRange(Code, Bin_PT.Code);
        if not Bin_LT.IsEmpty() then
            Error(BinAlreadyExistsErr, Bin_PT.Code);
    end;

    procedure SetInventoryDataOnBin(LocationCode_P: Code[10]; BinCode_P: Code[20]; InventoryDate_P: Date; InventoryTime_P: Time; InventoryUser_P: Text[50])
    var
        Bin_LT: Record Bin;
    begin
        Bin_LT.ReadIsolation(IsolationLevel::UpdLock);
        if not Bin_LT.Get(LocationCode_P, BinCode_P) then
            exit;

        Bin_LT.Validate("BET FN Last Physical Invt Date", InventoryDate_P);
        Bin_LT.Validate("BET FN Last Physical Invt Time", InventoryTime_P);
        Bin_LT.Validate("BET FN Last Physical Invt User", InventoryUser_P);
        Bin_LT.Modify();
    end;

    procedure IsBinFromReserveZone(LocationCode_P: Code[10]; BinCode_P: Code[20]): Boolean
    var
        Bin_LT: Record Bin;
        Zone_LT: Record Zone;
    begin
        if Bin_LT.Get(LocationCode_P, BinCode_P) then
            if Zone_LT.Get(Bin_LT."Location Code", Bin_LT."Zone Code") then
                exit(Zone_LT."BET FN Reserve Zone");

        exit(false);
    end;

    procedure VerifyFashionAttributesBinContent_FN(var BinContent_PT: Record "Bin Content"; CalledByFieldNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        if BinContent_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [BinContent_PT.FieldNo(BinContent_PT."Variant Code")]:
                if BinContent_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(BinContent_PT."Item No.", BinContent_PT."Variant Code");
                    BinContent_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
                    BinContent_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
                    BinContent_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
                    BinContent_PT.Validate(BinContent_PT."BET FN Size Run");
                    BinContent_PT.Validate(BinContent_PT."BET FN Size");
                    BinContent_PT.Validate(BinContent_PT."BET FN Colour");
                end else begin
                    BinContent_PT.Validate(BinContent_PT."BET FN Size Run", '');
                    BinContent_PT.Validate(BinContent_PT."BET FN Size", '');
                    BinContent_PT.Validate(BinContent_PT."BET FN Colour", '');
                end;
            (CalledByFieldNo_P = BinContent_PT.FieldNo(BinContent_PT."BET FN Size Run")) or
            (CalledByFieldNo_P = BinContent_PT.FieldNo(BinContent_PT."BET FN Size")) or
            (CalledByFieldNo_P = BinContent_PT.FieldNo(BinContent_PT."BET FN Colour")):
                begin
                    if (BinContent_PT."BET FN Size Run" <> '') and (BinContent_PT."BET FN Size" <> '') and (BinContent_PT."BET FN Colour" <> '') then begin
                        GetItemVariant_FN(ItemVariant_LT, BinContent_PT."Item No.", BinContent_PT."BET FN Size Run", BinContent_PT."BET FN Size", BinContent_PT."BET FN Colour", true);
                        if ItemVariant_LT.Code <> BinContent_PT."Variant Code" then
                            BinContent_PT.Validate(BinContent_PT."Variant Code", ItemVariant_LT.Code);
                    end else
                        if BinContent_PT."Variant Code" <> '' then
                            BinContent_PT.Validate(BinContent_PT."Variant Code", '');

                    if CalledByFieldNo_P = BinContent_PT.FieldNo(BinContent_PT."BET FN Colour") then
                        if BinContent_PT."BET FN Colour" <> '' then
                            ColoursAssigned_LT.Get(BinContent_PT."Item No.", BinContent_PT."BET FN Colour");
                end;
        end;

    end;

    procedure DeleteTriggerBin(BinContent_PT: Record "Bin Content"; DontShowError_P: Boolean): Boolean
    var
        YouCannotDeleteContainsItemsErr: Label 'You cannot delete this %1, because the %1 contains items.', Comment = '%1';
        YouCannotDeleteHasItemsAllocatedErr: Label 'You cannot delete this %1, because warehouse document lines have items allocated to this %1.', Comment = '%1';
    begin
        BinContent_PT.CalcFields(
            BinContent_PT.Quantity, BinContent_PT."Pick Qty.", BinContent_PT."Neg. Adjmt. Qty.",
            BinContent_PT."Put-away Qty.", BinContent_PT."Pos. Adjmt. Qty.");
        if (BinContent_PT.Quantity <> 0) then
            if DontShowError_P then
                exit(false)
            else
                Error(YouCannotDeleteContainsItemsErr, BinContent_PT.TableCaption());

        if (BinContent_PT."Pick Qty." <> 0) or (BinContent_PT."Neg. Adjmt. Qty." <> 0) or
           (BinContent_PT."Put-away Qty." <> 0) or (BinContent_PT."Pos. Adjmt. Qty." <> 0)
        then
            if DontShowError_P then
                exit(false)
            else
                Error(YouCannotDeleteHasItemsAllocatedErr, BinContent_PT.TableCaption());

        exit(true);

    end;

    procedure ShowBinContentsForZone(LocationCode: Code[10]; ZoneCode: Code[10]; ItemNo: Code[20]; VariantCode: Code[10])
    var
        BinContent: Record "Bin Content";
        BinContentLookup: Page "Bin Contents List";
    begin
        BinContent.SetCurrentKey("Location Code", "Item No.", "Variant Code");
        BinContent.SetRange("Item No.", ItemNo);
        BinContent.SetRange("Variant Code", VariantCode);
        BinContent.SetFilter("Zone Code", ZoneCode);
        BinContentLookup.SetTableView(BinContent);
        BinContentLookup.Initialize(LocationCode);
        BinContentLookup.RunModal();
        Clear(BinContentLookup);
    end;

    procedure DeleteBinContent(var BinContent_PT: Record "Bin Content"; OnlyActuallRec_P: Boolean)
    var
        Bin_LT: Record Bin;
        BinContent_LT: Record "Bin Content";
        ConfirmManagement: Codeunit "Confirm Management";
        NoOfDeletedRec_L: Integer;
        NoOfTotalRecToDelete_L: Integer;
        BinContentsDeletedMsg: Label '%1 of %2 Bin Contents are deleted.', Comment = '%1 %2';
        DeleteBinContentQst: Label 'Delete %1 Bin Contents. Continue?', Comment = '%1';
        DeleteItemBinContentQst: Label 'Delete Item Bin Content?', MaxLength = 250;
        QuestionText_L: Text[250];
    begin
        if OnlyActuallRec_P then begin
            BinContent_PT.CalcFields("BET FN Colour Description");
            if not Bin_LT.Get(BinContent_PT."Location Code", BinContent_PT."Bin Code") then
                Clear(Bin_LT);

            QuestionText_L := DeleteItemBinContentQst;
        end else begin
            NoOfTotalRecToDelete_L := BinContent_PT.Count();
            QuestionText_L := StrSubstNo(DeleteBinContentQst, NoOfTotalRecToDelete_L);
        end;

        if not ConfirmManagement.GetResponse(QuestionText_L, false) then
            exit;

        if OnlyActuallRec_P then
            BinContent_PT.Delete(true)
        else begin
            repeat
                BinContent_LT := BinContent_PT;
                if BinContent_LT.Delete(true) then
                    NoOfDeletedRec_L += 1;
            until BinContent_PT.Next() = 0;

            Message(BinContentsDeletedMsg, NoOfDeletedRec_L, NoOfTotalRecToDelete_L);
        end;
    end;

    procedure SetInventoryDataOnBinContent(LocationCode_P: Code[10]; BinCode_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; InventoryDate_P: Date; InventoryTime_P: Time; InventoryUser_P: Text[50])
    var
        BinContent_LT: Record "Bin Content";
    begin
        BinContent_LT.ReadIsolation(IsolationLevel::UpdLock);
        BinContent_LT.Reset();
        BinContent_LT.SetRange("Location Code", LocationCode_P);
        BinContent_LT.SetRange("Bin Code", BinCode_P);
        BinContent_LT.SetFilter("Item No.", ItemNo_P); // SetFilter is used intentionally as items may not be filtered
        BinContent_LT.SetFilter("Variant Code", VariantCode_P); // SetFilter is used intentionally as variants may not be filtered
        if not BinContent_LT.IsEmpty() then begin
            BinContent_LT.ModifyAll("BET FN Last Physical Invt Date", InventoryDate_P);
            BinContent_LT.ModifyAll("BET FN Last Physical Invt Time", InventoryTime_P);
            BinContent_LT.ModifyAll("BET FN Last Physical Invt User", InventoryUser_P);
        end;
    end;

    procedure LookUpItemNoWhseJnlLine(var WarehouseJournalLine_PT: Record "Warehouse Journal Line")
    var
        BinContent_LT: Record "Bin Content";
        Item_LT: Record Item;
    begin
        if (WarehouseJournalLine_PT."Location Code" <> '') then begin
            BinContent_LT.Reset();
            BinContent_LT.SetRange("Location Code", WarehouseJournalLine_PT."Location Code");
            BinContent_LT.SetFilter("Bin Code", WarehouseJournalLine_PT."From Bin Code");
            if Page.RunModal(0, BinContent_LT) = Action::LookupOK then
                WarehouseJournalLine_PT.Validate("Item No.", BinContent_LT."Item No.");
        end else begin
            Item_LT.Reset();
            if Page.RunModal(0, Item_LT) = Action::LookupOK then
                WarehouseJournalLine_PT.Validate("Item No.", Item_LT."No.");
        end;
    end;

    procedure LookUpVariantCodeWhseJnlLine(var WarehouseJournalLine_PT: Record "Warehouse Journal Line")
    var
        BinContent_LT: Record "Bin Content";
        ItemVariant_LT: Record "Item Variant";
    begin
        if (WarehouseJournalLine_PT."From Bin Code" <> '') then begin
            BinContent_LT.Reset();
            BinContent_LT.SetRange("Location Code", WarehouseJournalLine_PT."Location Code");
            BinContent_LT.SetRange("Bin Code", WarehouseJournalLine_PT."From Bin Code");
            BinContent_LT.SetFilter("Item No.", WarehouseJournalLine_PT."Item No.");
            if Page.RunModal(0, BinContent_LT) = Action::LookupOK then
                WarehouseJournalLine_PT.Validate("Variant Code", BinContent_LT."Variant Code");
        end else begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetRange("Item No.", WarehouseJournalLine_PT."Item No.");
            if Page.RunModal(0, ItemVariant_LT) = Action::LookupOK then
                WarehouseJournalLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
        end;
    end;

    procedure CheckBinForWhseJnlLine(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; ShowError_P: Boolean): Boolean
    var
        Location_LT: Record Location;
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        Window_L: Dialog;
        a: Integer;
        Count1: Integer;
        Count2: Integer;
        BinCheckingLineLbl: Label 'Bin checking Line #1######## @2@@@@@@@@@@@@@@@@@@', Comment = '%1 %2';
        BinIsMissingErr: Label 'Bin is missing for line %1 (Item %2, variant %3).', Comment = '%1 %2 %3';
        BinToIsMissingErr: Label 'Bin-to is missing for line %1 (Item %2, variant %3, %4).', Comment = '%1 %2 %3 %4';
        FromBinIsMissingErr: Label 'From-Bin is missing for line %1 (Item %2, variant %3).', Comment = '%1 %2 %3';
    begin
        WarehouseJournalLine_LT.CopyFilters(WarehouseJournalLine_PT);
        Window_L.Open(BinCheckingLineLbl);
        Count1 := WarehouseJournalLine_LT.Count();
        Count2 := Count1 div 100;
        if Count2 = 0 then
            Count2 := 1;
        a := 0;

        if WarehouseJournalLine_LT.Find('-') then
            repeat
                a += 1;
                if a mod Count2 = 0 then begin
                    Window_L.Update(1, WarehouseJournalLine_LT."Line No.");
                    Window_L.Update(2, Round(a / Count1 * 9999, 1));
                end;

                if Location_LT.Get(WarehouseJournalLine_LT."Location Code") and Location_LT."Bin Mandatory" then begin
                    if WarehouseJournalLine_LT."Entry Type" <> WarehouseJournalLine_LT."Entry Type"::Movement then
                        if (WarehouseJournalLine_LT."Bin Code" = '') then begin
                            if ShowError_P then
                                Error(BinIsMissingErr, WarehouseJournalLine_LT."Line No.", WarehouseJournalLine_LT."Item No.", WarehouseJournalLine_LT."Variant Code");
                            Window_L.Close();
                            exit(false);
                        end;

                    if WarehouseJournalLine_LT."Entry Type" = WarehouseJournalLine_LT."Entry Type"::Movement then begin
                        if (WarehouseJournalLine_LT."To Bin Code" = '') then begin
                            if ShowError_P then
                                Error(BinToIsMissingErr, WarehouseJournalLine_LT."Line No.", WarehouseJournalLine_LT."Item No.", WarehouseJournalLine_LT."Variant Code", WarehouseJournalLine_LT.FieldCaption(WarehouseJournalLine_LT."To Bin Code"));
                            Window_L.Close();
                            exit(false);
                        end;

                        if (WarehouseJournalLine_LT."From Bin Code" = '') then begin
                            if ShowError_P then
                                Error(FromBinIsMissingErr, WarehouseJournalLine_LT."Line No.", WarehouseJournalLine_LT."Item No.", WarehouseJournalLine_LT."Variant Code");
                            Window_L.Close();
                            exit(false);
                        end;
                    end;
                end;
            until WarehouseJournalLine_LT.Next() = 0;
        Window_L.Close();
        exit(true);

    end;

    procedure CheckBinForItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; ShowError_P: Boolean): Boolean
    var
        Location_LT: Record Location;
        Window_L: Dialog;
        a: Integer;
        Count1: Integer;
        Count2: Integer;
        BinCheckingLineNoLbl: Label 'Bin checking Line No. #1######## @2@@@@@@@@@@@@@@@@@@', Comment = '%1 %2';
        BinNotDefinedErr: Label 'Bin is not defined for line no. %1 (item no. %2, variant %3).', Comment = '%1 %2 %3';
        NotDefinedForLineErr: Label 'No defined for line %1 (item %2, variant %3).', Comment = '%1 %2 %3';
    begin
        if (ItemJournalLine_PT."Value Entry Type" <> ItemJournalLine_PT."Value Entry Type"::Revaluation) and
         (not ItemJournalLine_PT."Phys. Inventory")
        then begin
            Window_L.Open(BinCheckingLineNoLbl);
            Count1 := ItemJournalLine_PT.Count();
            Count2 := Count1 div 100;
            if Count2 = 0 then
                Count2 := 1;
            a := 0;

            if ItemJournalLine_PT.Find('-') then
                repeat
                    a += 1;
                    if a mod Count2 = 0 then begin
                        Window_L.Update(1, ItemJournalLine_PT."Line No.");
                        Window_L.Update(2, Round(a / Count1 * 9999, 1));
                    end;

                    if Location_LT.Get(ItemJournalLine_PT."Location Code") and
                     Location_LT."Bin Mandatory" and
                     (not ItemJournalLine_PT."Warehouse Adjustment") and // whse adjustment für full-wms wird ohne bin gebucht
                     (ItemJournalLine_PT."Bin Code" = '') then begin
                        if ShowError_P then
                            Error(BinNotDefinedErr, ItemJournalLine_PT."Line No.", ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code");
                        Window_L.Close();
                        exit(false);
                    end;

                    if ItemJournalLine_PT."Entry Type" = ItemJournalLine_PT."Entry Type"::Transfer then
                        if Location_LT.Get(ItemJournalLine_PT."New Location Code") and
                         Location_LT."Bin Mandatory" and
                         (ItemJournalLine_PT."New Bin Code" = '') then begin
                            if ShowError_P then
                                Error(NotDefinedForLineErr, ItemJournalLine_PT."Line No.", ItemJournalLine_PT."Item No.", ItemJournalLine_PT."Variant Code");
                            exit(false);
                        end;
                until ItemJournalLine_PT.Next() = 0;

            Window_L.Close();
            exit(true);
        end;
    end;

    procedure TransferHeaderCheckLinesExist(TransferHeader_PT: Record "Transfer Header")
    var
        TransferLine_LT: Record "Transfer Line";
        LinesExistingErr: Label 'Lines are existing. Changes are not allowed.';
    begin
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if not TransferLine_LT.IsEmpty() then
            Error(LinesExistingErr);
    end;

    procedure TransferHeaderFindZonesForHeader(var TransferHeader_PT: Record "Transfer Header")
    var
        TransferLine_LT: Record "Transfer Line";
    begin
        TransferHeader_PT."BET FN Transfer From Zone Code" := '';
        TransferHeader_PT."BET FN Transfer To Zone Code" := '';

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        TransferLine_LT.SetFilter("BET FN Transfer From Zone Code", '<>%1', '');
        TransferLine_LT.SetFilter("BET FN Transfer To Zone Code", '<>%1', '');

        if TransferLine_LT.FindFirst() then begin
            TransferHeader_PT."BET FN Transfer From Zone Code" := TransferLine_LT."BET FN Transfer From Zone Code";
            TransferHeader_PT."BET FN Transfer To Zone Code" := TransferLine_LT."BET FN Transfer To Zone Code";
            TransferHeader_PT.Modify();
        end;
    end;

    procedure TransferHeaderClearZonesForHeader(var TransferHeader_PT: Record "Transfer Header")
    begin
        TransferHeader_PT."BET FN Transfer From Zone Code" := '';
        TransferHeader_PT."BET FN Transfer To Zone Code" := '';
    end;

    procedure SetFilterOnWhseActivityLine(var WarehouseActivityLine_LT: Record "Warehouse Activity Line"; ActivityType_P: Option; DocumentNo_P: Code[20]; ActionType_P: Option; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; BinCode_P: Code[20])
    begin
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", ActivityType_P);
        WarehouseActivityLine_LT.SetFilter("No.", DocumentNo_P);
        WarehouseActivityLine_LT.SetRange("Action Type", ActionType_P);
        WarehouseActivityLine_LT.SetFilter("Item No.", ItemNo_P);
        WarehouseActivityLine_LT.SetFilter("Variant Code", VariantCode_P);
        WarehouseActivityLine_LT.SetFilter("Location Code", LocationCode_P);
        WarehouseActivityLine_LT.SetFilter("Bin Code", BinCode_P);
    end;

    procedure RegWhseJnlLineAfterPostItemJnlLine(ItemJournalLine_PT: Record "Item Journal Line"; var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; var IsHandled_P: Boolean)
    var
        BEWarehouseSetup_LT: Record "BET FN BE Warehouse Setup";
        Location_LT: Record Location;
        WarehouseJournalBatch_LT: Record "Warehouse Journal Batch";
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        WarehouseJournalTemplate_LT: Record "Warehouse Journal Template";
        WhseJnlRegisterBatch_LC: Codeunit "Whse. Jnl.-Register Batch";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NextLineNo_L: Integer;
        BaseQuantityErr: Label 'Item journal line %1 for item %2 has inconsistent base quantities in its warehouse journal follow-up. Check the unit of measure and quantity before posting.', Comment = '%1 = document, %2 = item';
    begin
        if ItemJournalLine_PT."Bin Code" <> '' then
            if Location_LT.Get(WarehouseJournalLine_PT."Location Code") then
                if Location_LT."Directed Put-away and Pick" then
                if ((WarehouseJournalLine_PT."Entry Type" = WarehouseJournalLine_PT."Entry Type"::"Positive Adjmt.") and (Location_LT."Adjustment Bin Code" = WarehouseJournalLine_PT."To Bin Code")) or
                   ((WarehouseJournalLine_PT."Entry Type" = WarehouseJournalLine_PT."Entry Type"::"Negative Adjmt.") and (Location_LT."Adjustment Bin Code" = WarehouseJournalLine_PT."From Bin Code"))
                then begin
                    BEWarehouseSetup_LT.Get();
                    if BEWarehouseSetup_LT."Whse. Cor. J. Template" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("Whse. Cor. J. Template"));
                    if BEWarehouseSetup_LT."Whse. Cor. J. Batch Name" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BEWarehouseSetup_LT.FieldNo("Whse. Cor. J. Batch Name"));
                    WarehouseJournalTemplate_LT.Get(BEWarehouseSetup_LT."Whse. Cor. J. Template");
                    WarehouseJournalBatch_LT.ReadIsolation(IsolationLevel::UpdLock);
                    WarehouseJournalBatch_LT.Get(BEWarehouseSetup_LT."Whse. Cor. J. Template", BEWarehouseSetup_LT."Whse. Cor. J. Batch Name", WarehouseJournalLine_PT."Location Code");

                    WhseJnlRegisterLine_LC.Run(WarehouseJournalLine_PT);
                    IsHandled_P := true;

                    WarehouseJournalLine_LT.ReadIsolation(IsolationLevel::UpdLock);
                    WarehouseJournalLine_LT.SetCurrentKey("Journal Template Name", "Journal Batch Name", "Location Code", "Line No.");
                    WarehouseJournalLine_LT.SetRange("Journal Template Name", WarehouseJournalBatch_LT."Journal Template Name");
                    WarehouseJournalLine_LT.SetRange("Journal Batch Name", WarehouseJournalBatch_LT.Name);
                    WarehouseJournalLine_LT.SetRange("Location Code", WarehouseJournalBatch_LT."Location Code");
                    NextLineNo_L := 1;
                    if WarehouseJournalLine_LT.FindLast() then
                        NextLineNo_L := WarehouseJournalLine_LT."Line No." + 1;

                    Clear(WarehouseJournalLine_LT);
                    WarehouseJournalLine_LT.Init();
                    WarehouseJournalLine_LT."Journal Template Name" := BEWarehouseSetup_LT."Whse. Cor. J. Template";
                    WarehouseJournalLine_LT."Journal Batch Name" := BEWarehouseSetup_LT."Whse. Cor. J. Batch Name";
                    WarehouseJournalLine_LT."Location Code" := WarehouseJournalLine_PT."Location Code";
                    WarehouseJournalLine_LT."Line No." := NextLineNo_L;

                    WarehouseJournalLine_LT."Source Code" := WarehouseJournalTemplate_LT."Source Code";
                    WarehouseJournalLine_LT."Reason Code" := WarehouseJournalBatch_LT."Reason Code";
                    WarehouseJournalLine_LT."Registering No. Series" := WarehouseJournalBatch_LT."Registering No. Series";
                    WarehouseJournalLine_LT."Entry Type" := WarehouseJournalLine_PT."Entry Type";
                    WarehouseJournalLine_LT.SetUpAdjustmentBin();

                    WarehouseJournalLine_LT."Registering Date" := WarehouseJournalLine_PT."Registering Date";
                    WarehouseJournalLine_LT."Whse. Document Type" := WarehouseJournalLine_LT."Whse. Document Type"::"Whse. Journal";
                    WarehouseJournalLine_LT."Whse. Document No." := ItemJournalLine_PT."Document No.";
                    WarehouseJournalLine_LT."Source Document" := WarehouseJournalLine_LT."Source Document"::"Item Jnl.";
                    WarehouseJournalLine_LT."Source No." := ItemJournalLine_PT."Document No.";
                    WarehouseJournalLine_LT."Reference Document" := WarehouseJournalLine_LT."Reference Document"::"Item Journal";
                    WarehouseJournalLine_LT."Reference No." := ItemJournalLine_PT."Document No.";

                    WarehouseJournalLine_LT.Validate("Item No.", WarehouseJournalLine_PT."Item No.");
                    WarehouseJournalLine_LT.Validate("Variant Code", WarehouseJournalLine_PT."Variant Code");
                    WarehouseJournalLine_LT."BET FN Colour" := WarehouseJournalLine_PT."BET FN Colour";
                    WarehouseJournalLine_LT."BET FN Size Run" := WarehouseJournalLine_PT."BET FN Size Run";
                    WarehouseJournalLine_LT."BET FN Size" := WarehouseJournalLine_PT."BET FN Size";
                    WarehouseJournalLine_LT.Validate("Unit of Measure Code", WarehouseJournalLine_PT."Unit of Measure Code");
                    WarehouseJournalLine_LT.Validate(Quantity, Abs(WarehouseJournalLine_PT.Quantity));
                    if Abs(WarehouseJournalLine_LT."Qty. (Base)") <> Abs(WarehouseJournalLine_PT."Qty. (Base)") then
                        Error(BaseQuantityErr, ItemJournalLine_PT."Document No.", ItemJournalLine_PT."Item No.");
                    if WarehouseJournalLine_LT."Entry Type" = WarehouseJournalLine_LT."Entry Type"::"Negative Adjmt." then
                        WarehouseJournalLine_LT.Validate("From Bin Code", ItemJournalLine_PT."Bin Code")
                    else
                        WarehouseJournalLine_LT.Validate("To Bin Code", ItemJournalLine_PT."Bin Code");
                    WarehouseJournalLine_LT."Bin Code" := ItemJournalLine_PT."Bin Code";
                    WarehouseJournalLine_LT."Warranty Date" := WarehouseJournalLine_PT."Warranty Date";
                    WarehouseJournalLine_LT."Expiration Date" := WarehouseJournalLine_PT."Expiration Date";
                    if WarehouseJournalLine_PT."Serial No." <> '' then
                        WarehouseJournalLine_LT.Validate("Serial No.", WarehouseJournalLine_PT."Serial No.");
                    WarehouseJournalLine_LT.Validate("Lot No.", WarehouseJournalLine_PT."Lot No.");
                    WarehouseJournalLine_LT.Insert(true);

                    WarehouseJournalLine_LT.SetRange("Journal Template Name", WarehouseJournalLine_LT."Journal Template Name");
                    WarehouseJournalLine_LT.SetRange("Journal Batch Name", WarehouseJournalLine_LT."Journal Batch Name");
                    WarehouseJournalLine_LT.SetRange("Location Code", WarehouseJournalLine_LT."Location Code");
                    WarehouseJournalLine_LT.SetRange("Line No.", WarehouseJournalLine_LT."Line No.");
                    Clear(WhseJnlRegisterBatch_LC);
                    WhseJnlRegisterBatch_LC.Run(WarehouseJournalLine_LT);
                end;
    end;

    internal procedure SetInventoryDataFromRegisteredWhseJnlLine(var WarehouseJournalLine: Record "Warehouse Journal Line")
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        RegisteredDate: Date;
        RegisteredTime: Time;
        RegisteredUser: Text[50];
    begin
        if not WarehouseJournalLine."Phys. Inventory" then
            exit;

        RegisteredDate := WarehouseJournalLine."Registering Date";
        RegisteredTime := Time();
        RegisteredUser := BETFNHelpersGeneral.ReturnUserId();

        SetInventoryDataOnBin(WarehouseJournalLine."Location Code", WarehouseJournalLine."Bin Code", RegisteredDate, RegisteredTime, RegisteredUser);
        SetInventoryDataOnBinContent(WarehouseJournalLine."Location Code", WarehouseJournalLine."Bin Code", WarehouseJournalLine."Item No.", WarehouseJournalLine."Variant Code", RegisteredDate, RegisteredTime, RegisteredUser);
    end;

}

