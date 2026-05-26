namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Intrastat;
codeunit 5594427 "Create Transport Mthds"
{
    Access = Internal;
    Permissions = tabledata "Transport Method" = ri;

    var
        TransportMethodGlobal: Record "Transport Method";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateSeaTransportMethod();
        CreateTruckTransportMethod();
        CreateAirTransportMethod();
        CreateSeaAirTransportMethod();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateRailTransportMethod();
        CreatePostalTransportMethod();
        CreateOtherTransportMethod();
    end;

    procedure CreateSeaTransportMethod(): Code[10]
    begin
        Clear(TransportMethodGlobal);
        CreateTransportMethod(TransportMethodGlobal, LabelMgmt.GetTransportMethod1Tok(), LabelMgmt.GetSeaLbl());
        exit(TransportMethodGlobal.Code);
    end;

    procedure CreateRailTransportMethod(): Code[10]
    begin
        Clear(TransportMethodGlobal);
        CreateTransportMethod(TransportMethodGlobal, LabelMgmt.GetTransportMethod2Tok(), LabelMgmt.GetRailLbl());
        exit(TransportMethodGlobal.Code);
    end;

    procedure CreateTruckTransportMethod(): Code[10]
    begin
        Clear(TransportMethodGlobal);
        CreateTransportMethod(TransportMethodGlobal, LabelMgmt.GetTransportMethod3Tok(), LabelMgmt.GetTruckLbl());
        exit(TransportMethodGlobal.Code);
    end;

    procedure CreateAirTransportMethod(): Code[10]
    begin
        Clear(TransportMethodGlobal);
        CreateTransportMethod(TransportMethodGlobal, LabelMgmt.GetTransportMethod4Tok(), LabelMgmt.GetAirLbl());
        exit(TransportMethodGlobal.Code);
    end;

    procedure CreateSeaAirTransportMethod(): Code[10]
    begin
        Clear(TransportMethodGlobal);
        CreateTransportMethod(TransportMethodGlobal, LabelMgmt.GetTransportMethod5Tok(), LabelMgmt.GetSeaAirLbl());
        exit(TransportMethodGlobal.Code);
    end;

    procedure CreatePostalTransportMethod(): Code[10]
    begin
        Clear(TransportMethodGlobal);
        CreateTransportMethod(TransportMethodGlobal, LabelMgmt.GetTransportMethod6Tok(), LabelMgmt.GetPostalLbl());
        exit(TransportMethodGlobal.Code);
    end;

    procedure CreateOtherTransportMethod(): Code[10]
    begin
        Clear(TransportMethodGlobal);
        CreateTransportMethod(TransportMethodGlobal, LabelMgmt.GetTransportMethod7Tok(), LabelMgmt.GetOtherLbl());
        exit(TransportMethodGlobal.Code);
    end;

    local procedure CreateTransportMethod(var TransportMethod: Record "Transport Method"; TransportCode: Code[10]; Desc: Text[100])
    begin
        if not TransportMethod.Get(TransportCode) then begin
            TransportMethod.Init();
            TransportMethod.Validate(Code, TransportCode);
            TransportMethod.Validate(Description, Desc);
            TransportMethod.Insert(true);
        end;
    end;
}
