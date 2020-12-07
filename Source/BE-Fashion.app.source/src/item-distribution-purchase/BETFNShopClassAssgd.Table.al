/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
table 5079314 "BET FN Shop Class Assgd"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Shop Classes Assigned';
    DrillDownPageID = "BET FN Shop Class Assgd";
    LookupPageID = "BET FN Shop Class Assgd";

    fields
    {
        field(1; "Location Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = Location.Code WHERE("BET FN Shop" = CONST(true));
        }
        field(2; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(5; "Shop Class Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shop Class Code';
            TableRelation = "BET FN Shop Classification";
        }
        field(50; "Location Turnover"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Location Turnover';
        }
        field(100; "Location Active"; Boolean)
        {

            CalcFormula = Lookup(Location."BET FN Active" WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Activ';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Item Category Description"; Text[100])
        {

            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Location Code", "Item Category Code")
        {
            Clustered = true;
        }
        key(Key2; "Location Turnover")
        {
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure CalcTurnoverDistribution(LocFilter_P: Text; CatFilter_P: Text)
    var
        ShopClass_LT: Record "BET FN Shop Classification";
        ShopClassesAssigned_LT: Record "BET FN Shop Class Assgd";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ValueEntry_LT: Record "Value Entry";
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        OverallTurnover_L: Decimal;
        "LocTurnover%_L": Decimal;
        Date_L: Date;
        EndDate_L: Date;
        StartDate_L: Date;
        TempItemCat_L: Code[10];
        ConfirmText_L: Text;
        TempText_L: Text;
        RefillTableQst: Label 'Do You want to refill table %1 befor calculation?', Comment = '%1';
        RefillTable2Qst: Label 'Do You want to refill table %1 for\ \ %2 \ \ befor calculation?', Comment = '%1, %2';
        TextLbl: Label '%1: %2', Comment = '%1, %2';
        CalculateLinesTxt: Label 'Calculate lines';
    begin

        Clear(TempText_L);
        Clear(ConfirmText_L);

        if (LocFilter_P = '') and (CatFilter_P = '') then
            ConfirmText_L := StrSubstNo(RefillTableQst, ShopClassesAssigned_LT.TableCaption())
        else begin
            if LocFilter_P <> '' then
                TempText_L := StrSubstNo(TextLbl, ShopClassesAssigned_LT.FieldCaption("Location Code"), LocFilter_P) + '\';

            if CatFilter_P <> '' then
                TempText_L := TempText_L + StrSubstNo(TextLbl, ShopClassesAssigned_LT.FieldCaption("Item Category Code"), CatFilter_P) + '\';

            ConfirmText_L := StrSubstNo(RefillTable2Qst, ShopClassesAssigned_LT.TableCaption(), TempText_L);
        end;

        if Confirm(ConfirmText_L, true, ShopClassesAssigned_LT.TableCaption()) then begin

            ShopClassesAssigned_LT.Reset();
            if LocFilter_P <> '' then
                ShopClassesAssigned_LT.SetFilter("Location Code", LocFilter_P);
            if CatFilter_P <> '' then
                ShopClassesAssigned_LT.SetFilter("Item Category Code", CatFilter_P);
            ShopClassesAssigned_LT.DeleteAll();

            Location_LT.Reset();
            if LocFilter_P <> '' then
                Location_LT.SetFilter(Code, LocFilter_P);
            Location_LT.SetRange("BET FN Shop", true);
            Location_LT.FindSet(true, false);
            repeat
                ItemCategory_LT.Reset();
                if CatFilter_P <> '' then
                    ItemCategory_LT.SetFilter(Code, CatFilter_P);
                ItemCategory_LT.FindSet(true, false);
                repeat
                    ShopClassesAssigned_LT.Init();
                    ShopClassesAssigned_LT.Validate("Location Code", Location_LT.Code);
                    ShopClassesAssigned_LT.Validate("Item Category Code", ItemCategory_LT.Code);
                    ShopClassesAssigned_LT.Insert(true);
                until ItemCategory_LT.Next() = 0;
            until Location_LT.Next() = 0;
        end;

        Date_L := Today();

        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Shop Class Sales Period");
        StartDate_L := CalcDate(FashionSetup_LT."Shop Class Sales Period", Date_L);

        EndDate_L := Date_L - 1;

        Clear(TempItemCat_L);

        ShopClassesAssigned_LT.Reset();
        ShopClassesAssigned_LT.SetCurrentKey("Item Category Code", "Location Code");
        if LocFilter_P <> '' then
            ShopClassesAssigned_LT.SetFilter("Location Code", LocFilter_P);
        if CatFilter_P <> '' then
            ShopClassesAssigned_LT.SetFilter("Item Category Code", CatFilter_P);
        ShopClassesAssigned_LT.FindSet(true, false);

        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(ShopClassesAssigned_LT.Count(), CalculateLinesTxt);

        repeat

            if FashionSetup_LT."Calculation Type Shop Class" = FashionSetup_LT."Calculation Type Shop Class"::"Turnover Distribution %" then
                if TempItemCat_L <> ShopClassesAssigned_LT."Item Category Code" then begin
                    TempItemCat_L := ShopClassesAssigned_LT."Item Category Code";

                    ValueEntry_LT.Reset();
                    ValueEntry_LT.SetCurrentKey("Item No.", "Posting Date", "Item Ledger Entry Type");
                    ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
                    ValueEntry_LT.SetRange("BET FN Item Category Code", ShopClassesAssigned_LT."Item Category Code");
                    ValueEntry_LT.SetRange("Posting Date", StartDate_L, EndDate_L);
                    ValueEntry_LT.CalcSums("BET FN Realized Gs Sales Amt");

                    Clear(OverallTurnover_L);
                    OverallTurnover_L := -Round(ValueEntry_LT."BET FN Realized Gs Sales Amt", 1);
                end;

            ShopClassesAssigned_LT."Shop Class Code" := '';

            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("BET FN Division", "BET FN Item Category Code", "Location Code", "BET FN Season", "BET FN Gross Sales Price LCY", "BET FN Main Waregroup", "BET FN Brand", "Posting Date", "BET FN Sales Zone", "Item Ledger Entry Type");
            ValueEntry_LT.SetRange("BET FN Item Category Code", ShopClassesAssigned_LT."Item Category Code");
            ValueEntry_LT.SetRange("Location Code", ShopClassesAssigned_LT."Location Code");
            ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
            ValueEntry_LT.SetRange("Posting Date", StartDate_L, EndDate_L);
            ValueEntry_LT.CalcSums("BET FN Realized Gs Sales Amt");

            ShopClassesAssigned_LT."Location Turnover" := Round(ValueEntry_LT."BET FN Realized Gs Sales Amt", 1);   // Negativ lassen - für Sortierung

            if OverallTurnover_L <> 0 then begin
                Clear("LocTurnover%_L");

                "LocTurnover%_L" := -(100 * ShopClassesAssigned_LT."Location Turnover") / OverallTurnover_L;

                if FashionSetup_LT."Calculation Type Shop Class" = FashionSetup_LT."Calculation Type Shop Class"::"Turnover Distribution %" then begin
                    ShopClass_LT.Reset();
                    ShopClass_LT.SetCurrentKey("Default Turnover Distrib. %");
                    ShopClass_LT.SetFilter("Default Turnover Distrib. %", '<=%1', "LocTurnover%_L");
                    if ShopClass_LT.FindLast() then
                        ShopClassesAssigned_LT."Shop Class Code" := ShopClass_LT.Code;
                end;
            end;

            ShopClassesAssigned_LT.Modify();

            DialogMgt_LC.UpdateDialog(0);

        until ShopClassesAssigned_LT.Next() = 0;

        if FashionSetup_LT."Calculation Type Shop Class" = FashionSetup_LT."Calculation Type Shop Class"::"Share of Branches %" then begin
            ItemCategory_LT.Reset();
            if CatFilter_P <> '' then
                ItemCategory_LT.SetFilter(Code, CatFilter_P);
            ItemCategory_LT.FindSet(true, false);
            repeat

                CreateClassification(ItemCategory_LT.Code);

            until ItemCategory_LT.Next() = 0;
        end;


        DialogMgt_LC.CloseDialog();
    end;

    local procedure CreateClassification(ItemCatCode_P: Code[20])
    var
        ShopClass_LT: Record "BET FN Shop Classification";
        ShopClassesAssigned_LT: Record "BET FN Shop Class Assgd";
        ShopClassLimit_L: Integer;
        ShopCount_L: Integer;
        ShopIndex_L: Integer;
        LastClassCode_L: Code[10];
        SumOfShare_L: Decimal;
    begin
        ShopClass_LT.TestShare();

        Clear(ShopIndex_L);
        Clear(SumOfShare_L);
        Clear(ShopClassLimit_L);

        ShopClass_LT.Reset();
        ShopClass_LT.SetCurrentKey(Sequence);
        ShopClass_LT.FindSet();

        ShopClassesAssigned_LT.Reset();
        ShopClassesAssigned_LT.SetCurrentKey("Location Turnover");
        ShopClassesAssigned_LT.SetFilter("Item Category Code", ItemCatCode_P);
        ShopClassesAssigned_LT.FindSet(true);

        ShopCount_L := ShopClassesAssigned_LT.Count();
        if ShopCount_L = 0 then
            exit;

        repeat
            ShopIndex_L += 1;

            if LastClassCode_L <> ShopClass_LT.Code then begin
                LastClassCode_L := ShopClass_LT.Code;
                ShopClassLimit_L := ShopClassLimit_L + Round(ShopCount_L * ShopClass_LT."Share of Branches %" / 100, 1);
            end;

            if ShopIndex_L > ShopClassLimit_L then
                if ShopClass_LT.Next() = 0 then
                    ShopClassLimit_L := ShopCount_L;

            ShopClassesAssigned_LT."Shop Class Code" := ShopClass_LT.Code;
            ShopClassesAssigned_LT.Modify();

        until ShopClassesAssigned_LT.Next() = 0;
    end;
}

