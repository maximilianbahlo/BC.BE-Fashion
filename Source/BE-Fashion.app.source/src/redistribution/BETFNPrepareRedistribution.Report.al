/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
report 5079270 "BET FN Prepare Redistribution"
{
    // //BE-terna TK 05.07.2017 aus Findfirst ein Findset

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Prepare Redistribution';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Item Category Code", "BET FN Season";

            trigger OnAfterGetRecord()
            begin
                Summary_G := Count();
                k_G := k_G + 1;
                SetRange("Location Filter");
                SetRange("BET FN Colour Filter");
                SetRange("BET FN Size Run Filter");
                SetRange("BET FN Sizes Filter");


                RedistrItem_GT.Reset();
                RedistrItem_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                RedistrItem_GT.SetRange("Item No.", Item."No.");
                RedistrItem_GT.DeleteAll();

                RedistrRank_GT.Reset();
                RedistrRank_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                RedistrRank_GT.SetRange("Item No.", Item."No.");
                RedistrRank_GT.DeleteAll();

                RedistrVariant_GT.Reset();
                RedistrVariant_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                RedistrVariant_GT.SetRange("Item No.", Item."No.");
                RedistrVariant_GT.DeleteAll();

                RedistrRequire_GT.Reset();
                RedistrRequire_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                RedistrRequire_GT.SetRange("Item No.", Item."No.");
                RedistrRequire_GT.DeleteAll();

                RedistrFromTo_GT.Reset();
                RedistrFromTo_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                RedistrFromTo_GT.SetRange("Item No.", Item."No.");
                RedistrFromTo_GT.DeleteAll();

                DialWindow_G.Update(1, "No.");
                DialWindow_G.Update(4, Round(k_G / Summary_G * 10000, 1));

                DialWindow_G.Update(1, "No.");
                SetRange("Location Filter");
                CalcFields(Inventory, "Sales (Qty.)");

                if (Inventory > 0) and ("Sales (Qty.)" > 0) then begin
                    Preparing();
                    if RedistrCentral_G then
                        RedistributeCentralInventory();
                    if RedistrSurplus_G then
                        RedistributeSurplus();
                    if RedistrBranch_G then
                        RedistributeBranchInventory();
                    if SurplusBack_G then
                        SurplusGetBack();
                end;
            end;

            trigger OnPostDataItem()
            begin
                DialWindow_G.Close();
            end;

            trigger OnPreDataItem()
            var
                ItemTxt: Label 'Item         : #1##########\', Comment = '%1';
                ProposalTxt: Label 'Proposal_G: #2##########\', Comment = '%2';
                InProcessTxt: Label 'In Process   : #3##########\', Comment = '%3';
                LabelTxt: Label '@4@@@@@@@@@@@@@@@@@@@@@@@@@', Comment = '%4';
            begin
                if BlockedItem_G then
                    SetRange(Blocked, true)
                else
                    SetRange(Blocked, false);

                Location1_GT.Reset();
                Location1_GT.SetRange("BET FN Active", true);
                Location1_GT.SetRange("BET FN Shop", true);
                Location1_GT.SetRange("BET FN Type", Location1_GT."BET FN Type"::Retail);
                Location1_GT.SetRange("Use As In-Transit", false);
                DialWindow_G.Open(ItemTxt +
                                  ProposalTxt +
                                  InProcessTxt +
                                  LabelTxt);

                ItemLedgerEntry_GT.Reset();
                ItemLedgerEntry_GT.SetCurrentKey("Item No.", Open, "Variant Code", Positive);
                ItemLedgerEntry_GT.SetRange(Open, true);
                ItemLedgerEntry_GT.SetRange(Positive, true);

                if DeleteOld_G then
                    DeleteOldDocs();

                if PredefinedDoc_G = '' then begin
                    FashionSetup_GT.Get();
                    FashionSetup_GT.TestField(Redistribution);
                    PredefinedDoc_G := NoSeriesMgt_GC.GetNextNo(FashionSetup_GT.Redistribution, WorkDate(), true);
                    RedistrDoc_GT.Init();
                    RedistrDoc_GT."No." := PredefinedDoc_G;
                    RedistrDoc_GT."Redistribution Date" := WorkDate();
                    RedistrDoc_GT.Insert();
                end else
                    RedistrDoc_GT.Get(PredefinedDoc_G);

                RedistrDoc_GT.TestField(Status, RedistrDoc_GT.Status::Open);
                RedistrDoc_GT."Used Filters" := GetFilters();
                RedistrDoc_GT."Warehouse redistributed" := RedistrCentral_G;
                RedistrDoc_GT."Surplus redistributed" := RedistrSurplus_G;
                RedistrDoc_GT."Branches redistributed" := RedistrBranch_G;
                RedistrDoc_GT."Surplus fetch back" := SurplusBack_G;
                RedistrDoc_GT.Status := RedistrDoc_GT.Status::Released;
                RedistrDoc_GT.Modify();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Distrib. Key"; DistribKey_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Distribution Key';
                        ToolTip = 'Specifies the Distribution Key.';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Ranking_GT.Reset();
                            if Page.RunModal(0, Ranking_GT) = Action::LookupOK then begin
                                DistribKey_G := Ranking_GT.Code;
                                Ranking_GT.Get(DistribKey_G);
                            end;
                        end;

                        trigger OnValidate()
                        begin
                            if DistribKey_G <> '' then
                                Ranking_GT.Get(DistribKey_G);
                        end;
                    }
                    field(DeleteOld; DeleteOld_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Delete old Proposal_Gs?';
                        ToolTip = 'Specifies if old Proposal_Gs should be deleted.';
                    }
                    field(BlockedItem; BlockedItem_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Redistribute blocked items?';
                        ToolTip = 'Specifies if blocked items should be redistributed.';
                    }
                    field(RedistrCentral; RedistrCentral_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Redistribute from central warehouse?';
                        ToolTip = 'Specifies if redistribution from central warehouse should be done.';
                    }
                    field(RedistrSurplus; RedistrSurplus_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Redistribute surplus?';
                        ToolTip = 'Specifies if redistribution of surplus should be done.';
                    }
                    field(RedistrBranch; RedistrBranch_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Redistribute from branches?';
                        ToolTip = 'Specifies if redistribution from branches should be done.';
                    }
                    field(SurplusBack; SurplusBack_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Get back surplus?';
                        ToolTip = 'Specifies if surplus should be get back.';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            DeleteOld_G := true;
            BlockedItem_G := false;
            RedistrCentral_G := true;
            RedistrBranch_G := true;
            RedistrSurplus_G := true;
            SurplusBack_G := true;
        end;
    }

    labels
    {
    }

    var
        CentralWarehouse_GT: Record Location;
        ItemLedgerEntry_GT: Record "Item Ledger Entry";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        Location1_GT: Record Location;
        Location2_GT: Record Location;
        RankingLines_GT: Record "BET FN Branch Ranking Lines";
        Ranking_GT: Record "BET FN Branch Ranking";
        RedistrDoc_GT: Record "BET FN Redistribution Document";
        RedistrFromTo_GT: Record "BET FN Redistribution From To";
        RedistrItem_GT: Record "BET FN Redistribution Item";
        RedistrOffer_GT: Record "BET FN Redistribution Reqt";
        RedistrRank_GT: Record "BET FN Redistribution Ranking";
        RedistrRequire_GT: Record "BET FN Redistribution Reqt";
        RedistrVariant_GT: Record "BET FN Redistribution Variant";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;
        DialWindow_G: Dialog;
        DistribKey_G: Code[10];
        PredefinedDoc_G: Code[20];
        RestAvailable_G: Decimal;
        RestRequired_G: Decimal;
        Summary_G: Decimal;
        Counter_G: Integer;
        InProcess_G: Integer;
        k_G: Integer;
        Proposal_G: Integer;
        Rank_G: Integer;
        BlockedItem_G: Boolean;
        BranchInventory_G: Boolean;
        CentralInventory_G: Boolean;
        DeleteOld_G: Boolean;
        NoOtherOffer_G: Boolean;
        RedistrBranch_G: Boolean;
        RedistrCentral_G: Boolean;
        RedistrSurplus_G: Boolean;
        SurplusBack_G: Boolean;

    [Scope('OnPrem')]
    procedure DefDoc(RedistrDoc_PT: Record "BET FN Redistribution Document")
    begin
        PredefinedDoc_G := RedistrDoc_PT."No.";
    end;

    [Scope('OnPrem')]
    procedure DeleteOldDocs()
    begin
        RedistrDoc_GT.Reset();
        if PredefinedDoc_G <> '' then
            RedistrDoc_GT.SetFilter(RedistrDoc_GT."No.", '<>%1', PredefinedDoc_G);
        RedistrDoc_GT.DeleteAll(true);
    end;

    [Scope('OnPrem')]
    procedure Preparing()
    var
        Variant_LT: Record "Item Variant";
    begin
        // items, item categories and varianta are prepared
        // 1. find moved items
        RedistrItem_GT.Init();
        RedistrItem_GT."Document No." := RedistrDoc_GT."No.";
        RedistrItem_GT."Item No." := Item."No.";
        RedistrItem_GT."Redistribution Date" := WorkDate();
        RedistrItem_GT.Season := Item."BET FN Season";
        RedistrItem_GT."Item Category Code" := Item."Item Category Code";
        RedistrItem_GT.Insert();

        Location1_GT.Reset();
        Location1_GT.SetRange("BET FN Active", true);
        Location1_GT.SetRange("Use As In-Transit", false);
        Location1_GT.SetRange("BET FN Type", Location1_GT."BET FN Type"::Retail);
        if Location1_GT.FindSet() then
            repeat
                Item.SetFilter("Location Filter", Location1_GT.Code);
                Item.CalcFields(Inventory, Item."Sales (Qty.)");
                Proposal_G := Proposal_G + 1;
                DialWindow_G.Update(2, Proposal_G);
                RedistrRank_GT.Init();
                RedistrRank_GT."Document No." := RedistrDoc_GT."No.";
                RedistrRank_GT."Item No." := Item."No.";
                RedistrRank_GT."Location Code" := Location1_GT.Code;
                RedistrRank_GT."Sales Total" := Item."Sales (Qty.)";
                RedistrRank_GT."Inventory Total" := Item.Inventory;
                if Location1_GT."BET FN Main Warehouse" then
                    RedistrRank_GT.Sequence := -(Location1_GT."BET FN Sequence" + 999)
                else
                    RedistrRank_GT.Sequence := -Location1_GT."BET FN Sequence";
                RedistrRank_GT.Insert();
            until Location1_GT.Next() = 0;

        // finde Varianten zum Umschichten
        Variant_LT.Reset();
        Variant_LT.SetCurrentKey("Item No.");
        Variant_LT.SetRange("Item No.", Item."No.");
        //IF Variant_LT.FindFirst() then begin //BE-terna TK 05.07.2017
        if Variant_LT.FindSet() then
            repeat
                ItemLedgerEntry_GT.SetRange("Item No.", Item."No.");
                ItemLedgerEntry_GT.SetRange("Variant Code", Variant_LT.Code);

                if not RedistrVariant_GT.Get(RedistrDoc_GT."No.",
                                             Item."No.",
                                             Variant_LT."BET FN Colour",
                                             Variant_LT."BET FN Size Run",
                                             Variant_LT."BET FN Size") and
                   ItemLedgerEntry_GT.FindFirst()
                then begin
                    // 2. find out, which variants had to be checked
                    RedistrVariant_GT.Init();
                    RedistrVariant_GT."Document No." := RedistrDoc_GT."No.";
                    RedistrVariant_GT."Item No." := Item."No.";
                    RedistrVariant_GT.Colour := Variant_LT."BET FN Colour";
                    RedistrVariant_GT."Size Run" := Variant_LT."BET FN Size Run";
                    RedistrVariant_GT.Size := Variant_LT."BET FN Size";
                    RedistrVariant_GT."Item Category Code" := Item."Item Category Code";
                    RedistrVariant_GT.Insert();

                    Location2_GT.Reset();
                    Location2_GT.SetRange("BET FN Active", true);
                    Location2_GT.SetRange("Use As In-Transit", false);
                    Location2_GT.SetRange("BET FN Type", Location2_GT."BET FN Type"::Retail);
                    if Location2_GT.FindSet() then begin
                        repeat
                            if not RedistrRequire_GT.Get(RedistrDoc_GT."No.",
                                                         Item."No.",
                                                         Variant_LT."BET FN Colour",
                                                         Variant_LT."BET FN Size Run",
                                                         Variant_LT."BET FN Size",
                                                         Location2_GT.Code)
                            then begin
                                // 3. Who need something? Who has inventory?
                                RedistrRequire_GT.Init();
                                RedistrRequire_GT."Document No." := RedistrDoc_GT."No.";
                                RedistrRequire_GT."Item No." := Item."No.";
                                RedistrRequire_GT."Size Run" := Variant_LT."BET FN Size Run";
                                RedistrRequire_GT.Size := Variant_LT."BET FN Size";
                                RedistrRequire_GT.Colour := Variant_LT."BET FN Colour";
                                RedistrRequire_GT."Location Code" := Location2_GT.Code;
                                RedistrRequire_GT."Central Warehouse" := Location2_GT."BET FN Main Warehouse";

                                if DistribKey_G = '' then
                                    RedistrRequire_GT.Requirement := Location2_GT."BET FN Ranking"
                                else begin
                                    Ranking_GT.Get(DistribKey_G);
                                    RedistrRequire_GT.Requirement := 0;
                                    if RankingLines_GT.Get(DistribKey_G, Location2_GT.Code) then    // nicht alle haben eine Wichtung
                                        RedistrRequire_GT.Requirement := RankingLines_GT.Ranking;
                                end;
                                RedistrRequire_GT.Insert();
                            end;
                        until Location2_GT.Next() = 0;
                        InProcess_G := InProcess_G + 1;
                        DialWindow_G.Update(3, InProcess_G);
                    end;
                end;
            until Variant_LT.Next() = 0;

        // 4. find hierarchy best sale
        RedistrRank_GT.Reset();
        RedistrRank_GT.SetCurrentKey("Document No.", "Item No.", "Sales Total", Sequence);
        RedistrRank_GT.SetRange("Document No.", RedistrDoc_GT."No.");
        RedistrRank_GT.SetRange("Item No.", Item."No.");
        Rank_G := 0;
        if RedistrRank_GT.Find('-') then
            repeat
                Rank_G := Rank_G - 1;
                RedistrRank_GT.Ranking := Rank_G;
                RedistrRank_GT.Modify();
            until RedistrRank_GT.Next() = 0;

        RedistrRequire_GT.Reset();
        RedistrRequire_GT.SetRange("Document No.", RedistrDoc_GT."No.");
        RedistrRequire_GT.SetRange("Item No.", Item."No.");
        if RedistrRequire_GT.Find('-') then
            repeat
                // 5. put hirarchy to the variants
                if RedistrRank_GT.Get(RedistrDoc_GT."No.", RedistrRequire_GT."Item No.", RedistrRequire_GT."Location Code") then begin
                    Location2_GT.Get(RedistrRequire_GT."Location Code");
                    RedistrRequire_GT.Ranking := RedistrRank_GT.Ranking;
                    RedistrRequire_GT.Modify();
                end
            until RedistrRequire_GT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure RedistributeBranchInventory()
    var
        FilialLocation_LT: Record Location;
    begin
        FilialLocation_LT.Reset();
        FilialLocation_LT.SetRange("BET FN Main Warehouse", false);
        if FilialLocation_LT.Find('-') then
            repeat
                Item.SetRange("Location Filter", FilialLocation_LT.Code);
                Item.CalcFields(Inventory);
                if Item.Inventory > 0 then
                    BranchInventory_G := true;
            until FilialLocation_LT.Next() = 0;
        if not BranchInventory_G then
            CurrReport.Skip()
        else
            Redistributing(2);   // too much inventory,centarl inventory, shop inventory, rests
    end;

    [Scope('OnPrem')]
    procedure RedistributeCentralInventory()
    begin
        CentralWarehouse_GT.Reset();
        CentralWarehouse_GT.SetRange("BET FN Main Warehouse", true);
        if CentralWarehouse_GT.Find('-') then
            repeat
                Item.SetRange("Location Filter", CentralWarehouse_GT.Code);
                Item.CalcFields(Inventory);
                if Item.Inventory > 0 then
                    CentralInventory_G := true;
            until CentralWarehouse_GT.Next() = 0;
        if not CentralInventory_G then
            CurrReport.Skip()
        else
            Redistributing(1);  // too much inventory,centarl inventory, shop inventory, rests
    end;

    [Scope('OnPrem')]
    procedure RedistributeSurplus()
    var
        FilialLocation_LT: Record Location;
    begin
        FilialLocation_LT.Reset();
        FilialLocation_LT.SetRange("BET FN Main Warehouse", false);
        if FilialLocation_LT.Find('-') then
            repeat
                Item.SetRange("Location Filter", FilialLocation_LT.Code);
                Item.CalcFields(Inventory);
                if Item.Inventory > 0 then
                    BranchInventory_G := true;
            until FilialLocation_LT.Next() = 0;
        if not BranchInventory_G then
            CurrReport.Skip()
        else
            Redistributing(0);   // too much inventory,centarl inventory, shop inventory, rests
    end;

    [Scope('OnPrem')]
    procedure Redistributing(FromWhere: Option "Überbestand",Zentralbestand,Filialbestand,Reste)
    begin
        // 6. start redistributing
        RedistrVariant_GT.Reset();
        RedistrVariant_GT.SetRange("Document No.", RedistrDoc_GT."No.");
        RedistrVariant_GT.SetRange("Item No.", Item."No.");
        if RedistrVariant_GT.Find('-') then
            repeat
                if FromWhere = FromWhere::Zentralbestand then begin
                    RedistrFromTo_GT.Reset();
                    RedistrFromTo_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                    RedistrFromTo_GT.SetRange("Item No.", RedistrVariant_GT."Item No.");
                    RedistrFromTo_GT.SetRange(Colour, RedistrVariant_GT.Colour);
                    RedistrFromTo_GT.SetRange("Size Run", RedistrVariant_GT."Size Run");
                    RedistrFromTo_GT.SetRange(Size, RedistrVariant_GT.Size);
                    if RedistrFromTo_GT.Find('-') then
                        RedistrFromTo_GT.DeleteAll();
                end;

                RedistrRequire_GT.Reset();
                RedistrRequire_GT.SetCurrentKey("Document No.", "Item No.", Colour, "Size Run", Size, Ranking);
                RedistrRequire_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                RedistrRequire_GT.SetRange("Item No.", RedistrVariant_GT."Item No.");
                RedistrRequire_GT.SetRange(Colour, RedistrVariant_GT.Colour);
                RedistrRequire_GT.SetRange("Size Run", RedistrVariant_GT."Size Run");
                RedistrRequire_GT.SetRange(Size, RedistrVariant_GT.Size);
                if FromWhere = FromWhere::Reste then
                    RedistrRequire_GT.SetRange("Central Warehouse", true);
                if RedistrRequire_GT.Find('-') then
                    repeat
                        RedistrRequire_GT.CalcFields(Inventory, "Quantity to receive", "Quantity to give away");
                        if FromWhere = FromWhere::Reste then
                            RestRequired_G := 100000
                        else
                            RestRequired_G := (RedistrRequire_GT.Requirement - RedistrRequire_GT.Inventory - RedistrRequire_GT."Quantity to receive" +
                            RedistrRequire_GT."Quantity to give away");
                        NoOtherOffer_G := false;
                        while (RestRequired_G > 0) and (not NoOtherOffer_G) do begin
                            RedistrOffer_GT.Reset();
                            RedistrOffer_GT.SetCurrentKey("Document No.", "Item No.", Colour, "Size Run", Size, Ranking);
                            RedistrOffer_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                            RedistrOffer_GT.SetRange("Item No.", RedistrVariant_GT."Item No.");
                            RedistrOffer_GT.SetRange(Colour, RedistrVariant_GT.Colour);
                            RedistrOffer_GT.SetRange("Size Run", RedistrVariant_GT."Size Run");
                            RedistrOffer_GT.SetRange(Size, RedistrVariant_GT.Size);
                            if not RedistrCentral_G then
                                RedistrOffer_GT.SetRange("Central Warehouse", false);
                            case FromWhere of
                                FromWhere::Zentralbestand:
                                    RedistrOffer_GT.SetRange("Central Warehouse", true);
                                FromWhere::Filialbestand:
                                    RedistrOffer_GT.SetFilter(Ranking, '>%1', RedistrRequire_GT.Ranking);
                                FromWhere::"Überbestand":
                                    begin
                                        RedistrOffer_GT.SetRange("Central Warehouse", false);
                                        RedistrOffer_GT.SetFilter("Location Code", '<>%1', RedistrRequire_GT."Location Code");
                                    end;
                                FromWhere::Reste:
                                    RedistrOffer_GT.SetRange(RedistrOffer_GT."Central Warehouse", false);
                            end;
                            if RedistrOffer_GT.Find('+') then
                                repeat
                                    RedistrOffer_GT.CalcFields(RedistrOffer_GT.Inventory, RedistrOffer_GT."Quantity to give away", RedistrOffer_GT.
                            "Quantity to receive");
                                    if (FromWhere = FromWhere::"Überbestand") or (FromWhere = FromWhere::Reste) then
                                        RestAvailable_G := RedistrOffer_GT.Inventory - RedistrOffer_GT.Requirement - RedistrOffer_GT."Quantity to give away" +
                                        RedistrOffer_GT."Quantity to receive"
                                    else
                                        RestAvailable_G := RedistrOffer_GT.Inventory - RedistrOffer_GT."Quantity to give away" +
                                        RedistrOffer_GT."Quantity to receive";
                                    if RestAvailable_G > 0 then begin
                                        RedistrFromTo_GT.Reset();
                                        RedistrFromTo_GT.SetRange("Document No.", RedistrDoc_GT."No.");
                                        RedistrFromTo_GT.SetRange("Item No.", RedistrVariant_GT."Item No.");
                                        if RedistrFromTo_GT.Find('+') then
                                            Counter_G := RedistrFromTo_GT."Line No."
                                        else
                                            Counter_G := 0;
                                        RedistrFromTo_GT.SetRange("Redistribution-from Code", RedistrOffer_GT."Location Code");
                                        RedistrFromTo_GT.SetRange("Redistribution-to Code", RedistrRequire_GT."Location Code");
                                        RedistrFromTo_GT.SetRange(Colour, RedistrVariant_GT.Colour);
                                        RedistrFromTo_GT.SetRange("Size Run", RedistrVariant_GT."Size Run");
                                        RedistrFromTo_GT.SetRange(Size, RedistrVariant_GT.Size);
                                        if RedistrFromTo_GT.Find('-') then begin
                                            if RestAvailable_G <= RestRequired_G then
                                                RedistrFromTo_GT."Redistribution (Quantity)" := RedistrFromTo_GT."Redistribution (Quantity)" + RestAvailable_G
                                            else
                                                RedistrFromTo_GT."Redistribution (Quantity)" := RedistrFromTo_GT."Redistribution (Quantity)" + RestRequired_G;

                                            RedistrFromTo_GT.Modify();
                                        end else begin
                                            RedistrFromTo_GT.Init();
                                            RedistrFromTo_GT."Document No." := RedistrDoc_GT."No.";
                                            RedistrFromTo_GT."Item No." := RedistrVariant_GT."Item No.";
                                            RedistrFromTo_GT."Redistribution-from Code" := RedistrOffer_GT."Location Code";
                                            RedistrFromTo_GT."Redistribution-to Code" := RedistrRequire_GT."Location Code";
                                            Counter_G := Counter_G + 1000;
                                            RedistrFromTo_GT."Line No." := Counter_G;
                                            RedistrFromTo_GT.Colour := RedistrVariant_GT.Colour;
                                            RedistrFromTo_GT."Size Run" := RedistrVariant_GT."Size Run";
                                            RedistrFromTo_GT.Size := RedistrVariant_GT.Size;
                                            RedistrFromTo_GT."Item Category Code" := RedistrVariant_GT."Item Category Code";
                                            if RestAvailable_G <= RestRequired_G then
                                                RedistrFromTo_GT."Redistribution (Quantity)" := RestAvailable_G
                                            else
                                                RedistrFromTo_GT."Redistribution (Quantity)" := RestRequired_G;
                                            RedistrFromTo_GT.Insert();
                                        end;
                                        RedistrRequire_GT.CalcFields(Inventory, "Quantity to receive", "Quantity to give away");
                                        if FromWhere = FromWhere::Reste then
                                            RestRequired_G := 100000
                                        else
                                            RestRequired_G := (RedistrRequire_GT.Requirement - RedistrRequire_GT.Inventory -
                                            RedistrRequire_GT."Quantity to receive" + RedistrRequire_GT."Quantity to give away");
                                    end;
                                until (RestRequired_G = 0) or (RedistrOffer_GT.Next(-1) = 0);
                            if RestRequired_G <> 0 then
                                NoOtherOffer_G := true;
                        end;
                    until NoOtherOffer_G or (RedistrRequire_GT.Next() = 0);
            until RedistrVariant_GT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SurplusGetBack()
    begin
        Redistributing(3);   // too much inventory,centarl inventory, shop inventory, rests
    end;
}

