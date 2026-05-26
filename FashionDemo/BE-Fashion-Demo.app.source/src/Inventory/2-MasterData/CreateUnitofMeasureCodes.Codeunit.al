namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.UOM;
codeunit 5240926 "Create Unit of Measure Codes"
{
    Access = Internal;
    Permissions =
        tabledata "Unit of Measure" = ri;

    var
        UnitOfMeasureGlobal: Record "Unit of Measure";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateMeterUnitOfMeasure();
        CreatePairUnitOfMeasure();
        CreatePieceUnitOfMeasure();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    procedure CreateMeterUnitOfMeasure(): Code[10]
    begin
        Clear(UnitOfMeasureGlobal);
        CreateUnitOfMeasureCode(UnitOfMeasureGlobal, LabelMgmt.GetMeterLbl(), LabelMgmt.GetMeterLbl(), LabelMgmt.GetMtrEdiTok());
        exit(UnitOfMeasureGlobal.Code);
    end;

    procedure CreatePairUnitOfMeasure(): Code[10]
    begin
        Clear(UnitOfMeasureGlobal);
        CreateUnitOfMeasureCode(UnitOfMeasureGlobal, LabelMgmt.GetPairLbl(), LabelMgmt.GetPairLbl(), LabelMgmt.GetPrEdiTok());
        exit(UnitOfMeasureGlobal.Code);
    end;

    procedure CreatePieceUnitOfMeasure(): Code[10]
    begin
        Clear(UnitOfMeasureGlobal);
        CreateUnitOfMeasureCode(UnitOfMeasureGlobal, LabelMgmt.GetPieceLbl(), LabelMgmt.GetPieceLbl(), LabelMgmt.GetPceEdiTok());
        exit(UnitOfMeasureGlobal.Code);
    end;

    local procedure CreateUnitOfMeasureCode(var UnitOfMeasure: Record "Unit of Measure"; UOMCode: Code[10]; Description: Text[50]; EDIUOMCode: Code[3])
    begin
        if UnitOfMeasure.Get(UOMCode) then
            exit;
        UnitOfMeasure.Init();
        UnitOfMeasure.Validate(Code, UOMCode);
        UnitOfMeasure.Validate(Description, Description);
        UnitOfMeasure.Validate("BET FN EDI Unit Of Meas Code", EDIUOMCode);
        UnitOfMeasure.Validate("International Standard Code", UnitOfMeasure.Code);
        UnitOfMeasure.Insert(false);
    end;
}

