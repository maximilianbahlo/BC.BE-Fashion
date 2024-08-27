/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079409 "BET FN Dimension Mgt Funcs"
{


    /// <summary>
    /// SetupObjectNoList_FN.
    /// </summary>
    /// <param name="TempAllObjWithCaption_PTT">Temporary VAR Record AllObjWithCaption.</param>
    procedure SetupObjectNoList_FN(var TempAllObjWithCaption_PTT: Record AllObjWithCaption temporary)
    var
        DimensionManagement_LC: Codeunit DimensionManagement;
    begin
        // beterna USC 07.02.2018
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
        // beterna CLI 28.06.2019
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

    [Obsolete('#27354 Pending removal - Replaced by procedure OnAfterInitDefaultDimensionSources_FN() in codeunit Item Journal Line Functions', '22.5')]
    procedure CreateItemJnlLineDim(var ItemJournalLine_PT: Record "Item Journal Line"; CallingFieldNo_P: Integer; var TableID_P: array[10] of Integer; var No_P: array[10] of Code[20])
    begin
        // beterna SKe 12.02.2020
        // Use Location for dim-creation - replaces Type4, No4 in ItemJournalLine.CreateDim()/CreateDimWithProdOrderLine()
        case CallingFieldNo_P of
            ItemJournalLine_PT.FieldNo(ItemJournalLine_PT."No."):
                if ((ItemJournalLine_PT."No." = '') and (ItemJournalLine_PT.Type in [ItemJournalLine_PT.Type::"Work Center", ItemJournalLine_PT.Type::"Machine Center"])) or (ItemJournalLine_PT."Work Center No." <> '') then begin
                    // called from CreateDimWithProdOrderLine()
                    TableID_P[3] := Database::Location;
                    No_P[3] := ItemJournalLine_PT."Location Code";
                end else begin
                    // called from CreateDim()
                    TableID_P[4] := Database::Location;
                    No_P[4] := ItemJournalLine_PT."Location Code";
                end;
            ItemJournalLine_PT.FieldNo(ItemJournalLine_PT."Item No."), ItemJournalLine_PT.FieldNo(ItemJournalLine_PT."Salespers./Purch. Code"):
                begin
                    // called from CreateDim()
                    TableID_P[4] := Database::Location;
                    No_P[4] := ItemJournalLine_PT."Location Code";
                end;
        end;
    end;

    [Obsolete('#27354 Pending removal - Replaced by procedure OnAfterInitDefaultDimensionSources_FN() in codeunit Purchase Line Functions', '22.5')]
    procedure CreatePurchaseLineDim(var PurchLine_PT: Record "Purchase Line"; CallingFieldNo_P: Integer; var TableID_P: array[10] of Integer; var No_P: array[10] of Code[20])
    begin
        // beterna SKe 12.02.2020
        // Use Location for dim-creation - replaces Type5, No5 in PurchLine.CreateDim()
        TableID_P[5] := Database::Location;
        No_P[5] := PurchLine_PT."Location Code";

    end;

    /// <summary>
    /// CreatePurchaseLineDimForLocation.
    /// </summary>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    [Obsolete('#27354 Pending removal - procedure will be deleted in future updates', '22.5')]
    procedure CreatePurchaseLineDimForLocation(var PurchLine_PT: Record "Purchase Line")
    var
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // beterna SKe 12.02.2020
        // Create DIM from Location
        DimensionManagement.AddDimSource(DimSource, DimensionManagement.PurchLineTypeToTableID(PurchLine_PT.Type), PurchLine_PT."No.", true);
        DimensionManagement.AddDimSource(DimSource, Database::Job, PurchLine_PT."Job No.");
        DimensionManagement.AddDimSource(DimSource, Database::"Responsibility Center", PurchLine_PT."Responsibility Center");
        DimensionManagement.AddDimSource(DimSource, Database::"Work Center", PurchLine_PT."Work Center No.");
        PurchLine_PT.CreateDim(DimSource);
    end;

    [Obsolete('#27354 Pending removal - Replaced by procedure OnAfterInitDefaultDimensionSources_FN() in codeunit Transfer Line Functions', '22.5')]
    procedure CreateTransferLineDim(var TransferLine_PT: Record "Transfer Line"; FieldNo_P: Integer; var TableID_P: array[10] of Integer; var No_P: array[10] of Code[20])
    begin
        // beterna SKe 12.02.2020
        // Use Location for dim-creation - replaces Type2, No2 in .CreateDim()
        TableID_P[2] := Database::Location;
        No_P[2] := TransferLine_PT."Transfer-from Code";

    end;


}

