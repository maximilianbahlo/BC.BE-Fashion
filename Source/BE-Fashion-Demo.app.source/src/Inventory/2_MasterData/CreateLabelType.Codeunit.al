namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
codeunit 5594421 "Create Label Type"
{
    Access = Internal;
    Permissions = tabledata "BET FN Label Type" = RIMD;

    var
        BETFNLabelTypeGlobal: Record "BET FN Label Type";
        LabelMgmt: Codeunit "Inventory Label Mgmt";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateLabelTypeHangingBig();
        CreateLabelTypeHangingSmall();
        CreateLabelTypeStickOnSmall();
    end;

    procedure CreateLabelTypeHangingBig(): Code[10]
    begin
        Clear(BETFNLabelTypeGlobal);
        CreateLabelType(BETFNLabelTypeGlobal, LabelMgmt.GetLabelTypeHGTok(), LabelMgmt.GetHangingBigLbl(), 0);
        exit(BETFNLabelTypeGlobal.Code);
    end;

    procedure CreateLabelTypeHangingSmall(): Code[10]
    begin
        Clear(BETFNLabelTypeGlobal);
        CreateLabelType(BETFNLabelTypeGlobal, LabelMgmt.GetLabelTypeHKTok(), LabelMgmt.GetHangingSmallLbl(), 0);
        exit(BETFNLabelTypeGlobal.Code);
    end;

    procedure CreateLabelTypeStickOnSmall(): Code[10]
    begin
        Clear(BETFNLabelTypeGlobal);
        CreateLabelType(BETFNLabelTypeGlobal, LabelMgmt.GetLabelTypeKKTok(), LabelMgmt.GetStickOnSmallLbl(), 0);
        exit(BETFNLabelTypeGlobal.Code);
    end;

    local procedure CreateLabelType(var BETFNLabelType: Record "BET FN Label Type"; LabelTypeCode: Code[10]; LabelTypeDesc: Text[30]; LabelTypeProcess: Integer)
    begin
        if not BETFNLabelType.Get(LabelTypeCode) then begin
            BETFNLabelType.Init();
            BETFNLabelType.Validate(Code, LabelTypeCode);
            BETFNLabelType.Validate(Description, LabelTypeDesc);
            BETFNLabelType."Label Type Process" := Enum::"BET FN Label Type Process".FromInteger(LabelTypeProcess);
            BETFNLabelType."Report ID" := Report::"BET FN Item Label";
            BETFNLabelType.Insert(true);
        end;
    end;
}