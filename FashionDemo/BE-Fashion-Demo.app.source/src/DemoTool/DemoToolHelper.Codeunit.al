namespace BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.DemoTool;
using System.Globalization;
codeunit 5241215 "Demo Tool Helper"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions =
        tabledata "Fashion Demo Data Setup" = r;


    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
        GotFashionDemoDataSetup: Boolean;
        GermanLanguageId: Integer;

    local procedure InitializeConstants()
    begin
        if GermanLanguageId = 0 then
            GermanLanguageId := 1031; // German (Germany) Language ID
    end;

    procedure GetFashionDemoDataSetup(): Record "Fashion Demo Data Setup"
    begin
        if GotFashionDemoDataSetup then
            exit(FashionDemoDataSetup);

        if FashionDemoDataSetup.Get() then begin
            GotFashionDemoDataSetup := true;
            exit(FashionDemoDataSetup);
        end
    end;

    procedure GetDataCreationType(): Enum "Data Creation Type"
    begin
        GetFashionDemoDataSetup();
        exit(FashionDemoDataSetup."Data Creation Type")
    end;

    procedure IsDataCreationTypeMinimal(): Boolean
    var
        DataCreationType: Enum "Data Creation Type";
    begin
        DataCreationType := GetDataCreationType();

        // Legacy setup records can contain blank; interpret this as Minimal.
        exit
            (DataCreationType = Enum::"Data Creation Type"::Minimal)
    end;

    procedure GetDemoICRole(): Enum "Demo IC Role"
    begin
        GetFashionDemoDataSetup();
        exit(FashionDemoDataSetup."Demo IC Role");
    end;

    // Empty for the first company of an IC pair; the partner company links itself when it is created.
    procedure GetICPartnerCompanyName(): Text[30]
    begin
        GetFashionDemoDataSetup();
        exit(FashionDemoDataSetup."IC Partner Company Name");
    end;
    
    procedure GetFashionDemoLocationCodes() LocationCodes: List of [Code[10]]
    var
        LabelMgmt: Codeunit "Inventory General Label Mgmt";

    begin
        // Uses the code tokens instead of the "Create Fashion Location" procedures, as those insert locations and
        // this function is called from Location.OnBeforeInsert.
        LocationCodes.Add(LabelMgmt.GetLoc01Tok());
        LocationCodes.Add(LabelMgmt.GetLoc01ATok());
        LocationCodes.Add(LabelMgmt.GetLoc02Tok());
        LocationCodes.Add(LabelMgmt.GetLoc03Tok());
        LocationCodes.Add(LabelMgmt.GetLoc03ATok());
        LocationCodes.Add(LabelMgmt.GetLoc04Tok());
        LocationCodes.Add(LabelMgmt.GetLoc04ATok());
        LocationCodes.Add(LabelMgmt.GetLoc05Tok());
        LocationCodes.Add(LabelMgmt.GetLoc06Tok());
        LocationCodes.Add(LabelMgmt.GetLocQSTok());
        LocationCodes.Add(LabelMgmt.GetLoc99Tok());
        LocationCodes.Add(LabelMgmt.GetLoc101Tok());
        LocationCodes.Add(LabelMgmt.GetLoc102Tok());
        LocationCodes.Add(LabelMgmt.GetLoc103Tok());
        LocationCodes.Add(LabelMgmt.GetLoc104Tok());
        LocationCodes.Add(LabelMgmt.GetLoc105Tok());
        LocationCodes.Add(LabelMgmt.GetLoc106Tok());
        LocationCodes.Add(LabelMgmt.GetLoc107Tok());
        LocationCodes.Add(LabelMgmt.GetLoc108Tok());
        LocationCodes.Add(LabelMgmt.GetLoc109Tok());
        LocationCodes.Add(LabelMgmt.GetLoc110Tok());
        LocationCodes.Add(LabelMgmt.GetLoc111Tok());
        LocationCodes.Add(LabelMgmt.GetLoc112Tok());
        LocationCodes.Add(LabelMgmt.GetLoc950Tok());
        LocationCodes.Add(LabelMgmt.GetLoc999Tok());
    end;

    procedure ValidateGlobalLanguage()
    var
        WindowsLanguage: Record "Windows Language";
        DemoDataSetup: Record "Fashion Demo Data Setup";
        LanguageNotSupportedErr: Label 'The demo data can only be created with German (Germany) as the global language. Current language: %1. Please change the global language to German (Germany) and try again.', Comment = '%1 = Current Language Name';
        CurrentLanguageId: Integer;
    begin
        DemoDataSetup.SetLoadFields("Enforce German Language");
        if DemoDataSetup.Get() then
            if not DemoDataSetup."Enforce German Language" then
                exit;

        InitializeConstants();
        CurrentLanguageId := GlobalLanguage();

        if CurrentLanguageId <> GermanLanguageId then begin
            WindowsLanguage.SetLoadFields("Name");
            if WindowsLanguage.Get(CurrentLanguageId) then
                Error(LanguageNotSupportedErr, WindowsLanguage.Name)
            else
                Error(LanguageNotSupportedErr, Format(CurrentLanguageId));
        end;
    end;
}