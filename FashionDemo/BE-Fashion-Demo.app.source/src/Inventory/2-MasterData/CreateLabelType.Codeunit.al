namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
codeunit 5594421 "Create Label Type"
{
    Access = Internal;
    Permissions = tabledata "BET FN Label Type" = RIMD;

    var
        BETFNLabelTypeGlobal: Record "BET FN Label Type";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateLabelTypeHangingBig();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateLabelTypeHangingSmall();
        CreateLabelTypeStickOnSmall();
    end;

    procedure CreateLabelTypeHangingBig(): Code[10]
    begin
        Clear(BETFNLabelTypeGlobal);
        CreateLabelType(BETFNLabelTypeGlobal, LabelMgmt.GetLabelTypeHGTok(), LabelMgmt.GetHangingBigLbl(), Enum::"BET FN Label Type Process"::"Self printing");
        exit(BETFNLabelTypeGlobal.Code);
    end;

    procedure CreateLabelTypeHangingSmall(): Code[10]
    begin
        Clear(BETFNLabelTypeGlobal);
        CreateLabelType(BETFNLabelTypeGlobal, LabelMgmt.GetLabelTypeHKTok(), LabelMgmt.GetHangingSmallLbl(), Enum::"BET FN Label Type Process"::"Self printing");
        exit(BETFNLabelTypeGlobal.Code);
    end;

    procedure CreateLabelTypeStickOnSmall(): Code[10]
    begin
        Clear(BETFNLabelTypeGlobal);
        CreateLabelType(BETFNLabelTypeGlobal, LabelMgmt.GetLabelTypeKKTok(), LabelMgmt.GetStickOnSmallLbl(), Enum::"BET FN Label Type Process"::"Self printing");
        exit(BETFNLabelTypeGlobal.Code);
    end;

    local procedure CreateLabelType(var BETFNLabelType: Record "BET FN Label Type"; LabelTypeCode: Code[10]; LabelTypeDesc: Text[30]; LabelTypeProcess: Enum "BET FN Label Type Process")
    begin
        if not BETFNLabelType.Get(LabelTypeCode) then begin
            BETFNLabelType.Init();
            BETFNLabelType.Validate(Code, LabelTypeCode);
            BETFNLabelType.Validate(Description, LabelTypeDesc);
            BETFNLabelType.Validate("Label Type Process", LabelTypeProcess);
            BETFNLabelType.Validate("Report ID", Report::"BET FN Item Label");
            BETFNLabelType.Insert(true);
        end;
    end;
}