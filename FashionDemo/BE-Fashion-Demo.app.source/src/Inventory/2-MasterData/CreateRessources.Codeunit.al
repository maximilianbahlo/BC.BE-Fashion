namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Projects.Resources.Resource;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240924 "Create Ressources"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = RM,
        tabledata Resource = RIM;

    var
        ResourceGlobal: Record Resource;
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        UnitOfMeasureModule: Codeunit "Create Unit of Measure Codes";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateFreightResource();
    end;

    procedure CreateFreightResource(): Code[20]
    begin
        Clear(ResourceGlobal);
        CreateResource(ResourceGlobal, LabelMgmt.GetResourceFreightTok(), LabelMgmt.GetFreightLbl(), ResourceGlobal.Type::Person, UnitOfMeasureModule.CreatePieceUnitOfMeasure(), 0, LabelMgmt.GetHandelLbl(), LabelMgmt.GetVAT19Tok());
        exit(ResourceGlobal."No.");
    end;

    local procedure CreateResource(var Resource: Record Resource; No: Code[20]; Name: Text[100]; Type: Enum "Resource Type"; BaseUnitOfMeasure: Code[10];
                                                                                                           PriceProfitCalculation: Integer;
                                                                                                           GenProdPostingGroup: Code[20];
                                                                                                                                                                                                           VATProductPostingGroup: Code[20])
    begin
        if not Resource.Get(No) then begin
            Resource.Init();
            Resource.Validate("No.", No);
            Resource.Insert(true);
            Resource.Validate("Name", Name);
            Resource.Validate(Type, Type);
            Resource.Validate("Base Unit of Measure", BaseUnitOfMeasure);
            Resource.Validate("Price/Profit Calculation", PriceProfitCalculation);
            Resource.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
            Resource.Validate("VAT Prod. Posting Group", VATProductPostingGroup);
            Resource.Modify(true);
        end;
    end;
}