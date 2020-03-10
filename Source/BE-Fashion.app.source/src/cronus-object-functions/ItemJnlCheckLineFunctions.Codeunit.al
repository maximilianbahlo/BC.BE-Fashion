codeunit 5079435 "Item Jnl.-Check Line Functions"
{
    // beterna SKe 03.04.2019 #11588 #11587 Objekt angelegt.
    // beterna SKe 15.04.2019 CheckDimensions_FN().


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CallFashionCheckMgt(var ItemJnlLine_PT: Record "Item Journal Line")
    begin
        // beterna SKe 03.04.19 #11588 #11587
        // Fashion Prüfungen ausführen
        with ItemJnlLine_PT do
            if not EmptyLine() then
                if ("Value Entry Type" <> "Value Entry Type"::Revaluation) then  // Revaluation = Neubewertung (des EK)
                    Codeunit.Run(Codeunit::"Fashion Check Mgt.", ItemJnlLine_PT);
    end;

    [Scope('OnPrem')]
    procedure CheckDimensions_FN(ItemJnlLine: Record "Item Journal Line"; CalledFromAdjustment: Boolean; var IsHandled_P: Boolean)
    var
        DimMgt: Codeunit DimensionManagement;
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
        DimCombBlockedErr: Label 'The combination of dimensions used in item journal line %1, %2, %3 is blocked. %4.', Comment = '%1 = Journal Template Name; %2 = Journal Batch Name; %3 = Line No.';
        DimCausedErr: Label 'A dimension used in item journal line %1, %2, %3 has caused an error. %4.', Comment = '%1 = Journal Template Name; %2 = Journal Batch Name; %3 = Line No.';
    begin
        // beterna SKe 15.04.2019
        // Ersetzt CheckDimensions() in CU 22.
        // Handled
        IsHandled_P := true;

        with ItemJnlLine do
            if not IsValueEntryForDeletedItem() and not Correction and not CalledFromAdjustment then begin
                if not DimMgt.CheckDimIDComb("Dimension Set ID") then
                    Error(DimCombBlockedErr, "Journal Template Name", "Journal Batch Name", "Line No.", DimMgt.GetDimCombErr());
                if "Item Charge No." = '' then begin
                    TableID[1] := Database::Item;
                    No[1] := "Item No.";
                end else begin
                    TableID[1] := Database::"Item Charge";
                    No[1] := "Item Charge No.";
                end;
                TableID[2] := Database::"Salesperson/Purchaser";
                No[2] := "Salespers./Purch. Code";
                TableID[3] := Database::"Work Center";
                No[3] := "Work Center No.";
                TableID[4] := Database::Location;
                No[4] := "Location Code";
                if not DimMgt.CheckDimValuePosting(TableID, No, "Dimension Set ID") then begin
                    if "Line No." <> 0 then
                        Error(DimCausedErr, "Journal Template Name", "Journal Batch Name", "Line No.", DimMgt.GetDimValuePostingErr());
                    Error(DimMgt.GetDimValuePostingErr());
                end;
                if ("Entry Type" = "Entry Type"::Transfer) and ("Value Entry Type" <> "Value Entry Type"::Revaluation) then begin
                    if not DimMgt.CheckDimIDComb("New Dimension Set ID") then begin
                        if "Line No." <> 0 then
                            Error(DimCausedErr, "Journal Template Name", "Journal Batch Name", "Line No.", DimMgt.GetDimValuePostingErr());
                        Error(DimMgt.GetDimValuePostingErr());
                    end;
                    Clear(TableID);
                    Clear(No);
                    TableID[1] := Database::Item;
                    No[1] := "Item No.";
                    TableID[2] := Database::"Salesperson/Purchaser";
                    No[2] := "Salespers./Purch. Code";
                    TableID[3] := Database::"Work Center";
                    No[3] := "Work Center No.";
                    TableID[4] := Database::Location;
                    No[4] := "New Location Code";
                    if not DimMgt.CheckDimValuePosting(TableID, No, "New Dimension Set ID") then begin
                        if "Line No." <> 0 then
                            Error(DimCausedErr, "Journal Template Name", "Journal Batch Name", "Line No.", DimMgt.GetDimValuePostingErr());
                        Error(DimMgt.GetDimValuePostingErr());
                    end;
                end;
            end;
    end;
}

