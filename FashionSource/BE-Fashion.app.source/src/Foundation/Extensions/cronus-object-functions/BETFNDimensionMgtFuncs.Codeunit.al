/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079409 "BET FN Dimension Mgt Funcs"
{
    Access = Public;

    /// <summary>
    /// SetupObjectNoList_FN.
    /// </summary>
    /// <param name="TempAllObjWithCaption_PTT">Temporary VAR Record AllObjWithCaption.</param>
    procedure SetupObjectNoList_FN(var TempAllObjWithCaption_PTT: Record AllObjWithCaption temporary)
    var
        DimensionManagement_LC: Codeunit DimensionManagement;
    begin
        DimensionManagement_LC.InsertObject(TempAllObjWithCaption_PTT, Database::"Item Category");
        DimensionManagement_LC.InsertObject(TempAllObjWithCaption_PTT, Database::Location);
        DimensionManagement_LC.InsertObject(TempAllObjWithCaption_PTT, Database::"BET FN Brand");
        DimensionManagement_LC.InsertObject(TempAllObjWithCaption_PTT, Database::"BET FN Sales Channel");
    end;

    /// <summary>
    /// CheckDimValuePostingForTransferOrderPost_FN.
    /// </summary>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="TransferLine_PT">Record "Transfer Line".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure CheckDimValuePostingForTransferOrderPost_FN(TransferHeader_PT: Record "Transfer Header"; TransferLine_PT: Record "Transfer Line"; var IsHandled_P: Boolean)
    var
        DimMgt_LC: Codeunit DimensionManagement;
        NumberArr_L: array[10] of Code[20];
        TableIDArr_L: array[10] of Integer;
        DimensionsAreNotValidErr: Label 'The dimensions that are used in transfer order %1, line no. %2 are not valid. %3.', Comment = '%1 %2 %3';
    begin
        // aus COD5704 Fkt. CheckDimValuePosting
        // FN Dimensionsbehandlung
        TableIDArr_L[1] := Database::Item;
        NumberArr_L[1] := TransferLine_PT."Item No.";

        if TransferLine_PT."Line No." = 0 then
            if not DimMgt_LC.CheckDimValuePosting(TableIDArr_L, NumberArr_L, TransferHeader_PT."Dimension Set ID") then
                Error(DimensionsAreNotValidErr, TransferHeader_PT."No.", TransferLine_PT."Line No.", DimMgt_LC.GetDimValuePostingErr());

        if TransferLine_PT."Line No." <> 0 then begin
            //from Location
            Clear(TableIDArr_L);
            Clear(NumberArr_L);
            TableIDArr_L[1] := Database::Item;
            NumberArr_L[1] := TransferLine_PT."Item No.";
            TableIDArr_L[2] := Database::Location;
            NumberArr_L[2] := TransferLine_PT."Transfer-from Code";
            if not DimMgt_LC.CheckDimValuePosting(TableIDArr_L, NumberArr_L, TransferLine_PT."Dimension Set ID") then
                Error(DimensionsAreNotValidErr, TransferHeader_PT."No.", TransferLine_PT."Line No.", DimMgt_LC.GetDimValuePostingErr());
            //In-Transit Code
            if TransferLine_PT."In-Transit Code" <> '' then begin
                Clear(TableIDArr_L);
                Clear(NumberArr_L);
                TableIDArr_L[1] := Database::Item;
                NumberArr_L[1] := TransferLine_PT."Item No.";
                TableIDArr_L[2] := Database::Location;
                NumberArr_L[2] := TransferLine_PT."In-Transit Code";
                if not DimMgt_LC.CheckDimValuePosting(TableIDArr_L, NumberArr_L, TransferLine_PT."BET FN Transit Dim Set ID") then
                    Error(DimensionsAreNotValidErr, TransferHeader_PT."No.", TransferLine_PT."Line No.", DimMgt_LC.GetDimValuePostingErr());
            end;
            //To Location
            Clear(TableIDArr_L);
            Clear(NumberArr_L);
            TableIDArr_L[1] := Database::Item;
            NumberArr_L[1] := TransferLine_PT."Item No.";
            TableIDArr_L[2] := Database::Location;
            NumberArr_L[2] := TransferLine_PT."Transfer-to Code";
            if not DimMgt_LC.CheckDimValuePosting(TableIDArr_L, NumberArr_L, TransferLine_PT."BET FN New Dim Set ID") then
                Error(DimensionsAreNotValidErr, TransferHeader_PT."No.", TransferLine_PT."Line No.", DimMgt_LC.GetDimValuePostingErr());
        end;
        IsHandled_P := true;
    end;
}

