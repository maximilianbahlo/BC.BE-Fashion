/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079433 "BET FN WMS Mgt Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Warehouse Activity Rqst" = rd,
                      tabledata "Warehouse Employee" = r;


    /// <summary>
    /// SetIsHandled_FN.
    /// </summary>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    [Obsolete('#48403 Pending removal - No longer needed (29.5)', '27.5')]
    procedure SetIsHandled_FN(var IsHandled_P: Boolean)
    begin
        IsHandled_P := true;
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
        // Übernommen aus TAB5766 "Warehouse Activity Header" DeleteWhseActivHeader().
        WarehouseActivityRequest_LT.Reset();
        WarehouseActivityRequest_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityRequest_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        WarehouseActivityRequest_LT.DeleteAll();

        // [pmde]
        MDEMultiPickWhseMgt_LC.DeletePickingCarriage(WarehouseActivityHeader_PT);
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

