/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079433 "BET FN WMS Mgt Functions"
{
    // beterna CLI 21.03.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD7302 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt
    // beterna KWE 20.08.2019 "DeleteWhseActivRequest_FN", "OnBeforeInsert_FN", "OnBeforeDeleteRelatedWhseActivLines_FN" aus TAB5766 ausgelagert

    // [pmde]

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
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 21.03.19
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Warehouse Employee" then
            IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure LocationIsAllowed_FN(var LocationIsAllowed_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 15.05.19
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Warehouse Employee" then
            LocationIsAllowed_P := true;
    end;

    [Scope('OnPrem')]
    procedure DeleteWhseActivRequest_FN(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        WarehouseActivityRequest_LT: Record "BET FN Warehouse Activity Rqst";
        MDEMultiPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB5766 "Warehouse Activity Header" DeleteWhseActivHeader().
        // Fashion BEDAV FL 18.03.16...
        WarehouseActivityRequest_LT.Reset();
        WarehouseActivityRequest_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityRequest_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        WarehouseActivityRequest_LT.DeleteAll();

        // [pmde]
        MDEMultiPickWhseMgt_LC.DeletePickingCarriage(WarehouseActivityHeader_PT); // beterna SFI 24.04.20
    end;

    [Scope('OnPrem')]
    procedure FillCreatedFields(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB5766 "Warehouse Activity Header" OnInsert().
        WarehouseActivityHeader_PT."BET FN Created Date" := WorkDate();
        WarehouseActivityHeader_PT."BET FN Created Time" := Time();
        WarehouseActivityHeader_PT."BET FN Created By User" := UserId();
    end;
}

