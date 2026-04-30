namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
codeunit 5594414 "Create Division"
{
    Access = Internal;
    Permissions = tabledata "BET FN Fashion Setup" = rm,
                  tabledata "BET FN Division" = rid;

    var
        BETFNDivisionGlobal: Record "BET FN Division";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        TokModule: Codeunit "Inventory Label Tok";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateApparelDivision();
        CreateShoesDivision();
        CreateAccessoriesDivision();
        CreateHardwareDivision();
        CreateAssortmentsDivision();
        CreateIngredientsDivision();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    procedure CreateApparelDivision(): Code[10]
    begin
        Clear(BETFNDivisionGlobal);
        CreateDivision(BETFNDivisionGlobal, TokModule.GetDivisionCode1Tok(), LabelMgmt.GetApparelLbl());
        exit(BETFNDivisionGlobal.Code);
    end;

    procedure CreateShoesDivision(): Code[10]
    begin
        Clear(BETFNDivisionGlobal);
        CreateDivision(BETFNDivisionGlobal, TokModule.GetDivisionCode2Tok(), LabelMgmt.GetShoesLbl());
        exit(BETFNDivisionGlobal.Code);
    end;

    procedure CreateAccessoriesDivision(): Code[10]
    begin
        Clear(BETFNDivisionGlobal);
        CreateDivision(BETFNDivisionGlobal, TokModule.GetDivisionCode3Tok(), LabelMgmt.GetAccessoriesLbl());
        exit(BETFNDivisionGlobal.Code);
    end;

    procedure CreateHardwareDivision(): Code[10]
    begin
        Clear(BETFNDivisionGlobal);
        CreateDivision(BETFNDivisionGlobal, TokModule.GetDivisionCode4Tok(), LabelMgmt.GetHardwareLbl());
        exit(BETFNDivisionGlobal.Code);
    end;

    procedure CreateAssortmentsDivision(): Code[10]
    begin
        Clear(BETFNDivisionGlobal);
        CreateDivision(BETFNDivisionGlobal, TokModule.GetDivisionCode6Tok(), LabelMgmt.GetAssortmentsLbl());
        exit(BETFNDivisionGlobal.Code);
    end;

    procedure CreateIngredientsDivision(): Code[10]
    begin
        Clear(BETFNDivisionGlobal);
        CreateDivision(BETFNDivisionGlobal, TokModule.GetDivisionCode9Tok(), LabelMgmt.GetIngredientsLbl());
        exit(BETFNDivisionGlobal.Code);
    end;

    local procedure CreateDivision(var BETFNDivision: Record "BET FN Division"; DivisionCode: Code[10]; DivisionDescription: Text[30])
    begin
        if not BETFNDivision.Get(DivisionCode) then begin
            BETFNDivision.Init();
            BETFNDivision.Validate(Code, DivisionCode);
            BETFNDivision.Validate(Description, DivisionDescription);
            BETFNDivision.Insert(true);
        end;
    end;
}
