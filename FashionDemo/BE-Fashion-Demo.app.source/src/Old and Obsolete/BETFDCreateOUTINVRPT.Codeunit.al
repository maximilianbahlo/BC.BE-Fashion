#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594401 "BET FD Create OUT INVRPT"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateOUTINVRPTs();
    end;

    var
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";

    /// <summary>
    /// Creates EDI document OUT INVRPT
    /// </summary>
    local procedure CreateOUTINVRPTs()
    begin
        CreateOUTINVRPT('81301', '0015018');
    end;

    /// <summary>
    /// Creates OUT INVRPT
    /// </summary>
    /// <param name="VendorNo"></param>
    /// <param name="ItemNo"></param>
    local procedure CreateOUTINVRPT(VendorNo: Code[20]; ItemNo: Text[20])
    var
        Vendor: Record Vendor;
        ItemVariant: Record "Item Variant";
        Bin: Record Bin;
        Zone: Record Zone;
        Location: Record Location;
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        BETFNExportSchedule: Record "BET FN Export Schedule";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNExportScheduleMgt: Codeunit "BET FN Export Schedule Mgt";
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."Def. Order Type Purch. Diff" := 'PREORDER';
        BETFNEDISetup.Modify();

        Vendor.Get(VendorNo);

        BETFNEDIPartner.Get(Vendor."BET FN EDI Partner Code");
        BETFNEDIPartner."Create OUT INVRPT Inventory" := true;
        BETFNEDIPartner.Modify();

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.FindFirst();

        Location.Get('102');
        Location."Bin Mandatory" := true;
        Location.Modify();

        Zone.Init();
        Zone.Code := BETFDLibUtility.GenerateRandomCode(Zone.FieldNo(Code), Database::Zone);
        Zone."Location Code" := Location.Code;
        Zone.Description := Zone.Code;
        Zone."Zone Ranking" := 50;
        Zone."Cross-Dock Bin Zone" := false;
        Zone.Insert(true);

        Bin.Init();
        Bin."Location Code" := Location.Code;
        Bin.Code := BETFDLibUtility.GenerateRandomCode(Bin.FieldNo(Code), Database::Bin);
        Bin.Validate("Zone Code", Zone.Code);
        Bin.Insert(true);

        CreatePhysInvtOrderHeader(PhysInvtOrderHeader, Location.Code);
        CreatePhysInvtOrderLine(PhysInvtOrderLine, PhysInvtOrderHeader."No.", ItemNo, ItemVariant.Code, Bin.Code);
        CreatePhysInvtRecordHeader(PhysInvtRecordHeader, PhysInvtOrderHeader."No.", Location.Code);
        CreatePhysInvtRecordLine(PhysInvtRecordLine, PhysInvtOrderLine, PhysInvtRecordHeader."Recording No.", 10, Bin.Code, ItemVariant.Code);

        PhysInvtOrderLine.CalcQtyAndTrackLinesExpected();
        PhysInvtOrderLine.Modify();
        // CODEUNIT.Run(CODEUNIT::"Phys. Invt. Rec.-Finish", PhysInvtRecordHeader);
        // CODEUNIT.Run(CODEUNIT::"Phys. Invt. Order-Finish", PhysInvtOrderHeader);
        PhysInvtOrderPost.SetSuppressCommit(true);
        PhysInvtOrderPost.Run(PhysInvtOrderHeader);

        BETFNExportSchedule.Get('DEMO DATA');
        BETFNExportSchedule."Use for OUT INVRPT" := true;
        BETFNExportSchedule."Earliest Export Date" := WorkDate();
        BETFNExportSchedule.Modify();

        BETFNEDIPartner."OUT INVRPT Export Schedule" := BETFNExportSchedule.Code;
        BETFNEDIPartner.Modify();

        BETFNExportScheduleMgt.ProcessExportSchedule(BETFNExportSchedule);

        BETFNEDIExportHeader.SetRange("Document Type", BETFNEDIExportHeader."Document Type"::"OUT INVRPT");
        BETFNEDIExportHeader.SetRange("Vendor No.", VendorNo);
        BETFNEDIExportHeader.FindLast();

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"BET FN EDI Export Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 2);
        BETFNEDIExportHandler.SetRange("Source No.", BETFNEDIExportHeader."No.");
        BETFNEDIExportHandler.FindFirst();

        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);
    end;

    /// <summary>
    /// Creates Physical Inventory Order Header
    /// </summary>
    /// <param name="PhysInvtOrderHeader"></param>
    /// <param name="LocationCode"></param>
    procedure CreatePhysInvtOrderHeader(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; LocationCode: Code[10])
    begin
        PhysInvtOrderHeader.Init();
        PhysInvtOrderHeader.Validate("Location Code", LocationCode);
        PhysInvtOrderHeader.Insert(true);
    end;

    /// <summary>
    /// Creates Physical Inventory Order Header
    /// </summary>
    /// <param name="PhysInvtOrderLine"></param>
    /// <param name="DocumentNo"></param>
    /// <param name="ItemNo"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="BinCode"></param>
    procedure CreatePhysInvtOrderLine(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; DocumentNo: Code[20]; ItemNo: Code[20]; ItemVariant: Code[10]; BinCode: Code[20])
    var
        RecordRef: RecordRef;
    begin
        PhysInvtOrderLine.Init();
        PhysInvtOrderLine."Document No." := DocumentNo;
        RecordRef.GetTable(PhysInvtOrderLine);
        PhysInvtOrderLine."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, PhysInvtOrderLine.FieldNo("Line No."));
        PhysInvtOrderLine.Validate("Item No.", ItemNo);
        PhysInvtOrderLine.Validate("Variant Code", ItemVariant);
        PhysInvtOrderLine.Validate("Bin Code", BinCode);
        PhysInvtOrderLine.Insert(true);
    end;

    /// <summary>
    /// Creates Physical Inventory Recording Header
    /// </summary>
    /// <param name="PhysInvtRecordHeader"></param>
    /// <param name="OrderNo"></param>
    /// <param name="LocationCode"></param>
    procedure CreatePhysInvtRecordHeader(var PhysInvtRecordHeader: Record "Phys. Invt. Record Header"; OrderNo: Code[20]; LocationCode: Code[10])
    var
        RecordRef: RecordRef;
    begin
        PhysInvtRecordHeader.Init();
        PhysInvtRecordHeader.Validate("Order No.", OrderNo);
        RecordRef.GetTable(PhysInvtRecordHeader);
        PhysInvtRecordHeader."Recording No." := BETFDLibUtility.GetNewLineNo(RecordRef, PhysInvtRecordHeader.FieldNo("Recording No."));
        PhysInvtRecordHeader."Location Code" := LocationCode;
        PhysInvtRecordHeader.Insert(true);
    end;

    /// <summary>
    /// Creates Physical Inventory Recording Line
    /// </summary>
    /// <param name="PhysInvtRecordLine"></param>
    /// <param name="PhysInvtOrderLine"></param>
    /// <param name="RecordingNo"></param>
    /// <param name="Qty"></param>
    /// <param name="BinCode"></param>
    /// <param name="ItemVariant"></param>
    procedure CreatePhysInvtRecordLine(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"; PhysInvtOrderLine: Record "Phys. Invt. Order Line"; RecordingNo: Integer; Qty: Decimal; BinCode: Code[20]; ItemVariant: Code[10])
    var
        RecordRef: RecordRef;
    begin
        PhysInvtRecordLine.Init();
        PhysInvtRecordLine."Order No." := PhysInvtOrderLine."Document No.";
        PhysInvtRecordLine."Order Line No." := PhysInvtOrderLine."Line No.";
        PhysInvtRecordLine."Recording No." := RecordingNo;
        RecordRef.GetTable(PhysInvtRecordLine);
        PhysInvtRecordLine."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, PhysInvtRecordLine.FieldNo("Line No."));
        PhysInvtRecordLine.Validate("Item No.", PhysInvtOrderLine."Item No.");
        PhysInvtRecordLine.Validate("Variant Code", ItemVariant);
        PhysInvtRecordLine.Validate("Bin Code", BinCode);
        PhysInvtRecordLine.Validate(Quantity, Qty);
        PhysInvtRecordLine.Recorded := true;
        PhysInvtRecordLine.Insert(true);
    end;
}