namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Intrastat;
using Microsoft.Foundation.Address;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240922 "Create Entry/Exit Paths"
{

    Access = Internal;
    Permissions = tabledata "BET FN Sizes Total" = rimd,
                  tabledata "BET FN Size Run Group" = rimd,
                  tabledata "BET FN Size Runs Total" = rimd,
                  tabledata "BET FN Sizes Assigned" = rimd,
                  tabledata "BET FN Country Size Tranln" = rimd,
                  tabledata "Country/Region" = rimd,
                  tabledata "BET FN Size Runs Assigned" = rimd,
                  tabledata "BET FN Item Category Size Run" = rimd,
                  tabledata Item = rimd,
                  tabledata "Entry/Exit Point" = rimd;

    var
        EntryExitPointGlobal: Record "Entry/Exit Point";
        AdressLabels: Codeunit "All Address Labels";
        TokModul: Codeunit "Inventory Label Tok";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateShanghaiEntryExitPoint();
        CreateNingboEntryExitPoint();
        CreateHongKongEntryExitPoint();
        CreateChittagongEntryExitPoint();
        CreateChennaiEntryExitPoint();
        CreateDubaiEntryExitPoint();
        CreateIstanbulEntryExitPoint();
        CreateRotterdamEntryExitPoint();
        CreateHamburgEntryExitPoint();
        CreateFrankfurtAmMainEntryExitPoint();
    end;

    procedure CreateShanghaiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0001Tok(), AdressLabels.GetShanghaiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateNingboEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0002Tok(), AdressLabels.GetNingboLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHongKongEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0003Tok(), AdressLabels.GetHongKongLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateChittagongEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0004Tok(), AdressLabels.GetChittagongLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateChennaiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0005Tok(), AdressLabels.GetChennaiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateDubaiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0006Tok(), AdressLabels.GetDubaiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateIstanbulEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0007Tok(), AdressLabels.GetIstanbulLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateRotterdamEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0008Tok(), AdressLabels.GetRotterdamLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHamburgEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0009Tok(), AdressLabels.GetHamburgLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateFrankfurtAmMainEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0010Tok(), AdressLabels.GetFrankfurtAmMainLbl());
        exit(EntryExitPointGlobal.Code);
    end;


    local procedure CreateEntryExitPoint(var EntryExitPoint: Record "Entry/Exit Point"; EntryExitPointCode: Code[10]; Desc: Text[100])
    begin
        if not EntryExitPoint.Get(EntryExitPointCode) then begin
            EntryExitPoint.Init();
            EntryExitPoint.Validate(Code, EntryExitPointCode);
            EntryExitPoint.Validate(Description, Desc);
            EntryExitPoint.Insert(true);
        end;
    end;
}