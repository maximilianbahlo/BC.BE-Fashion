namespace BeTerna.Fashion.Demo.Tool;

codeunit 5240961 "Shared Label Provider"
{
    Access = Internal;

    var
        FNDemoGenPostingGroupTok: Label 'FN DEMO', Locked = true, MaxLength = 10;
        HandelLbl: Label 'Handel', MaxLength = 20;
        InlandLbl: Label 'Inland', MaxLength = 10;
        VAT19Tok: Label 'VAT19', Locked = true, MaxLength = 20;
        RohmatTok: Label 'Rohmat', Locked = true, MaxLength = 20;
        FNDemoDescriptionLbl: Label 'Fashion Demonstration Data', MaxLength = 100;

    procedure GetFNDemoGenPostingGroupTok(): Code[10]
    begin
        exit(FNDemoGenPostingGroupTok);
    end;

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
