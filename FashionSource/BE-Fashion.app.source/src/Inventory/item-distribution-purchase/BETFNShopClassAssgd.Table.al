/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
table 5079314 "BET FN Shop Class Assgd"
{

    Caption = 'Shop Classes Assigned';
    DrillDownPageId = "BET FN Shop Class Assgd";
    LookupPageId = "BET FN Shop Class Assgd";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    ObsoleteState = Pending;
    ObsoleteReason = '#48479. Pending removal - Reason: Field "Location Code" Should be Code[10] instead of Code[20]. Use Table "BET FN Shop Class Assigned" instead.';
    ObsoleteTag = '28.4';
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Shop Class Assgd" = rmid,
        tabledata "BET FN Shop Classification" = r,
        tabledata "Item Category" = r,
        tabledata "Location" = r;

    fields
    {
        field(1; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code where("BET FN Shop" = const(true));
            ToolTip = 'Specifies the Location Code.';
        }
        field(2; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(5; "Shop Class Code"; Code[10])
        {
            Caption = 'Shop Class Code';
            TableRelation = "BET FN Shop Classification";
            ToolTip = 'Specifies the Shop Class Code.';
        }
        field(50; "Location Turnover"; Decimal)
        {
            Caption = 'Location Turnover';
        }
        field(100; "Location Active"; Boolean)
        {

            CalcFormula = lookup(Location."BET FN Active" where(Code = field("Location Code")));
            Caption = 'Location Activ';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies if the location is active.';
        }
        field(101; "Item Category Description"; Text[100])
        {

            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Category Description.';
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

    /// <summary>
    /// CalcTurnoverDistribution.
    /// </summary>
    /// <param name="LocFilter_P">Text.</param>
    /// <param name="CatFilter_P">Text.</param>
    [Obsolete('#48479. Pending removal -  Field "Location Code" Should be Code[10] instead of Code[20]. Use Table "BET FN Shop Class Assigned" instead.', '28.4')]
    procedure CalcTurnoverDistribution(LocFilter_P: Text; CatFilter_P: Text)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ShopClassesAssigned_LT: Record "BET FN Shop Class Assgd";
        ShopClass_LT: Record "BET FN Shop Classification";
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        TempItemCat_L: Code[10];
        Date_L: Date;
        EndDate_L: Date;
        StartDate_L: Date;
        "LocTurnover%_L": Decimal;
        OverallTurnover_L: Decimal;
        CalculateLinesTxt: Label 'Calculate lines';
        RefillTable2Qst: Label 'Do You want to refill table %1 for\ \ %2 \ \ before calculation?', Comment = '%1, %2';
        RefillTableQst: Label 'Do You want to refill table %1 before calculation?', Comment = '%1';
        TextLbl: Label '%1: %2', Comment = '%1, %2';
        ConfirmText_L: Text;
        TempText_L: Text;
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

        if ConfirmManagement.GetResponse(StrSubstNo(ConfirmText_L, ShopClassesAssigned_LT.TableCaption()), true) then begin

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
            Location_LT.FindSet(true);
            repeat
                ItemCategory_LT.Reset();
                if CatFilter_P <> '' then
                    ItemCategory_LT.SetFilter(Code, CatFilter_P);
                ItemCategory_LT.FindSet(true);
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
        ShopClassesAssigned_LT.FindSet(true);

        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(ShopClassesAssigned_LT.Count(), CalculateLinesTxt);

        repeat

            if FashionSetup_LT."Calculation Type Shop Class" = FashionSetup_LT."Calculation Type Shop Class"::"Turnover Distribution %" then
                if TempItemCat_L <> ShopClassesAssigned_LT."Item Category Code" then begin
                    TempItemCat_L := CopyStr(ShopClassesAssigned_LT."Item Category Code", 1, MaxStrLen(TempItemCat_L));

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
            ValueEntry_LT.SetCurrentKey("BET FN Item Category Code", "Location Code",
            "BET FN Season", "BET FN Gross Sales Price LCY", "Posting Date", "Item Ledger Entry Type");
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
            ItemCategory_LT.FindSet(true);
            repeat

#pragma warning disable AL0432
                CreateClassification(ItemCategory_LT.Code);
#pragma warning restore AL0432

            until ItemCategory_LT.Next() = 0;
        end;


        DialogMgt_LC.CloseDialog();
    end;

    [Obsolete('#48479. Pending removal -  Field "Location Code" Should be Code[10] instead of Code[20]. Use Table "BET FN Shop Class Assigned" instead.', '28.4')]
    local procedure CreateClassification(ItemCatCode_P: Code[20])
    var
        ShopClassesAssigned_LT: Record "BET FN Shop Class Assgd";
        ShopClass_LT: Record "BET FN Shop Classification";
        LastClassCode_L: Code[10];
        SumOfShare_L: Decimal;
        ShopClassLimit_L: Integer;
        ShopCount_L: Integer;
        ShopIndex_L: Integer;
    begin
        LastClassCode_L := '';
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

