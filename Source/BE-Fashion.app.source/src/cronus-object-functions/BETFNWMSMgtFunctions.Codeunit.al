/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079433 "BET FN WMS Mgt Functions"
{
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";


    /// <summary>
    /// SetIsHandled_FN.
    /// </summary>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure SetIsHandled_FN(var IsHandled_P: Boolean)
    begin
        // beterna CLI 21.03.19
        IsHandled_P := true;
    end;

    /// <summary>
    /// CheckWhseEmployee_FN.
    /// </summary>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#34646 Pending removal - Field "Check Warehouse Employee" will be removed ', '25.1')]
    procedure CheckWhseEmployee_FN(var IsHandled_P: Boolean): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 21.03.19
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Warehouse Employee" then
            IsHandled_P := true;
    end;

    /// <summary>
    /// LocationIsAllowed_FN.
    /// </summary>
    /// <param name="LocationIsAllowed_P">VAR Boolean.</param>
    [Obsolete('#34646 Pending removal - Field "Check Warehouse Employee" will be removed ', '25.1')]
    procedure LocationIsAllowed_FN(var LocationIsAllowed_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 15.05.19
        FashionSetup_LT.Get();
        if not FashionSetup_LT."Check Warehouse Employee" then
            LocationIsAllowed_P := true;
    end;

    /// <summary>
    /// DeleteWhseActivRequest_FN.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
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

    /// <summary>
    /// FillCreatedFields.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
    [Obsolete('#15009 Pending removal - fields will be replaced with System fields', '22.4')]
    procedure FillCreatedFields(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB5766 "Warehouse Activity Header" OnInsert().
        WarehouseActivityHeader_PT."BET FN Created Date" := WorkDate();
        WarehouseActivityHeader_PT."BET FN Created Time" := Time();
        WarehouseActivityHeader_PT."BET FN Created By User" := BETFNHelpersGeneral.ReturnUserId();
    end;

    /// <summary>
    /// GetLocationFilterFromWhseEmployee_FN.
    /// </summary>
    /// <param name="User_P">Code[50].</param>
    /// <returns>Return variable LocaFilters_RP of type Text.</returns>
    procedure GetLocationFilterFromWhseEmployee_FN(User_P: Code[50]) LocaFilters_RP: Text
    var
        WarehouseEmployee_LT: Record "Warehouse Employee";
    begin
        // beterna FD 28.10.2021
        WarehouseEmployee_LT.Reset();
        WarehouseEmployee_LT.SetRange("User ID", User_P);
        if WarehouseEmployee_LT.Find('-') then
            repeat
                if LocaFilters_RP = '' then
                    LocaFilters_RP := WarehouseEmployee_LT."Location Code"
                else
                    LocaFilters_RP += '|' + WarehouseEmployee_LT."Location Code";
            until WarehouseEmployee_LT.Next() = 0;

        exit(LocaFilters_RP);
    end;
}

