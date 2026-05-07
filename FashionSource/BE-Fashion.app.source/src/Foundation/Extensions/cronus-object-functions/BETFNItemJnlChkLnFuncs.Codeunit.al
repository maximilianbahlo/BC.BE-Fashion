/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079435 "BET FN Item Jnl Chk Ln Funcs"
{
    Access = Public;

    /// <summary>
    /// Fashion Prüfungen ausführen.
    /// </summary>
    /// <param name="ItemJnlLine_PT"></param>
    procedure CallFashionCheckMgt(var ItemJnlLine_PT: Record "Item Journal Line")
    begin
        if not ItemJnlLine_PT.EmptyLine() then
            if (ItemJnlLine_PT."Value Entry Type" <> ItemJnlLine_PT."Value Entry Type"::Revaluation) then
                // Revaluation = Neubewertung (des EK)
                Codeunit.Run(Codeunit::"BET FN Fashion Check Mgt", ItemJnlLine_PT);
    end;

    /// <summary>
    /// Fashion Dimensionsprüfung. Ersetzt CheckDimensions() in CU 22.
    /// </summary>
    /// <param name="ItemJnlLine"></param>
    /// <param name="CalledFromAdjustment"></param>
    /// <param name="IsHandled_P">true</param>
    procedure CheckDimensions_FN(ItemJnlLine: Record "Item Journal Line"; CalledFromAdjustment: Boolean; var IsHandled_P: Boolean)
    var
        DimMgt: Codeunit DimensionManagement;
        No: array[10] of Code[20];
        TableID: array[10] of Integer;
        DimCausedErr: Label 'A dimension used in item journal line %1, %2, %3 has caused an error. %4.', Comment = '%1 = Journal Template Name; %2 = Journal Batch Name; %3 = Line No.; %4';
        DimCombBlockedErr: Label 'The combination of dimensions used in item journal line %1, %2, %3 is blocked. %4.', Comment = '%1 = Journal Template Name; %2 = Journal Batch Name; %3 = Line No.; %4';
        DimMgtErr: ErrorInfo;
    begin
        IsHandled_P := true;

        if not ItemJnlLine.IsValueEntryForDeletedItem() and not ItemJnlLine.Correction and not CalledFromAdjustment then begin
            if not DimMgt.CheckDimIDComb(ItemJnlLine."Dimension Set ID") then
                Error(DimCombBlockedErr, ItemJnlLine."Journal Template Name", ItemJnlLine."Journal Batch Name", ItemJnlLine."Line No.", DimMgt.GetDimCombErr());
            if ItemJnlLine."Item Charge No." = '' then begin
                TableID[1] := Database::Item;
                No[1] := ItemJnlLine."Item No.";
            end else begin
                TableID[1] := Database::"Item Charge";
                No[1] := ItemJnlLine."Item Charge No.";
            end;
            TableID[2] := Database::"Salesperson/Purchaser";
            No[2] := ItemJnlLine."Salespers./Purch. Code";
            TableID[3] := Database::"Work Center";
            No[3] := ItemJnlLine."Work Center No.";
            TableID[4] := Database::Location;
            No[4] := ItemJnlLine."Location Code";
            if not DimMgt.CheckDimValuePosting(TableID, No, ItemJnlLine."Dimension Set ID") then begin
                if ItemJnlLine."Line No." <> 0 then
                    Error(DimCausedErr, ItemJnlLine."Journal Template Name", ItemJnlLine."Journal Batch Name", ItemJnlLine."Line No.", DimMgt.GetDimValuePostingErr());
                DimMgtErr.Message := DimMgt.GetDimValuePostingErr();
                Error(DimMgtErr);
            end;
            if (ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::Transfer) and (ItemJnlLine."Value Entry Type" <> ItemJnlLine."Value Entry Type"::Revaluation) then begin
                if not DimMgt.CheckDimIDComb(ItemJnlLine."New Dimension Set ID") then begin
                    if ItemJnlLine."Line No." <> 0 then
                        Error(DimCausedErr, ItemJnlLine."Journal Template Name", ItemJnlLine."Journal Batch Name", ItemJnlLine."Line No.", DimMgt.GetDimValuePostingErr());
                    DimMgtErr.Message := DimMgt.GetDimValuePostingErr();
                    Error(DimMgtErr);
                end;
                Clear(TableID);
                Clear(No);
                TableID[1] := Database::Item;
                No[1] := ItemJnlLine."Item No.";
                TableID[2] := Database::"Salesperson/Purchaser";
                No[2] := ItemJnlLine."Salespers./Purch. Code";
                TableID[3] := Database::"Work Center";
                No[3] := ItemJnlLine."Work Center No.";
                TableID[4] := Database::Location;
                No[4] := ItemJnlLine."New Location Code";
                if not DimMgt.CheckDimValuePosting(TableID, No, ItemJnlLine."New Dimension Set ID") then begin
                    if ItemJnlLine."Line No." <> 0 then
                        Error(DimCausedErr, ItemJnlLine."Journal Template Name", ItemJnlLine."Journal Batch Name", ItemJnlLine."Line No.", DimMgt.GetDimValuePostingErr());
                    DimMgtErr.Message := DimMgt.GetDimValuePostingErr();
                    Error(DimMgtErr);
                end;
            end;
        end;
    end;
}

