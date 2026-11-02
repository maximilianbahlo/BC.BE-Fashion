namespace BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Inventory.Lot;
using BeTerna.Fashion.Inventory.Lot.Document;
using Microsoft.Inventory.Item;

codeunit 5399151 "Create Lot Assigned"
{
    Access = Internal;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Fashion Setup" = rm,
        tabledata "BET FN Lot Detail Line" = rd,
        tabledata "BET FN Lot Header" = rimd,
        tabledata "BET FN Size Runs Assigned" = r,
        tabledata "Default Lot Detail Line" = r,
        tabledata "Default Lot Header" = r,
        tabledata "Item Variant" = r;

    var
        ItemModule: Codeunit "Create Fashion Item";
        CreateLot: Codeunit "Create Fashion Demo Lot";
        BETFNLotMgt: Codeunit "BET FN Lot Mgt";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        EnsureInvalidVariantsSymbol();
        AssignLotsPantSlimRift();
        AssignLotsPantPerfectSlimQuasar();
        AssignLotsJeggingsSlimFitEnigma();
        AssignLotsSkirtSapporoCrest();
        AssignLotsSkirtAlinaMirage();
        AssignLotsSkirtPeggNebula();
        AssignLotsBlousePeruVerve();
        AssignLotsBlousePeggyNebula();
        AssignLotsPantQuasar();
        AssignLotsPantCarolinePulse();
        AssignLotsJeansPantheon();
        AssignLotsPantBrendaPulse();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        AssignLotsBlouseBoliviaVerve();
        AssignLotsBlackLeatherShoeCrystal();
        AssignLotsShortsBermudaCapriDream();
    end;

    internal procedure AssignLotsPantSlimRift()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemPantsSlimRift();
        AssignLotToItem(ItemNo, CreateLot.CreateLot001());
        AssignLotToItem(ItemNo, CreateLot.CreateLot005());
    end;

    internal procedure AssignLotsPantPerfectSlimQuasar()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemPantPerfectSlimQuasar();
        AssignLotToItem(ItemNo, CreateLot.CreateLot002());
        AssignLotToItem(ItemNo, CreateLot.CreateLot008());
    end;

    internal procedure AssignLotsJeggingsSlimFitEnigma()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemJeggingsSlimFitEnigma();
        AssignLotToItem(ItemNo, CreateLot.CreateLot010());
    end;

    internal procedure AssignLotsSkirtSapporoCrest()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemSkirtSapporoCrest();
        AssignLotToItem(ItemNo, CreateLot.CreateLot001());
    end;

    internal procedure AssignLotsSkirtAlinaMirage()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemSkirtAlinaMirage();
        AssignLotToItem(ItemNo, CreateLot.CreateLot002());
        AssignLotToItem(ItemNo, CreateLot.CreateLot005());
    end;

    internal procedure AssignLotsSkirtPeggNebula()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemSkirtPeggNebula();
        AssignLotToItem(ItemNo, CreateLot.CreateLot008());
    end;

    internal procedure AssignLotsBlousePeruVerve()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemBlousePeruVerve();
        AssignLotToItem(ItemNo, CreateLot.CreateLot011());
        AssignLotToItem(ItemNo, CreateLot.CreateLot012());
    end;

    internal procedure AssignLotsBlouseBoliviaVerve()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemBlouseBoliviaVerve();
        AssignLotToItem(ItemNo, CreateLot.CreateLot011());
        AssignLotToItem(ItemNo, CreateLot.CreateLot012());
    end;

    internal procedure AssignLotsBlousePeggyNebula()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemBlousePeggyNebula();
        AssignLotToItem(ItemNo, CreateLot.CreateLot005());
        AssignLotToItem(ItemNo, CreateLot.CreateLot001());
        AssignLotToItem(ItemNo, CreateLot.CreateLot010());
    end;

    internal procedure AssignLotsPantQuasar()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemPantQuasar();
        AssignLotToItem(ItemNo, CreateLot.CreateLot002());
        AssignLotToItem(ItemNo, CreateLot.CreateLot005());
    end;

    internal procedure AssignLotsPantCarolinePulse()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemPantCarolinePulse();
        AssignLotToItem(ItemNo, CreateLot.CreateLot001());
    end;

    internal procedure AssignLotsJeansPantheon()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemJeansPantheon();
        AssignLotToItem(ItemNo, CreateLot.CreateLot001());
        AssignLotToItem(ItemNo, CreateLot.CreateLot005());
        AssignLotToItem(ItemNo, CreateLot.CreateLot008());
    end;

    internal procedure AssignLotsPantBrendaPulse()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemPantBrendaPulse();
        AssignLotToItem(ItemNo, CreateLot.CreateLot002());
        AssignLotToItem(ItemNo, CreateLot.CreateLot010());
    end;

    internal procedure AssignLotsBlackLeatherShoeCrystal()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemBlackLeatherShoeCrystal();
        AssignLotToItem(ItemNo, CreateLot.CreateLot009());
    end;

    internal procedure AssignLotsShortsBermudaCapriDream()
    var
        ItemNo: Code[20];
    begin
        ItemNo := ItemModule.CreateItemShortsBermudaCapriDream();
        AssignLotToItem(ItemNo, CreateLot.CreateLot005());
        AssignLotToItem(ItemNo, CreateLot.CreateLot008());
    end;

    local procedure AssignLotToItem(ItemNo: Code[20]; LotCode: Code[10])
    var
        DefaultLotHeader: Record "Default Lot Header";
        LotHeader: Record "BET FN Lot Header";
        ItemNotFoundForLotErr: Label 'Der Artikel fuer Vorgabelot %1 konnte nicht erzeugt oder ermittelt werden.', Comment = '%1 = Lot Code';
        DefaultLotNotFoundErr: Label 'Das Vorgabelot %1 existiert nicht. Die Zuweisung zum Artikel %2 kann nicht ausgefuehrt werden.', Comment = '%1 = Lot Code, %2 = Item No.';
    begin
        if ItemNo = '' then
            Error(ItemNotFoundForLotErr, LotCode);

        if not DefaultLotHeader.Get(LotCode) then
            Error(DefaultLotNotFoundErr, LotCode, ItemNo);

        if not CanCreateLotForItem(ItemNo, LotCode, DefaultLotHeader."Source Code") then begin
            DeleteLotIfExists(ItemNo, LotCode);
            exit;
        end;

        LotHeader.Reset();
        LotHeader.SetRange("Item No.", ItemNo);
        LotHeader.SetRange("Lot Code", LotCode);
        if LotHeader.FindFirst() then begin
            EnsureLotHeaderSourceTypeAndCode(LotHeader, DefaultLotHeader);
            CreateLotDetailLines(ItemNo, LotCode, DefaultLotHeader."Source Code");
            exit;
        end;

        LotHeader.Init();
        LotHeader.Validate("Item No.", ItemNo);
        LotHeader.Validate("Lot Code", LotCode);
        LotHeader.Validate("Size Run Type", DefaultLotHeader."Source Type");
        LotHeader.Validate("Size Run Type Code", DefaultLotHeader."Source Code");
        LotHeader.Insert(true);

        CreateLotDetailLines(ItemNo, LotCode, DefaultLotHeader."Source Code");
    end;

    local procedure EnsureInvalidVariantsSymbol()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            exit;

        if BETFNFashionSetup."Symb. Invalid Variants Matrix" = 'X' then
            exit;

        BETFNFashionSetup.Validate("Symb. Invalid Variants Matrix", 'X');
        BETFNFashionSetup.Modify(true);
    end;

    local procedure EnsureLotHeaderSourceTypeAndCode(var LotHeader: Record "BET FN Lot Header"; DefaultLotHeader: Record "Default Lot Header")
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        HasLotDetailLines: Boolean;
        IsModified: Boolean;
    begin
        BETFNLotDetailLine.SetRange("Item No.", LotHeader."Item No.");
        BETFNLotDetailLine.SetRange("Lot Code", LotHeader."Lot Code");
        HasLotDetailLines := not BETFNLotDetailLine.IsEmpty();

        if HasLotDetailLines then
            IsModified := UpdateLotHeaderWithDetailLines(LotHeader, DefaultLotHeader)
        else
            IsModified := UpdateLotHeaderWithoutDetailLines(LotHeader, DefaultLotHeader);

        if IsModified then
            LotHeader.Modify(true);
    end;

    local procedure UpdateLotHeaderWithDetailLines(var LotHeader: Record "BET FN Lot Header"; DefaultLotHeader: Record "Default Lot Header"): Boolean
    var
        IsModified: Boolean;
    begin
        if LotHeader."Size Run Type" <> DefaultLotHeader."Source Type" then begin
            LotHeader."Size Run Type" := DefaultLotHeader."Source Type";
            IsModified := true;
        end;

        if LotHeader."Size Run Type Code" <> DefaultLotHeader."Source Code" then begin
            LotHeader."Size Run Type Code" := DefaultLotHeader."Source Code";
            IsModified := true;
        end;

        case DefaultLotHeader."Source Type" of
            DefaultLotHeader."Source Type"::"Size Run":
                IsModified := UpdateLotHeaderSizeRun(LotHeader, DefaultLotHeader."Source Code") or IsModified;
            DefaultLotHeader."Source Type"::"Size Run Group":
                IsModified := UpdateLotHeaderSizeRunGroup(LotHeader, DefaultLotHeader."Source Code") or IsModified;
        end;

        exit(IsModified);
    end;

    local procedure UpdateLotHeaderSizeRun(var LotHeader: Record "BET FN Lot Header"; SourceCode: Code[10]): Boolean
    var
        IsModified: Boolean;
    begin
        if LotHeader."Size Run" <> SourceCode then begin
            LotHeader."Size Run" := SourceCode;
            IsModified := true;
        end;
        if LotHeader."Size Run Group" <> '' then begin
            LotHeader."Size Run Group" := '';
            IsModified := true;
        end;
        exit(IsModified);
    end;

    local procedure UpdateLotHeaderSizeRunGroup(var LotHeader: Record "BET FN Lot Header"; SourceCode: Code[10]): Boolean
    var
        IsModified: Boolean;
    begin
        if LotHeader."Size Run Group" <> SourceCode then begin
            LotHeader."Size Run Group" := SourceCode;
            IsModified := true;
        end;
        if LotHeader."Size Run" <> '' then begin
            LotHeader."Size Run" := '';
            IsModified := true;
        end;
        exit(IsModified);
    end;

    local procedure UpdateLotHeaderWithoutDetailLines(var LotHeader: Record "BET FN Lot Header"; DefaultLotHeader: Record "Default Lot Header"): Boolean
    var
        IsModified: Boolean;
    begin
        if LotHeader."Size Run Type" <> DefaultLotHeader."Source Type" then begin
            LotHeader.Validate("Size Run Type", DefaultLotHeader."Source Type");
            IsModified := true;
        end;

        if LotHeader."Size Run Type Code" <> DefaultLotHeader."Source Code" then begin
            LotHeader.Validate("Size Run Type Code", DefaultLotHeader."Source Code");
            IsModified := true;
        end;

        exit(IsModified);
    end;

    local procedure ItemHasAssignedSizeRun(ItemNo: Code[20]; SizeRunCode: Code[10]): Boolean
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
    begin
        BETFNSizeRunsAssigned.SetRange("Size Run", SizeRunCode);
        BETFNSizeRunsAssigned.SetRange("Item No.", ItemNo);
        exit(not BETFNSizeRunsAssigned.IsEmpty());
    end;

    local procedure CanCreateLotForItem(ItemNo: Code[20]; LotCode: Code[10]; SizeRunCode: Code[10]): Boolean
    var
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        ItemVariant: Record "Item Variant";
        NoDefaultLotLinesErr: Label 'Fuer Vorgabelot %1 und Groessengang %2 existieren keine Vorgabelot-Zeilen. Die Zuweisung zum Artikel %3 kann nicht ausgefuehrt werden.', Comment = '%1 = Lot Code, %2 = Size Run Code, %3 = Item No.';
    begin
        if not ItemHasAssignedSizeRun(ItemNo, SizeRunCode) then
            exit(false);

        DefaultLotDetailLine.SetRange("Default Lot No.", LotCode);
        DefaultLotDetailLine.SetRange("Size Run", SizeRunCode);
        DefaultLotDetailLine.SetLoadFields("Size");
        if not DefaultLotDetailLine.FindSet() then
            Error(NoDefaultLotLinesErr, LotCode, SizeRunCode, ItemNo);

        repeat
            if not FindItemVariantForSize(ItemNo, SizeRunCode, DefaultLotDetailLine.Size, ItemVariant) then
                exit(false);
        until DefaultLotDetailLine.Next() = 0;

        exit(true);
    end;

    local procedure CreateLotDetailLines(ItemNo: Code[20]; LotCode: Code[10]; SizeRunCode: Code[10])
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        NoDefaultLotLinesForCreateErr: Label 'Fuer Vorgabelot %1 und Groessengang %2 existieren keine Vorgabelot-Zeilen. Die Zuweisung zum Artikel %3 kann nicht ausgefuehrt werden.', Comment = '%1 = Lot Code, %2 = Size Run Code, %3 = Item No.';
    begin
        BETFNLotDetailLine.SetRange("Item No.", ItemNo);
        BETFNLotDetailLine.SetRange("Lot Code", LotCode);
        if not BETFNLotDetailLine.IsEmpty() then
            BETFNLotDetailLine.DeleteAll(true);

        DefaultLotDetailLine.Reset();
        DefaultLotDetailLine.SetRange("Default Lot No.", LotCode);
        DefaultLotDetailLine.SetRange("Size Run", SizeRunCode);

        if not DefaultLotDetailLine.FindSet() then
            Error(NoDefaultLotLinesForCreateErr, LotCode, SizeRunCode, ItemNo);

        repeat
            CreateLotDetailLineForSize(ItemNo, LotCode, SizeRunCode, DefaultLotDetailLine);
        until DefaultLotDetailLine.Next() = 0;
    end;

    local procedure CreateLotDetailLineForSize(ItemNo: Code[20]; LotCode: Code[10]; SizeRunCode: Code[10]; DefaultLotDetailLine: Record "Default Lot Detail Line")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ItemVariant: Record "Item Variant";
        SizeCode: Code[10];
        MatchedAtLeastOneColour: Boolean;
        NoVariantForSizeErr: Label 'Fuer Artikel %1 existiert keine Variante fuer Groessengang %2 und Groesse %3. Das Lot %4 kann nicht zugewiesen werden.', Comment = '%1 = Item No., %2 = Size Run Code, %3 = Size Code, %4 = Lot Code';
    begin
        SizeCode := DefaultLotDetailLine.Size;
        MatchedAtLeastOneColour := false;

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", ItemNo);
        BETFNColoursAssigned.SetLoadFields("Colour Code");
        if BETFNColoursAssigned.FindSet() then
            repeat
                if FindItemVariantForSizeAndColour(ItemNo, SizeRunCode, SizeCode, BETFNColoursAssigned."Colour Code", ItemVariant) then begin
                    MatchedAtLeastOneColour := true;
                    BETFNLotMgt.CreateLotDetailLine(ItemNo, LotCode, ItemVariant.Code, DefaultLotDetailLine.Quantity);
                end;
            until BETFNColoursAssigned.Next() = 0;

        if not MatchedAtLeastOneColour then
            if FindItemVariantForSize(ItemNo, SizeRunCode, SizeCode, ItemVariant) then
                BETFNLotMgt.CreateLotDetailLine(ItemNo, LotCode, ItemVariant.Code, DefaultLotDetailLine.Quantity)
            else
                Error(NoVariantForSizeErr, ItemNo, SizeRunCode, SizeCode, LotCode);
    end;

    local procedure DeleteLotIfExists(ItemNo: Code[20]; LotCode: Code[10])
    var
        LotHeader: Record "BET FN Lot Header";
    begin
        if LotHeader.Get(ItemNo, LotCode) then
            LotHeader.Delete(true);
    end;

    local procedure FindItemVariantForSize(ItemNo: Code[20]; SizeRunCode: Code[10]; SizeCode: Code[10]; var ItemVariant: Record "Item Variant"): Boolean
    begin
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange("BET FN Size Run", SizeRunCode);
        ItemVariant.SetRange("BET FN Size", SizeCode);
        ItemVariant.SetFilter("BET FN Colour", '<>%1', '');
        if ItemVariant.FindFirst() then
            exit(true);

        ItemVariant.SetRange("BET FN Colour");
        exit(ItemVariant.FindFirst());
    end;

    local procedure FindItemVariantForSizeAndColour(ItemNo: Code[20]; SizeRunCode: Code[10]; SizeCode: Code[10]; ColourCode: Code[35]; var ItemVariant: Record "Item Variant"): Boolean
    begin
        if ColourCode = '' then
            exit(false);

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange("BET FN Size Run", SizeRunCode);
        ItemVariant.SetRange("BET FN Size", SizeCode);
        ItemVariant.SetRange("BET FN Colour", ColourCode);
        exit(ItemVariant.FindFirst());
    end;

}
