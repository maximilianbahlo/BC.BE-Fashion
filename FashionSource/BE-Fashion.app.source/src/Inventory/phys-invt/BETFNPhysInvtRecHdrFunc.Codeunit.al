/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138722 "BET FN Phys Invt Rec Hdr Func"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Identification Card" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Phys. Invt. Order Header" = r,
                      tabledata "Phys. Invt. Record Header" = r,
                      tabledata "Phys. Invt. Record Line" = r,
                      tabledata "Warehouse Employee" = r;

    procedure FindFirstAllowedRec_FN(var PhysInvtRecordHeader_PT: Record "Phys. Invt. Record Header"; Which_P: Text[1024]): Boolean
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        WMSManagement_LC: Codeunit "WMS Management";
    begin
        // copy from Whse. Shipment Header
        if PhysInvtRecordHeader_PT.Find(Which_P) then begin
            PhysInvtRecordingHeader_LT := PhysInvtRecordHeader_PT;
            while true do begin
                if WMSManagement_LC.LocationIsAllowedToView(PhysInvtRecordHeader_PT."Location Code") then
                    exit(true);

                if PhysInvtRecordHeader_PT.Next(1) = 0 then begin
                    PhysInvtRecordHeader_PT := PhysInvtRecordingHeader_LT;
                    if PhysInvtRecordHeader_PT.Find(Which_P) then
                        while true do begin
                            if WMSManagement_LC.LocationIsAllowedToView(PhysInvtRecordHeader_PT."Location Code") then
                                exit(true);

                            if PhysInvtRecordHeader_PT.Next(-1) = 0 then
                                exit(false);
                        end;
                end;
            end;
        end;
        exit(false);
    end;

    procedure FindNextAllowedRec_FN(var PhysInvtRecordHeader_PT: Record "Phys. Invt. Record Header"; Steps_P: Integer): Integer
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        WMSManagement_LC: Codeunit "WMS Management";
        NextSteps_L: Integer;
        RealSteps_L: Integer;
    begin
        /// copy from Whse. Shipment Header
        RealSteps_L := 0;
        if Steps_P <> 0 then begin
            PhysInvtRecordingHeader_LT := PhysInvtRecordHeader_PT;
            repeat
                NextSteps_L := PhysInvtRecordHeader_PT.Next(Steps_P / Abs(Steps_P));
                if WMSManagement_LC.LocationIsAllowedToView(PhysInvtRecordHeader_PT."Location Code") then begin
                    RealSteps_L := RealSteps_L + NextSteps_L;
                    PhysInvtRecordingHeader_LT := PhysInvtRecordHeader_PT;
                end;
            until (NextSteps_L = 0) or (RealSteps_L = Steps_P);
            PhysInvtRecordHeader_PT := PhysInvtRecordingHeader_LT;
            if not PhysInvtRecordHeader_PT.Find() then;
        end;
        exit(RealSteps_L);
    end;


    [Obsolete('#47557 Pending removal - Deprecated (will be removed on version 30.3)', '27.3')]
    procedure ErrorIfUserIsNotWhseEmployee_FN()
    var
        WhseEmployee_LT: Record "Warehouse Employee";
        SetupUserAsWHSEmployeeErr: Label 'You must first set up user %1 as a warehouse employee.', Comment = '%1';
    begin
        if UserId() <> '' then begin
            WhseEmployee_LT.SetRange("User ID", UserId());
            if WhseEmployee_LT.IsEmpty() then
                Error(SetupUserAsWHSEmployeeErr, UserId());
        end;
    end;

    procedure GetLastScannInformation_FN(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[35]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemReference: Record "Item Reference";
        IdentCard_LT: Record "BET FN Identification Card";
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
        VariantCode_L: Code[10];
        ItemNo_L: Code[20];
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
    begin
        // Aufruf in Auftragserfassung

        BETFNBarcodeScanSource := BarcodeScanMgt_LC.CheckBarcodeEx(EAN_P, ItemNo_L, VariantCode_L);

        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
            exit;

        case BETFNBarcodeScanSource of
            BETFNBarcodeScanSource::GTIN:
                begin
                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", EAN_P);
                    ItemReference.FindFirst();  // must exist

                    LastScanItemNo_P := ItemReference."Item No.";
                    LastScanItemDescription_P := CopyStr(ItemReference.Description, 1, 50);
                    LastScanSize_P := ItemReference."BET FN Size";
                    LastScanColour_P := ItemReference."BET FN Colour";
                    LastEAN_P := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(LastEAN_P));
                end;

            BETFNBarcodeScanSource::"Identification Card":
                begin
                    IdentCard_LT.Get(EAN_P);
                    LastScanItemNo_P := IdentCard_LT."Item No.";
                    LastScanItemDescription_P := CopyStr(IdentCard_LT.Description, 1, 50);
                    LastScanSize_P := IdentCard_LT.Size;
                    LastScanColour_P := IdentCard_LT.Colour;
                    LastEAN_P := IdentCard_LT."No.";
                end;
        end;

        ColoursAssigned_LT.Get(LastScanItemNo_P, LastScanColour_P);
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        PhysInvtRecordingLine_LT.Reset();
        PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
        PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
        PhysInvtRecordingLine_LT.SetRange("BET FN GTIN Code", ItemReference."Reference No.");
        PhysInvtRecordingLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := PhysInvtRecordingLine_LT.Quantity;

        PhysInvtRecordingLine_LT.SetRange("BET FN GTIN Code");
        PhysInvtRecordingLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := PhysInvtRecordingLine_LT.Quantity;
    end;

    procedure FillFNFieldsOnPhysInvtRecordHeader(var PhysInvtRecordHeader_PT: Record "Phys. Invt. Record Header")
    var
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
    begin
        PhysInvtRecordHeader_PT.TestField("Order No.");
        PhysInvtOrderHeader_LT.Get(PhysInvtRecordHeader_PT."Order No.");
        PhysInvtOrderHeader_LT.TestField(Status, PhysInvtOrderHeader_LT.Status::Open);

        PhysInvtRecordHeader_PT."Location Code" := PhysInvtOrderHeader_LT."Location Code";
    end;

    procedure PreparePageSettings_FN(var Factor: Integer; var EnabledScanFactor: Boolean; var UseAssignedColours: Boolean)
    var
        UserSetup_LT: Record "User Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        EnabledScanFactor := UserSetup_LT.Get(UserId()); //AND UserSetup_LT."Inv. Change Scan Qty. allowed";
        Factor := 1;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;
}

