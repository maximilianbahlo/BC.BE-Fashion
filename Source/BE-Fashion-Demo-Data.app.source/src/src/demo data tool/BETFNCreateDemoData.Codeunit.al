codeunit 50500 "BET FN Create Demo Data"
{
    trigger OnRun()
    var
        PreRunLanguage: Integer;
    begin
        StartTime := Time();

        if DemoDataSetup.FindSet() then
            repeat
                DemoDataSetup.Get();
                PreRunLanguage := GlobalLanguage();
                if DemoDataSetup."Data Language ID" <> PreRunLanguage then
                    GlobalLanguage(DemoDataSetup."Data Language ID");
            until DemoDataSetup.Next() = 0;


        WorkDate := WorkDate();

        case DemoDataSetup."Data Type" of
            DemoDataSetup."Data Type"::Standard:
                begin
                    Codeunit.Run(Codeunit::"BET FN Demo Create Data 2");
                end;
        end;

        if GlobalLanguage() <> PreRunLanguage then
            GlobalLanguage(PreRunLanguage);

        Message(StrSubstNo(DemoDataCreatedMsg, (Time() - StartTime) / 1000));
    end;

    var
        DemoDataSetup: Record "BET FN Demo Data Setup";
        StartTime: Time;
        DemoDataCreatedMsg: Label 'The Demonstration Data was successfully created.\Elapsed time: %1s', Comment = '%1 = seconds';
}