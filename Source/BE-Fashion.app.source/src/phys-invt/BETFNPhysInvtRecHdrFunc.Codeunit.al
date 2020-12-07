/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138722 "BET FN Phys Invt Rec Hdr Func"
{
    // beterna CLI 01.08.19 Objekt angelegt, Code-Isolierung: - FN-Funktionen aus TAB5877 "Phys. Invt. Record Header" ausgelagert, Funktionsaufrufe angepasst:
    //                                                               - FindFirstAllowedRec_FN
    //                                                               - FindNextAllowedRec_FN
    //                                                               - ErrorIfUserIsNotWhseEmployee_FN
    //                                                               - GetLastScannInformation_FN
    //                                                        - Kommentare aus TAB 5877 "Phys. Invt. Record Header" übernommen:
    //                                                               - BEDAV RB 26.10.15 Neue Felder eingefügt für BE.Mobile Standard Inventur
    //                                                               - BEDAV USC 27.10.15 Anpassung an neues Farbdatenmodell
    //                                                               - beterna DAN 28.09.17 Anpassung für Identnummern
    // beterna CLI 21.08.19 Code-Isolierung: - FN-Code aus TAB5877 "Phys. Invt. Record Header" ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FindFirstAllowedRec_FN(var PhysInvtRecordHeader_PT: Record "Phys. Invt. Record Header"; Which_P: Text[1024]): Boolean
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        WMSManagement_LC: Codeunit "WMS Management";
    begin
        // beterna CLI 01.08.19 aus TAB5877 Phys. Invt. Record Header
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

    [Scope('OnPrem')]
    procedure FindNextAllowedRec_FN(var PhysInvtRecordHeader_PT: Record "Phys. Invt. Record Header"; Steps_P: Integer): Integer
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        WMSManagement_LC: Codeunit "WMS Management";
        RealSteps_L: Integer;
        NextSteps_L: Integer;
    begin
        // beterna CLI 01.08.19 aus TAB5877 Phys. Invt. Record Header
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

    [Scope('OnPrem')]
    procedure ErrorIfUserIsNotWhseEmployee_FN()
    var
        WhseEmployee_LT: Record "Warehouse Employee";
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
        IsHandled_L: Boolean;
        SetupUserAsWHSEmployeeErr: Label 'You must first set up user %1 as a warehouse employee.', Comment = '%1';
    begin
        // beterna CLI 01.08.19 aus TAB5877 Phys. Invt. Record Header
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled_L);
        if IsHandled_L then
            exit;
        if UserId() <> '' then begin
            WhseEmployee_LT.SetRange("User ID", UserId());
            if WhseEmployee_LT.IsEmpty() then
                Error(SetupUserAsWHSEmployeeErr, UserId());
        end;
    end;

    [Scope('OnPrem')]
    procedure GetLastScannInformation_FN(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[35]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        EAN_LT: Record "BET FN EAN";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
        IdentCard_LT: Record "BET FN Identification Card";
        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
        ItemNo_L: Code[20];
        VariantCode_L: Code[10];
        SourceTable_L: Integer;
    begin
        // beterna CLI 01.08.19 aus TAB5877 Phys. Invt. Record Header
        // Aufruf in Auftragserfassung
        // BEDAV USC 27.10.15 LastScanColour_P Code10 => Code35
        // beterna DAN 28.09.17..
        SourceTable_L := BarcodeScanMgt_LC.CheckBarcode(EAN_P, ItemNo_L, VariantCode_L);
        if SourceTable_L = 0 then
            exit;

        case SourceTable_L of
            Database::"BET FN EAN":
                begin
                    EAN_LT.Get(EAN_P);
                    LastScanItemNo_P := EAN_LT."Item No.";
                    LastScanItemDescription_P := EAN_LT.Description;
                    LastScanSize_P := EAN_LT.Size;
                    LastScanColour_P := EAN_LT."Colour Code";  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                    LastEAN_P := EAN_LT.Code;
                end;
            Database::"BET FN Identification Card":
                begin
                    IdentCard_LT.Get(EAN_P);
                    LastScanItemNo_P := IdentCard_LT."Item No.";
                    LastScanItemDescription_P := IdentCard_LT.Description;
                    LastScanSize_P := IdentCard_LT.Size;
                    LastScanColour_P := IdentCard_LT.Colour;  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                    LastEAN_P := IdentCard_LT."No.";
                end;
        end;

        //ColoursAssigned_LT.Get(EAN_LT."Item No.",EAN_LT."Colour Code");  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
        ColoursAssigned_LT.Get(LastScanItemNo_P, LastScanColour_P);
        // ..beterna DAN 28.09.17
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        PhysInvtRecordingLine_LT.Reset();
        PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
        PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
        PhysInvtRecordingLine_LT.SetRange("BET FN EAN Code", EAN_LT.Code);
        PhysInvtRecordingLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := PhysInvtRecordingLine_LT.Quantity;

        PhysInvtRecordingLine_LT.SetRange("BET FN EAN Code");
        PhysInvtRecordingLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := PhysInvtRecordingLine_LT.Quantity;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsOnPhysInvtRecordHeader(var PhysInvtRecordHeader_PT: Record "Phys. Invt. Record Header")
    var
        PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
    begin
        // beterna CLI 21.08.19 aus TAB5877 "Phys. Invt. Record Header" OnInsert
        PhysInvtRecordHeader_PT.TestField("Order No.");
        PhysInvtOrderHeader_LT.Get(PhysInvtRecordHeader_PT."Order No.");
        PhysInvtOrderHeader_LT.TestField(Status, PhysInvtOrderHeader_LT.Status::Open);

        PhysInvtRecordHeader_PT."Location Code" := PhysInvtOrderHeader_LT."Location Code";
    end;
}

