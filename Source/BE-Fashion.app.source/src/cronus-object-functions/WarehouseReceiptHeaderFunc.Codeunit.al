codeunit 5138716 "Warehouse Receipt Header Func."
{
    // beterna CLI 31.07.19 Objekt angelegt, Code-isolierung: FN-Funktionen aus TAB7316 "Warehouse Receipt Header" ausgelagert:
    //                                             - CheckIfLinesExists_FN
    // beterna KWE 27.08.2019 - "OnBeforeDelete_FN", "OnAfterValidateLocationCode_FN" aus TAB7316 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckIfLinesExists_FN(WhsRecHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        ModifyNotAllowedErr: Label 'Modify not allowed, lines existing.';
    begin
        // beterna CLI 31.07.19 aus TAB7316 Warehouse Receipt Header
        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsRecHeader_PT."No.");
        if not WhsRecLine_LT.IsEmpty() then
            Error(ModifyNotAllowedErr);
    end;

    local procedure GetLocation(var Location_PT: Record Location; LocationCode_P: Code[10])
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7316 "Warehouse Receipt Header" GetLocation()

        if LocationCode_P = '' then
            Location_PT.GetLocationSetup(LocationCode_P, Location_PT)
        else
            if Location_PT.Code <> LocationCode_P then
                Location_PT.Get(LocationCode_P);
    end;

    [Scope('OnPrem')]
    procedure OnBeforeDelete_FN(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        INDESADVHeader_LT: Record "IN DESADV Header";
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7316 "Warehouse Receipt Header" OnDelete().

        with WarehouseReceiptHeader_PT do
            // Fashion BEDAV CZ 09.03.16 ...
            if "Source Type" = Database::"IN DESADV Header" then //BEDAV BL 27.05.2016 //statt: IF "Created from IN DESADV" THEN BEGIN
                if INDESADVHeader_LT.Get("Source No.") then begin //BEDAV BL 27.05.2016 statt: GET("IN DESADV No.")
                    INDESADVHeader_LT."Document created" := false;
                    INDESADVHeader_LT."Document No." := '';
                    INDESADVHeader_LT."Document Creation Date" := 0D;
                    INDESADVHeader_LT.Modify();
                end;
        // ...Fashion BEDAV CZ 09.03.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateLocationCode_FN(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var xWarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; CurrFieldNo_P: Integer)
    var
        Location_LT: Record Location;
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7316 "Warehouse Receipt Header" Location Code - OnValidate().

        with WarehouseReceiptHeader_PT do begin
            GetLocation(Location_LT, "Location Code");

            if Location_LT."Advice Default Target Location" <> '' then
                "Create Advice" := true;
        end;
    end;
}

