codeunit 5138694 "BET FN MDE PutAway Process Def" implements BETFNScanProcessDefinition
{
    Permissions = tabledata "Item" = r;
    Access = Public;

    var
        BETFNMDEPutAwayMgt: Codeunit "BET FN MDE Put Away Mgt";
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        LocationCaptionLbl: Label 'Location Code';
        BarcodeCaptionLbl: Label 'Barcode';
        ItemDescCaptionLbl: Label 'Item Desc.';
        BinProposalCaptionLbl: Label 'Bin Proposal';
        LastScanCaptionLbl: Label 'Last Scan (GTIN | Quantity | Bin)';
        LastItemCaptionLbl: Label 'Last Item';
        SelectLocationLbl: Label 'Select Location';
        ActivatePutAwayLbl: Label 'Select Put-Away';
        ProcessInitialized: Boolean;

    procedure Process(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; ScanValue: Text; var ErrorText: Text): Boolean
    begin
        if ScanValue = '' then
            exit(BETFNMDEPutAwayMgt.ScanLocation(TempBETFNMDEProcess, '', ErrorText));
        exit(BETFNMDEPutAwayMgt.HandleScanFieldValidate(TempBETFNMDEProcess, ScanValue, ErrorText));
    end;

    procedure GetButtonCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            exit(SelectLocationLbl);
        exit(ActivatePutAwayLbl);
    end;

    procedure IsButtonRelevant(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            exit(true);
        exit(not BETFNMDEPutAwayMgt.UsesPutAwayWorksheet(TempBETFNMDEProcess));
    end;

    procedure GetScanFieldCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        exit(BETFNMDEPutAwayMgt.GetPutBoxCaption(TempBETFNMDEProcess));
    end;

    procedure IsFieldRelevant(FieldNo: Integer): Boolean
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        exit(FieldNo = TempBETFNMDEProcess.FieldNo(Quantity));
    end;

    procedure IsDisplayFieldRelevant(SlotNo: Integer): Boolean
    begin
        exit(SlotNo in [1, 2, 3, 4, 5, 6]);
    end;

    procedure GetDisplayFieldCaption(SlotNo: Integer): Text
    begin
        case SlotNo of
            1:
                exit(LocationCaptionLbl);
            2:
                exit(BarcodeCaptionLbl);
            3:
                exit(ItemDescCaptionLbl);
            4:
                exit(BinProposalCaptionLbl);
            5:
                exit(LastScanCaptionLbl);
            6:
                exit(LastItemCaptionLbl);
        end;
    end;

    procedure GetDisplayFieldValue(SlotNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if SlotNo = 1 then
            InitializeProcessOnce(TempBETFNMDEProcess);

        case SlotNo of
            1:
                exit(Format(TempBETFNMDEProcess."Location Code"));
            2:
                exit(Format(TempBETFNMDEProcess.Barcode));
            3:
                exit(TempBETFNMDEProcess."Item Descr." + ' ' + TempBETFNMDEProcess."Colour Description" + ' ' + TempBETFNMDEProcess.Size);
            4:
                exit(Format(TempBETFNMDEProcess."First Bin Text"));
            5:
                exit(Format(TempBETFNMDEProcess."Last Scan Text"));
            6:
                exit(Format(TempBETFNMDEProcess."Last Item Description Scanned"));
        end;
    end;

    procedure IsActionRelevant(ActionNo: Integer): Boolean
    begin
        exit(ActionNo in [1, 2, 3, 5]);
    end;

    procedure ExecuteAction(ActionNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        case ActionNo of
            1:
                ShowBinContent(TempBETFNMDEProcess);
            2:
                ShowPicture(TempBETFNMDEProcess);
            3:
                ChangeLocation(TempBETFNMDEProcess);
            5:
                BETFNMDEPickWhseMgt.ProcessPutAwayShortfallForMDE(TempBETFNMDEProcess);
        end;
    end;

    local procedure ShowBinContent(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code") then
            BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText());
    end;

    local procedure ShowPicture(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        Item: Record Item;
        BETFNMDEPicturePreview: Page "BET FN MDE Picture Preview";
    begin
        if TempBETFNMDEProcess."Item No." = '' then
            exit;
        Item.Get(TempBETFNMDEProcess."Item No.");
        BETFNMDEPicturePreview.SetItem(Item);
        BETFNMDEPicturePreview.RunModal();
    end;

    local procedure ChangeLocation(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        ErrorText: Text;
    begin
        TempBETFNMDEProcess."Location Code" := '';
        TempBETFNMDEProcess."Source Document No." := '';
        TempBETFNMDEProcess."Scan State" := 0;
        if not BETFNMDEPutAwayMgt.ScanLocation(TempBETFNMDEProcess, '', ErrorText) then
            if ErrorText <> '' then
                BETFNMDEGeneralMgt.ShowErrorText(ErrorText);
    end;

    local procedure InitializeProcessOnce(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        UserLocation: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if ProcessInitialized then
            exit;
        ProcessInitialized := true;

        WarehouseEmployee.SetRange("User ID", UserId());
        WarehouseEmployee.SetRange(Default, true);
        if WarehouseEmployee.FindFirst() then begin
            TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
            if UserLocation.Get(WarehouseEmployee."Location Code") then
                if UserLocation."Use Put-away Worksheet" then
                    BETFNMDEPutAwayMgt.InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
        end;
    end;
}
