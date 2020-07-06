codeunit 5232650 "WHS Good Data Mgt."
{
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell
    // beterna SKe 06.05.2019 - Div. Captions angepasst.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
    begin
        // BEDAV USC 04.11.15 ColourCode_P Code10=>Code35
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange(Size, SizeCode_P);
        ItemVariant_PT.SetRange(Colour, ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("Size Run"), ItemVariant_PT."Size Run",
                  ItemVariant_PT.FieldCaption(Size), ItemVariant_PT.Size,
                  ItemVariant_PT.FieldCaption(Colour), ItemVariant_PT.Colour);
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    [Scope('OnPrem')]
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
                    CodeBuffer_L := CodeBuffer_L + '|' + Location_LT.Code;
            until Location_LT.Next() = 0;
        exit(CodeBuffer_L);
    end;

    [Scope('OnPrem')]
    procedure CreateBinDescription(var Bin_PT: Record Bin)
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        BinCode_L: Code[20];
        BinLen_L: Integer;
        BinCodeLengthInvalidErr: Label 'Bin code length has to be %1 signs (%2).', Comment = '%1 %2';
    begin
        BEWarehouseSetup_LT.Get();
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
    end;

    [Scope('OnPrem')]
    procedure CheckBinCodeUnique(Bin_PT: Record Bin)
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        Bin_LT: Record Bin;
        BinAlreadyExistsErr: Label 'Bin %1 already exists.', Comment = '%1';
    begin
        BEWarehouseSetup_LT.Get();
        if not BEWarehouseSetup_LT."Unique Bin Code" then
            exit;

        Bin_LT.Reset();
        Bin_LT.SetRange(Code, Bin_PT.Code);
        if not Bin_LT.IsEmpty() then
            Error(BinAlreadyExistsErr, Bin_PT.Code);
    end;

    [Scope('OnPrem')]
    procedure SetInventoryDataOnBin(LocationCode_P: Code[10]; BinCode_P: Code[20]; InventoryDate_P: Date; InventoryTime_P: Time; InventoryUser_P: Text[30])
    var
        Bin_LT: Record Bin;
    begin
        if not Bin_LT.Get(LocationCode_P, BinCode_P) then
            exit;

        Bin_LT.Validate("Last Phys. Inv. Date", InventoryDate_P);
        Bin_LT.Validate("Last Phys. Inv. Time", InventoryTime_P);
        Bin_LT.Validate("Last Phys. Inv. User", InventoryUser_P);
        Bin_LT.Modify();
    end;

    [Scope('OnPrem')]
    procedure IsBinFromReserveZone(LocationCode_P: Code[10]; BinCode_P: Code[20]): Boolean
    var
        Bin_LT: Record Bin;
        Zone_LT: Record Zone;
    begin
        if Bin_LT.Get(LocationCode_P, BinCode_P) then
            if Zone_LT.Get(Bin_LT."Location Code", Bin_LT."Zone Code") then
                exit(Zone_LT."Reserve Zone");

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributesBinContent_FN(var BinContent_PT: Record "Bin Content"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        ColoursAssigned_LT: Record "Colours Assigned";
    begin
        with BinContent_PT do begin
            if "Item No." = '' then
                exit;

            case true of
                CalledByFieldNo_P in [FieldNo("Variant Code")]:
                    if "Variant Code" <> '' then begin
                        ItemVariant_LT.Get("Item No.", "Variant Code");
                        "Size Run" := ItemVariant_LT."Size Run";
                        Size := ItemVariant_LT.Size;
                        Colour := ItemVariant_LT.Colour;
                        Validate("Size Run");
                        Validate(Size);
                        Validate(Colour);
                    end else begin
                        Validate("Size Run", '');
                        Validate(Size, '');
                        Validate(Colour, '');
                    end;
                (CalledByFieldNo_P = FieldNo("Size Run")) or
                (CalledByFieldNo_P = FieldNo(Size)) or
                (CalledByFieldNo_P = FieldNo(Colour)):
                    begin
                        if ("Size Run" <> '') and (Size <> '') and (Colour <> '') then begin
                            GetItemVariant_FN(ItemVariant_LT, "Item No.", "Size Run", Size, Colour, true);
                            if ItemVariant_LT.Code <> "Variant Code" then
                                Validate("Variant Code", ItemVariant_LT.Code);
                        end else
                            if "Variant Code" <> '' then
                                Validate("Variant Code", '');

                        if CalledByFieldNo_P = FieldNo(Colour) then
                            if Colour <> '' then begin
                                ColoursAssigned_LT.Get("Item No.", Colour);
                                "Colour Description" := ColoursAssigned_LT."Colour Description";
                            end else
                                "Colour Description" := '';
                    end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteTriggerBin(BinContent_PT: Record "Bin Content"; DontShowError_P: Boolean): Boolean
    var
        YouCannotDeleteContainsItemsErr: Label 'You cannot delete this %1, because the %1 contains items.', Comment = '%1';
        YouCannotDeleteHasItemsAllocatedErr: Label 'You cannot delete this %1, because warehouse document lines have items allocated to this %1.', Comment = '%1';
    begin
        with BinContent_PT do begin
            CalcFields(
              Quantity, "Pick Qty.", "Neg. Adjmt. Qty.",
              "Put-away Qty.", "Pos. Adjmt. Qty.");
            if (Quantity <> 0) then
                if DontShowError_P then
                    exit(false)
                else
                    Error(YouCannotDeleteContainsItemsErr, TableCaption());

            if ("Pick Qty." <> 0) or ("Neg. Adjmt. Qty." <> 0) or
               ("Put-away Qty." <> 0) or ("Pos. Adjmt. Qty." <> 0)
            then
                if DontShowError_P then
                    exit(false)
                else
                    Error(YouCannotDeleteHasItemsAllocatedErr, TableCaption());

            exit(true);
        end;
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure DeleteBinContent(var BinContent_PT: Record "Bin Content"; OnlyActuallRec_P: Boolean)
    var
        BinContent_LT: Record "Bin Content";
        Bin_LT: Record Bin;
        QuestionText_L: Text[250];
        NoOfTotalRecToDelete_L: Integer;
        NoOfDeletedRec_L: Integer;
        DeleteItemBinContentQst: Label 'Delete Item Bin Content?';
        DeleteBinContentQst: Label 'Delete %1 Bin Contents. Continue?', Comment = '%1';
        BinContentsDeletedMsg: Label '%1 of %2 Bin Contents are deleted.', Comment = '%1 %2';
    begin
        if OnlyActuallRec_P then begin
            BinContent_PT.CalcFields("Colour Description");
            if not Bin_LT.Get(BinContent_PT."Location Code", BinContent_PT."Bin Code") then
                Clear(Bin_LT);

            QuestionText_L := DeleteItemBinContentQst;
        end else begin
            NoOfTotalRecToDelete_L := BinContent_PT.Count();
            QuestionText_L := StrSubstNo(DeleteBinContentQst, NoOfTotalRecToDelete_L);
        end;

        if not Confirm(QuestionText_L, false) then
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

    [Scope('OnPrem')]
    procedure SetInventoryDataOnBinContent(LocationCode_P: Code[10]; BinCode_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; InventoryDate_P: Date; InventoryTime_P: Time; InventoryUser_P: Text[30])
    var
        BinContent_LT: Record "Bin Content";
    begin
        BinContent_LT.Reset();
        BinContent_LT.SetRange("Location Code", LocationCode_P);
        BinContent_LT.SetRange("Bin Code", BinCode_P);
        BinContent_LT.SetRange("Item No.", ItemNo_P);
        BinContent_LT.SetRange("Variant Code", VariantCode_P);
        if BinContent_LT.FindSet(true, false) then
            repeat
                BinContent_LT.Validate("Last Phys. Inv. Date", InventoryDate_P);
                BinContent_LT.Validate("Last Phys. Inv. Time", InventoryTime_P);
                BinContent_LT.Validate("Last Phys. Inv. User", InventoryUser_P);
                BinContent_LT.Modify();
            until BinContent_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure CheckBinForWhseJnlLine(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; ShowError_P: Boolean): Boolean
    var
        Location_LT: Record Location;
        WarehouseJournalLine_LT: Record "Warehouse Journal Line";
        Window_L: Dialog;
        Count1: Integer;
        Count2: Integer;
        a: Integer;
        BinIsMissingErr: Label 'Bin is missing for line %1 (Item %2, variant %3).', Comment = '%1 %2 %3';
        BinToIsMissingErr: Label 'Bin-to is missing for line %1 (Item %2, variant %3, %4).', Comment = '%1 %2 %3 %4';
        FromBinIsMissingErr: Label 'From-Bin is missing for line %1 (Item %2, variant %3).', Comment = '%1 %2 %3';
        BinCheckingLineLbl: Label 'Bin checking Line #1######## @2@@@@@@@@@@@@@@@@@@';
    begin
        WarehouseJournalLine_LT.CopyFilters(WarehouseJournalLine_PT);
        with WarehouseJournalLine_LT do begin
            Window_L.Open(BinCheckingLineLbl);
            Count1 := Count();
            Count2 := Count1 div 100;
            if Count2 = 0 then
                Count2 := 1;
            a := 0;

            if Find('-') then
                repeat
                    a += 1;
                    if a mod Count2 = 0 then begin
                        Window_L.Update(1, "Line No.");
                        Window_L.Update(2, Round(a / Count1 * 9999, 1));
                    end;

                    if Location_LT.Get("Location Code") and Location_LT."Bin Mandatory" then begin
                        if "Entry Type" <> "Entry Type"::Movement then
                            if ("Bin Code" = '') then begin
                                if ShowError_P then
                                    Error(BinIsMissingErr, "Line No.", "Item No.", "Variant Code");
                                Window_L.Close();
                                exit(false);
                            end;

                        if "Entry Type" = "Entry Type"::Movement then begin
                            if ("To Bin Code" = '') then begin
                                if ShowError_P then
                                    Error(BinToIsMissingErr, "Line No.", "Item No.", "Variant Code", FieldCaption("To Bin Code"));
                                Window_L.Close();
                                exit(false);
                            end;

                            if ("From Bin Code" = '') then begin
                                if ShowError_P then
                                    Error(FromBinIsMissingErr, "Line No.", "Item No.", "Variant Code");
                                Window_L.Close();
                                exit(false);
                            end;
                        end;
                    end;
                until Next() = 0;
            Window_L.Close();
            exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckBinForItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; ShowError_P: Boolean): Boolean
    var
        Location_LT: Record Location;
        Window_L: Dialog;
        Count1: Integer;
        Count2: Integer;
        a: Integer;
        BinNotDefinedErr: Label 'Bin is not defined for line no. %1 (item no. %2, variant %3).', Comment = '%1 %2 %3';
        NotDefinedForLineErr: Label 'No defined for line %1 (item %2, variant %3).', Comment = '%1 %2 %3';
        BinCheckingLineNoLbl: Label 'Bin checking Line No. #1######## @2@@@@@@@@@@@@@@@@@@';
    begin
        if (ItemJournalLine_PT."Value Entry Type" <> ItemJournalLine_PT."Value Entry Type"::Revaluation) and
         (not ItemJournalLine_PT."Phys. Inventory")
        then
            with ItemJournalLine_PT do begin
                Window_L.Open(BinCheckingLineNoLbl);
                Count1 := Count();
                Count2 := Count1 div 100;
                if Count2 = 0 then
                    Count2 := 1;
                a := 0;

                if Find('-') then
                    repeat
                        a += 1;
                        if a mod Count2 = 0 then begin
                            Window_L.Update(1, "Line No.");
                            Window_L.Update(2, Round(a / Count1 * 9999, 1));
                        end;

                        if Location_LT.Get("Location Code") and
                         Location_LT."Bin Mandatory" and
                         ("Bin Code" = '') then begin
                            if ShowError_P then
                                Error(BinNotDefinedErr, "Line No.", "Item No.", "Variant Code");
                            Window_L.Close();
                            exit(false);
                        end;

                        if "Entry Type" = "Entry Type"::Transfer then
                            if Location_LT.Get("New Location Code") and
                             Location_LT."Bin Mandatory" and
                             ("New Bin Code" = '') then begin
                                if ShowError_P then
                                    Error(NotDefinedForLineErr, "Line No.", "Item No.", "Variant Code");
                                exit(false);
                                // Window_L.Close();
                            end;
                    until Next() = 0;
                Window_L.Close();
                exit(true);
            end;
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure TransferHeaderFindZonesForHeader(var TransferHeader_PT: Record "Transfer Header")
    var
        TransferLine_LT: Record "Transfer Line";
    begin
        TransferHeader_PT."Transfer-from Zone Code" := '';
        TransferHeader_PT."Transfer-to Zone Code" := '';

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        TransferLine_LT.SetFilter("Transfer-from Zone Code", '<>%1', '');
        TransferLine_LT.SetFilter("Transfer-to Zone Code", '<>%1', '');

        if TransferLine_LT.FindFirst() then begin
            TransferHeader_PT."Transfer-from Zone Code" := TransferLine_LT."Transfer-from Zone Code";
            TransferHeader_PT."Transfer-to Zone Code" := TransferLine_LT."Transfer-to Zone Code";
            TransferHeader_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure TransferHeaderClearZonesForHeader(var TransferHeader_PT: Record "Transfer Header")
    begin
        TransferHeader_PT."Transfer-from Zone Code" := '';
        TransferHeader_PT."Transfer-to Zone Code" := '';
    end;

    [Scope('OnPrem')]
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

}

