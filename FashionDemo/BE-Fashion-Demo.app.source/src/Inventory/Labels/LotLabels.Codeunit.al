namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5399150 "Lot Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        LotCode001Tok: Label '001', Locked = true, MaxLength = 10;
        LotCode002Tok: Label '002', Locked = true, MaxLength = 10;
        LotCode003Tok: Label '003', Locked = true, MaxLength = 10;
        LotCode004Tok: Label '004', Locked = true, MaxLength = 10;
        LotCode005Tok: Label '005', Locked = true, MaxLength = 10;
        LotCode006Tok: Label '006', Locked = true, MaxLength = 10;
        LotCode007Tok: Label '007', Locked = true, MaxLength = 10;
        LotCode008Tok: Label '008', Locked = true, MaxLength = 10;
        LotCode009Tok: Label '009', Locked = true, MaxLength = 10;
        LotCode010Tok: Label '010', Locked = true, MaxLength = 10;
        LotCode011Tok: Label '011', Locked = true, MaxLength = 10;
        LotCode012Tok: Label '012', Locked = true, MaxLength = 10;

    procedure GetLotCode001Tok(): Code[10]
    begin
        exit(LotCode001Tok);
    end;

    procedure GetLotCode002Tok(): Code[10]
    begin
        exit(LotCode002Tok);
    end;

    procedure GetLotCode003Tok(): Code[10]
    begin
        exit(LotCode003Tok);
    end;

    procedure GetLotCode004Tok(): Code[10]
    begin
        exit(LotCode004Tok);
    end;

    procedure GetLotCode005Tok(): Code[10]
    begin
        exit(LotCode005Tok);
    end;

    procedure GetLotCode006Tok(): Code[10]
    begin
        exit(LotCode006Tok);
    end;

    procedure GetLotCode007Tok(): Code[10]
    begin
        exit(LotCode007Tok);
    end;

    procedure GetLotCode008Tok(): Code[10]
    begin
        exit(LotCode008Tok);
    end;

    procedure GetLotCode009Tok(): Code[10]
    begin
        exit(LotCode009Tok);
    end;

    procedure GetLotCode010Tok(): Code[10]
    begin
        exit(LotCode010Tok);
    end;

    procedure GetLotCode011Tok(): Code[10]
    begin
        exit(LotCode011Tok);
    end;

    procedure GetLotCode012Tok(): Code[10]
    begin
        exit(LotCode012Tok);
    end;
}