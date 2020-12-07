/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079416 "BET FN User Mgt Functions"
{
    // beterna CLI 26.02.19 Objekt erstellt, Code-Isolierung: FN-Fkt. aus COD418 ausgelagert


    trigger OnRun()
    begin
    end;

    var
        CompanyInformation_GT: Record "Company Information";
        UserSetup_GT: Record "User Setup";
        HasGotSalesUserSetup_G: Boolean;
        SalesUserRespCenter_G: Code[10];

    [Scope('OnPrem')]
    procedure GetSalesFilter_FN(): Code[10]
    begin
        // beterna CLI 26.02.19
        exit(GetSalesFilter2_FN(UserId()));
    end;

    [Scope('OnPrem')]
    procedure GetSalesFilter2_FN(UserCode_P: Code[50]): Code[10]
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        UserLocation_L: Code[10];
    begin
        // beterna CLI 26.02.19
        if not HasGotSalesUserSetup_G then begin
            CompanyInformation_GT.Get();
            SalesUserRespCenter_G := CompanyInformation_GT."Responsibility Center";
            FashionSetup_LT.Get();
            if FashionSetup_LT."Central Warehouse Whole Sale" <> '' then
                UserLocation_L := FashionSetup_LT."Central Warehouse Whole Sale"
            else
                UserLocation_L := CompanyInformation_GT."Location Code";
            if (UserCode_P <> '') then
                if UserSetup_GT.Get(UserCode_P) then
                    if UserSetup_GT."Sales Resp. Ctr. Filter" <> '' then
                        SalesUserRespCenter_G := UserSetup_GT."Sales Resp. Ctr. Filter";
            HasGotSalesUserSetup_G := true;
        end;
        exit(SalesUserRespCenter_G);
    end;
}

