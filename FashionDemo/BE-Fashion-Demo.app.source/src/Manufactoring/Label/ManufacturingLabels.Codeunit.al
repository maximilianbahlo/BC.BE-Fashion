namespace BeTerna.Fashion.Demo.Manufacturing;

codeunit 5399181 "Manufacturing Labels"
{
    Access = Internal;

    var
        //No series Code Tok
        KSBTok: Label 'KOMP-BEREIT', Locked = true, MaxLength = 20;
        FERTTok: Label 'FERT', Locked = true, MaxLength = 20;
        //No series Description
        ProvidingDescLbl: Label 'Providing', MaxLength = 50;
        ManufacturingDescLbl: Label 'Manufacturing', MaxLength = 50;
        ItemNotFoundErr: Label 'Item %1 was not found.', Comment = '%1 = Item No.';
        ManufacturingSetupNotFoundErr: Label 'Manufacturing Setup was not found.';
        ProductionBOMNotFoundErr: Label 'Production BOM %1 was not found.', Comment = '%1 = Production BOM No.';
        ModelHasNoVariantsErr: Label 'Model %1 has no variants. The detail production BOM can only be created for models with variants.', Comment = '%1 = Item No.';


    //No series Code Getter
    procedure GetKSBTok(): Code[20]
    begin
        exit(KSBTok);
    end;

    procedure GetFERTTok(): Code[20]
    begin
        exit(FERTTok);
    end;


    //No series Description Getter
    procedure GetProvidingLbl(): Text[50]
    begin
        exit(ProvidingDescLbl);
    end;

    procedure GetManufacturingLbl(): Text[50]
    begin
        exit(ManufacturingDescLbl);
    end;

    procedure ErrorItemNotFound(ItemNo: Code[20])
    begin
        Error(ItemNotFoundErr, ItemNo);
    end;

    procedure ErrorManufacturingSetupNotFound()
    begin
        Error(ManufacturingSetupNotFoundErr);
    end;

    procedure ErrorProductionBOMNotFound(ProductionBOMNo: Code[20])
    begin
        Error(ProductionBOMNotFoundErr, ProductionBOMNo);
    end;

    procedure ErrorModelHasNoVariants(ItemNo: Code[20])
    begin
        Error(ModelHasNoVariantsErr, ItemNo);
    end;

}