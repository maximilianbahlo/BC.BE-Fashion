/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079416 "BET FN User Mgt Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Company Information" = r,
                      tabledata "User Setup" = r;

    var
        CompanyInformation_GT: Record "Company Information";
        UserSetup_GT: Record "User Setup";
        HasGotSalesUserSetup_G: Boolean;
        SalesUserRespCenter_G: Code[10];

    /// <summary>
    /// GetSalesFilter_FN.
    /// </summary>
    /// <returns>Return value of type Code[10].</returns>
    procedure GetSalesFilter_FN(): Code[10]
    begin
        exit(GetSalesFilter2_FN(CopyStr(UserId(), 1, 50)));
    end;

    /// <summary>
    /// GetSalesFilter2_FN.
    /// </summary>
    /// <param name="UserCode_P">Code[50].</param>
    /// <returns>Return value of type Code[10].</returns>
    procedure GetSalesFilter2_FN(UserCode_P: Code[50]): Code[10]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        if not HasGotSalesUserSetup_G then begin
            CompanyInformation_GT.Get();
            SalesUserRespCenter_G := CompanyInformation_GT."Responsibility Center";
            FashionSetup_LT.Get();
            if (UserCode_P <> '') then
                if UserSetup_GT.Get(UserCode_P) then
                    if UserSetup_GT."Sales Resp. Ctr. Filter" <> '' then
                        SalesUserRespCenter_G := UserSetup_GT."Sales Resp. Ctr. Filter";
            HasGotSalesUserSetup_G := true;
        end;
        exit(SalesUserRespCenter_G);
    end;
}

