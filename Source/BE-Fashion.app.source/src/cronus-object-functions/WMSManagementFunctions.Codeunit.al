codeunit 5079433 "WMS Management Functions"
{
    // beterna CLI 21.03.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD7302 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    // beterna KWE 20.08.2019 "DeleteWhseActivRequest_FN", "OnBeforeInsert_FN", "OnBeforeDeleteRelatedWhseActivLines_FN" aus TAB5766 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetIsHandled_FN(var IsHandled_P: Boolean)
    begin
        // beterna CLI 21.03.19
        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CheckWhseEmployee_FN(var IsHandled_P: Boolean): Boolean
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna CLI 21.03.19
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Warehouse Employee" then
            IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure LocationIsAllowed_FN(var LocationIsAllowed_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna CLI 15.05.19
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Warehouse Employee" then
            LocationIsAllowed_P := true;
    end;

    [Scope('OnPrem')]
    procedure RunAdviceLinesLookup_FN(SourceType_P: Integer; SourceSubType_P: Option; SourceNo_P: Code[20]; SourceLineNo_P: Integer; SourceSubLineNo_P: Integer)
    var
        AdviceLine_LT: Record "Advice Line";
        AdviceLinesLookup_LP: Page "Advice Lines";
    begin
        // beterna CLI 15.05.19
        case SourceType_P of
            Database::"Advice Line":
                begin
                    AdviceLine_LT.Reset();
                    AdviceLine_LT.SetRange("Document No.", SourceNo_P);
                    AdviceLine_LT.SetRange("Line No.", SourceLineNo_P);
                    AdviceLinesLookup_LP.SetTableView(AdviceLine_LT);
                    AdviceLinesLookup_LP.RunModal();
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteWhseActivRequest_FN(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        WarehouseActivityRequest_LT: Record "Warehouse Activity Request";
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB5766 "Warehouse Activity Header" DeleteWhseActivHeader().
        with WarehouseActivityHeader_PT do begin
            // Fashion BEDAV FL 18.03.16...
            WarehouseActivityRequest_LT.Reset();
            WarehouseActivityRequest_LT.SetRange("Activity Type", Type);
            WarehouseActivityRequest_LT.SetRange("No.", "No.");
            WarehouseActivityRequest_LT.DeleteAll();
            // ...Fashion BEDAV FL 18.03.16
        end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeInsert_FN(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB5766 "Warehouse Activity Header" OnInsert().
        with WarehouseActivityHeader_PT do begin
            "Created Date" := WorkDate();
            "Created Time" := Time();
            "Created by user" := UserId();
        end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeDeleteRelatedWhseActivLines_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; CalledFromHeader_P: Boolean)
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB5766 "Warehouse Activity Header" DeleteWhseActivHeader().

        with WarehouseActivityLine_PT do begin
            WarehouseActivityHeader_LT.Get("Activity Type", "No.");
            // Fashion WHS...
            // beterna CLI 09.08.19...
            // SetDontShowDeleteMessage_FN(TRUE);
            // WhseActivLine2.SetDontShowMessage_FN(DontShowDeleteMessage_G);
            WarehouseActivityHeader_LT."Do not show Delete Message" := true;
            Modify();
            // ...beterna CLI 09.08.19
            // ...Fashion WHS
        end;
    end;
}

