#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable AA0247

codeunit 5594438 "BET FD Create Demo Data"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    var
        PreRunLanguage: Integer;
    begin
        StartTime := Time();

        if BETFDDemoDataSetup.FindSet() then
            repeat
                BETFDDemoDataSetup.Get();
                PreRunLanguage := GlobalLanguage();
                if BETFDDemoDataSetup."Data Language ID" <> PreRunLanguage then
                    GlobalLanguage(BETFDDemoDataSetup."Data Language ID");
            until BETFDDemoDataSetup.Next() = 0;


        WorkDate := WorkDate();

        case BETFDDemoDataSetup."Data Type" of
            BETFDDemoDataSetup."Data Type"::Standard:
                Codeunit.Run(Codeunit::"BET FD Data Creation");
        end;

        if GlobalLanguage() <> PreRunLanguage then
            GlobalLanguage(PreRunLanguage);

        SetDemoCompanyFlag();

        Message(StrSubstNo(DemoDataCreatedMsg, (Time() - StartTime) / 1000));
    end;

    procedure OpenFashionSetup(ReceivedErr: ErrorInfo)
    var
        BETFNFashionSetupPage: Page "BET FN Fashion Setup";
    begin
        BETFNFashionSetupPage.Run();
    end;

    local procedure SetDemoCompanyFlag()
    var
        CompanyInformation: Record "Company Information";
    begin
        // CompanyInformation.LockTable();
        CompanyInformation.Get();
        CompanyInformation."Demo Company" := true;
        CompanyInformation.Modify(true);
    end;

    var
        BETFDDemoDataSetup: Record "BET FD Demo Data Setup";
        StartTime: Time;
        DemoDataCreatedMsg: Label 'The Demonstration Data was successfully created.\Elapsed time: %1s', Comment = '%1 = seconds';
}