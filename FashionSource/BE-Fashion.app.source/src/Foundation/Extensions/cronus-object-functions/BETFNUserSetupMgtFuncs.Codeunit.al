/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138670 "BET FN User Setup Mgt Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "User Setup" = r;

    /// <summary>
    /// CheckUserLocationCentralWhseWholeSale_FN.
    /// </summary>
    /// <param name="UserCode_P">Code[50].</param>
    /// <param name="UserLocation_P">VAR Code[10].</param>
    /// <param name="SalesUserRespCenter_P">VAR Code[10].</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure CheckUserLocationCentralWhseWholeSale_FN(UserCode_P: Code[50]; var UserLocation_P: Code[10]; var SalesUserRespCenter_P: Code[10]; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        UserSetup_LT: Record "User Setup";
    begin
        if not FashionSetup_LT.Get() then
            exit;

        if not FashionSetup_LT."Centr. Whse. Def. Loc. In SO" then
            exit;

        if FashionSetup_LT."Central Warehouse Whole Sale" <> '' then begin
            UserLocation_P := FashionSetup_LT."Central Warehouse Whole Sale";
            if UserSetup_LT.Get(UserCode_P) and (UserCode_P <> '') then
                if UserSetup_LT."Sales Resp. Ctr. Filter" <> '' then
                    SalesUserRespCenter_P := UserSetup_LT."Sales Resp. Ctr. Filter";
            IsHandled_P := true;
        end;
    end;
}

