namespace BeTerna.Fashion.Demo.Core;

using Microsoft.Foundation.Company;

codeunit 5240897 "Company Setup"
{
    Access = Internal;
    Permissions =
        tabledata "Company Information" = RIMD,
        tabledata "BET FN Fashion Setup" = RM;

    var
        CompanyInformation: Record "Company Information";
        FashionSetup: Record "BET FN Fashion Setup";

    trigger OnRun()
    begin
        SetDemoCompanyFlag();
        SetTestDataBaseOnFashionSetup();
        SetSeasonColoursOnFashionSetup();
    end;

    local procedure SetDemoCompanyFlag()
    begin
        if CompanyInformation.Get() then begin
            CompanyInformation.Validate("Demo Company", true);
            CompanyInformation.Modify(true);
        end;
    end;

    local procedure SetTestDataBaseOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Test Database", true);
            FashionSetup.Modify(true);
        end;
    end;

    local procedure SetSeasonColoursOnFashionSetup()
    begin
        if FashionSetup.Get() then begin
            FashionSetup.Validate("Use Colour Seasons", true);
            FashionSetup.Modify(true);
        end;
    end;
}