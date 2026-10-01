namespace BeTerna.Fashion.Demo.Tool;

codeunit 5241261 "Shared Label Provider"
{
    Access = Internal;

    var
        HandelLbl: Label 'Handel', MaxLength = 20;
        InlandLbl: Label 'Inland', MaxLength = 10;
        VAT19Tok: Label 'VAT19', Locked = true, MaxLength = 20;
        RohmatTok: Label 'Rohmat', Locked = true, MaxLength = 20;
        FNDemoDescriptionLbl: Label 'Fashion Demonstration Data', MaxLength = 100;


    procedure GetHandelLbl(): Code[20]
    begin
        exit(HandelLbl);
    end;

    procedure GetInlandLbl(): Code[10]
    begin
        exit(InlandLbl);
    end;

    procedure GetVAT19Tok(): Code[20]
    begin
        exit(VAT19Tok);
    end;

    procedure GetRohmatTok(): Code[20]
    begin
        exit(RohmatTok);
    end;

    procedure GetFNDemoDescriptionLbl(): Text[100]
    begin
        exit(FNDemoDescriptionLbl);
    end;
}
