/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407674 "BET FN Picking Carriage Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Package Header" = r,
                      tabledata "BET FN Picking Carriage Header" = rm,
                      tabledata "BET FN Picking Carriage Line" = rd;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";


    #region Picking Carriage

    /// <summary>
    /// DeletePickingCarriageLines.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">Record "BET FN Picking Carriage Header".</param>
    procedure DeletePickingCarriageLines(PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header")
    var
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
    begin
        Clear(PickingCarriageLine_LT);
        PickingCarriageLine_LT.SetRange("Document No.", PickingCarriageHeader_PT."No.");
        if not PickingCarriageLine_LT.IsEmpty() then
            PickingCarriageLine_LT.DeleteAll(true);
    end;

    /// <summary>
    /// ClearUserOnPickingCarriage.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    procedure ClearUserOnPickingCarriage(var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        RemoveUserQst: Label 'Really remove user from picking carriage?';
    begin
        if not ConfirmManagement.GetResponse(RemoveUserQst, false) then
            exit;
        PickingCarriageHeader_PT."User-ID Picking" := '';
        PickingCarriageHeader_PT.Modify();
    end;

    /// <summary>
    /// CheckDocumentIsOpen.
    /// </summary>
    /// <param name="DocumentNo_P">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#48402 Pending removal - DocumentNo_P has wrong length (29.5)', '27.5')]
    procedure CheckDocumentIsOpen(DocumentNo_P: Code[20]): Boolean
    var
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
    begin
        PickingCarriageHeader_LT.Get(DocumentNo_P);
        exit(PickingCarriageHeader_LT.Status = PickingCarriageHeader_LT.Status::Open);
    end;

    procedure CheckDocIsOpen(DocumentNo_P: Code[10]): Boolean
    var
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
    begin
        PickingCarriageHeader_LT.Get(DocumentNo_P);
        exit(PickingCarriageHeader_LT.Status = PickingCarriageHeader_LT.Status::Open);
    end;

    /// <summary>
    /// CheckTypeOnPickingCarriage.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">Record "BET FN Picking Carriage Header".</param>
    /// <param name="XPickingCarriageHeader_PT">Record "BET FN Picking Carriage Header".</param>
    procedure CheckTypeOnPickingCarriage(PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"; XPickingCarriageHeader_PT: Record "BET FN Picking Carriage Header")
    begin
        if PickingCarriageHeader_PT.Type = XPickingCarriageHeader_PT.Type then
            exit;

        PickingCarriageHeader_PT.TestField(Status, PickingCarriageHeader_PT.Status::Open);

        case PickingCarriageHeader_PT.Type of
            PickingCarriageHeader_PT.Type::"One Item Order":
                begin
                    PickingCarriageHeader_PT.CalcFields("No. Of Container"); //erst Zeile anlegen, besser zu kontrollieren
                    PickingCarriageHeader_PT.TestField("No. Of Container", 1);//Bei Ein Artikelaufträge nur eine Wanne / Paket! Damit schnell umgepackt werden kann
                end;
        end;
    end;

    #endregion Picking Carriage

    #region Picking Carriage Line

    /// <summary>
    /// CheckBeforeDeleteLine.
    /// </summary>
    /// <param name="PickingCarriageLine_PT">Record "BET FN Picking Carriage Line".</param>
    /// <param name="WithError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckBeforeDeleteLine(PickingCarriageLine_PT: Record "BET FN Picking Carriage Line"; WithError_P: Boolean): Boolean
    var
        CantDeleteLineErr: Label 'Line cannot be deleted, because the documents status is not open!';
    begin
        if not CheckDocIsOpen(PickingCarriageLine_PT."Document No.") then begin
            if WithError_P then
                Error(CantDeleteLineErr);
            exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// CheckBarcodeOnPickingCarriageLine.
    /// </summary>
    /// <param name="PickingCarriageLine_PT">VAR Record "BET FN Picking Carriage Line".</param>
    procedure CheckBarcodeOnPickingCarriageLine(var PickingCarriageLine_PT: Record "BET FN Picking Carriage Line")
    var
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        BarcodeInUseErr: Label 'Barcode %1 is already used in Picking Carriage %2 KLT %3.', Comment = '%1 %2 %3';
    begin
        if PickingCarriageLine_PT.Barcode = '' then
            exit;
        Clear(PickingCarriageLine_LT);
        PickingCarriageLine_LT.SetCurrentKey(Barcode);
        PickingCarriageLine_LT.SetFilter("Document No.", '<>%1', PickingCarriageLine_PT."Document No.");
        PickingCarriageLine_LT.SetFilter("Container No.", '<>%1', PickingCarriageLine_PT."Container No.");
        PickingCarriageLine_LT.SetRange(Barcode, PickingCarriageLine_PT.Barcode);
        if PickingCarriageLine_LT.FindFirst() then
            Error(BarcodeInUseErr, PickingCarriageLine_PT.Barcode, PickingCarriageLine_LT."Document No.", PickingCarriageLine_LT."Container No.");
    end;

    /// <summary>
    /// CheckContainerNoOnPickingCarriageLine.
    /// </summary>
    /// <param name="PickingCarriageLine_PT">VAR Record "BET FN Picking Carriage Line".</param>
    procedure CheckContainerNoOnPickingCarriageLine(var PickingCarriageLine_PT: Record "BET FN Picking Carriage Line")
    var
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
        ContInUseErr: Label 'Container Nr. %1  is already used in Picking Carriage %2.', Comment = '%1 %2';
    begin
        if PickingCarriageLine_PT."Container No." = '' then
            exit;

        Clear(PickingCarriageLine_LT);
        PickingCarriageLine_LT.SetCurrentKey("Container No.");
        PickingCarriageLine_LT.SetFilter("Document No.", '<>%1', PickingCarriageLine_PT."Document No.");
        PickingCarriageLine_LT.SetRange("Container No.", PickingCarriageLine_PT."Container No.");
        if PickingCarriageLine_LT.FindFirst() then
            Error(ContInUseErr, PickingCarriageLine_PT."Container No.", PickingCarriageLine_LT."Document No.");

        CheckNoOfLinePerType(PickingCarriageLine_PT);
    end;

    /// <summary>
    /// CheckNoOfLinePerType.
    /// </summary>
    /// <param name="PickingCarriageLine_PT">Record "BET FN Picking Carriage Line".</param>
    procedure CheckNoOfLinePerType(PickingCarriageLine_PT: Record "BET FN Picking Carriage Line")
    var
        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
        SetOnlyOneContErr: Label 'For %1 %2 only set one container.', Comment = '%1 %2';
    begin
        PickingCarriageHeader_LT.Get(PickingCarriageLine_PT."Document No.");
        case PickingCarriageHeader_LT.Type of
            PickingCarriageHeader_LT.Type::"One Item Order":
                begin
                    PickingCarriageHeader_LT.CalcFields("No. Of Container");
                    if PickingCarriageHeader_LT."No. Of Container" > 1 then
                        Error(SetOnlyOneContErr, PickingCarriageHeader_LT.FieldCaption(Type), Format(PickingCarriageHeader_LT.Type));//Bei Ein Artikelaufträge nur eine Wanne / Paket! Damit schnell umgepackt werden kann
                end;
        end;
    end;

    #endregion Picking Carriage Line

    /// <summary>
    /// ReOpenPickingCarriage.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    procedure ReOpenPickingCarriage(var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header")
    begin
        PrepareReOpenPickingCarriage(PickingCarriageHeader_PT);
        PickingCarriageHeader_PT.Modify();
    end;

    /// <summary>
    /// PrepareReOpenPickingCarriage.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    procedure PrepareReOpenPickingCarriage(var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header")
    begin
        PickingCarriageHeader_PT.Status := PickingCarriageHeader_PT.Status::Open;
        PickingCarriageHeader_PT."Handover Pack User ID" := '';
        PickingCarriageHeader_PT."Handover Pack Date" := 0D;
        PickingCarriageHeader_PT."Handover Pack Time" := 0T;
        PickingCarriageHeader_PT."Warehouse Activity Header Type" := PickingCarriageHeader_PT."Warehouse Activity Header Type"::" ";
        PickingCarriageHeader_PT."Warehouse Activity Header No." := '';
        PickingCarriageHeader_PT."User-ID Picking" := '';
    end;

    /// <summary>
    /// CheckReOpenPickingCarriage.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckReOpenPickingCarriage(var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header"): Boolean
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PickingCarriageLine_LT: Record "BET FN Picking Carriage Line";
    begin
        Clear(PickingCarriageLine_LT);
        PickingCarriageLine_LT.SetRange("Document No.", PickingCarriageHeader_PT."No.");
        if PickingCarriageLine_LT.FindSet() then
            repeat
                if PackageHeader_LT.Get(PickingCarriageLine_LT.Barcode) then
                    exit(false);
            until PickingCarriageLine_LT.Next() = 0;
        exit(true);
    end;

    /// <summary>
    /// HandoverPackPickingCarriage.
    /// </summary>
    /// <param name="PickingCarriageHeader_PT">VAR Record "BET FN Picking Carriage Header".</param>
    procedure HandoverPackPickingCarriage(var PickingCarriageHeader_PT: Record "BET FN Picking Carriage Header")
    begin
        PickingCarriageHeader_PT.TestField(Status, PickingCarriageHeader_PT.Status::"Picking Complete");
        PickingCarriageHeader_PT.Status := PickingCarriageHeader_PT.Status::Pack;
        PickingCarriageHeader_PT."Handover Pack User ID" := BETFNHelpersGeneral.ReturnUserId();
        PickingCarriageHeader_PT."Handover Pack Date" := WorkDate();
        PickingCarriageHeader_PT."Handover Pack Time" := Time();
        PickingCarriageHeader_PT.Modify();
    end;
}

