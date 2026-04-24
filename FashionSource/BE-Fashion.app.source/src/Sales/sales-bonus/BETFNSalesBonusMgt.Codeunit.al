/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
codeunit 5079228 "BET FN Sales Bonus Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Sales Bonus Item" = r,
                  tabledata "BET FN Fashion Setup" = r;

    procedure GetSalesBonus_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        SalesBonusItem_LT: Record "BET FN Sales Bonus Item";
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        if ItemJournalLine_PT."Entry Type" <> ItemJournalLine_PT."Entry Type"::Sale then begin
            ItemJournalLine_PT."BET FN Sales Bonus" := '';
            exit;
        end;

        if not FashionSetup.Get() then begin
            ItemJournalLine_PT."BET FN Sales Bonus" := '';
            exit;
        end;
        if not FashionSetup."Enable Sales Bonus" then begin
            ItemJournalLine_PT."BET FN Sales Bonus" := '';
            exit;
        end;

        if not TryFindItemBonus(SalesBonusItem_LT, ItemJournalLine_PT) then
            if not TryFindBrandBonus(SalesBonusItem_LT, ItemJournalLine_PT) then
                if not TryFindVendorBonus(SalesBonusItem_LT, ItemJournalLine_PT) then
                    TryFindSalesPersonBonus(SalesBonusItem_LT, ItemJournalLine_PT);
    end;

    local procedure TryFindItemBonus(var SalesBonusItem_LT: Record "BET FN Sales Bonus Item"; var ItemJournalLine_PT: Record "Item Journal Line"): Boolean
    begin
        if ItemJournalLine_PT."Item No." = '' then
            exit(false);

        SalesBonusItem_LT.Reset();
        SalesBonusItem_LT.SetCurrentKey(Type, "Code", "Item Variant", Colour, "Size Run", Size, Subtype, "Sub Code", "Location Code", "Start Date");
        SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Item);
        SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Item No.");
        SalesBonusItem_LT.SetFilter("Item Variant", '%1|%2', ItemJournalLine_PT."Variant Code", '');
        SalesBonusItem_LT.SetFilter(Colour, '%1|%2', ItemJournalLine_PT."BET FN Colour", '');
        SalesBonusItem_LT.SetFilter("Size Run", '%1|%2', ItemJournalLine_PT."BET FN Size Run", '');
        SalesBonusItem_LT.SetFilter(Size, '%1|%2', ItemJournalLine_PT."BET FN Size", '');
        SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
        SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
        SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
        if SalesBonusItem_LT.FindLast() then begin
            ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
            exit(true);
        end;
        exit(false);
    end;

    local procedure TryFindBrandBonus(var SalesBonusItem_LT: Record "BET FN Sales Bonus Item"; var ItemJournalLine_PT: Record "Item Journal Line"): Boolean
    begin
        if ItemJournalLine_PT."BET FN Brand" = '' then
            exit(false);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::Brand, ItemJournalLine_PT."BET FN Brand",
            SalesBonusItem_LT.Subtype::"Item Category", ItemJournalLine_PT."Item Category Code") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::Brand, ItemJournalLine_PT."BET FN Brand",
            SalesBonusItem_LT.Subtype::"Main Waregroup", ItemJournalLine_PT."BET FN Main Waregroup") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::Brand, ItemJournalLine_PT."BET FN Brand",
            SalesBonusItem_LT.Subtype::Division, ItemJournalLine_PT."BET FN Division") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::Brand, ItemJournalLine_PT."BET FN Brand",
            SalesBonusItem_LT.Subtype::" ", '') then
            exit(true);

        exit(false);
    end;

    local procedure TryFindVendorBonus(var SalesBonusItem_LT: Record "BET FN Sales Bonus Item"; var ItemJournalLine_PT: Record "Item Journal Line"): Boolean
    begin
        if ItemJournalLine_PT."BET FN Vendor No" = '' then
            exit(false);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::Vendor, ItemJournalLine_PT."BET FN Vendor No",
            SalesBonusItem_LT.Subtype::"Item Category", ItemJournalLine_PT."Item Category Code") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::Vendor, ItemJournalLine_PT."BET FN Vendor No",
            SalesBonusItem_LT.Subtype::"Main Waregroup", ItemJournalLine_PT."BET FN Main Waregroup") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::Vendor, ItemJournalLine_PT."BET FN Vendor No",
            SalesBonusItem_LT.Subtype::Division, ItemJournalLine_PT."BET FN Division") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::Vendor, ItemJournalLine_PT."BET FN Vendor No",
            SalesBonusItem_LT.Subtype::" ", '') then
            exit(true);

        exit(false);
    end;

    local procedure TryFindSalesPersonBonus(var SalesBonusItem_LT: Record "BET FN Sales Bonus Item"; var ItemJournalLine_PT: Record "Item Journal Line"): Boolean
    begin
        if ItemJournalLine_PT."Salespers./Purch. Code" = '' then
            exit(false);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::"Sales Person", ItemJournalLine_PT."Salespers./Purch. Code",
            SalesBonusItem_LT.Subtype::"Item Category", ItemJournalLine_PT."Item Category Code") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::"Sales Person", ItemJournalLine_PT."Salespers./Purch. Code",
            SalesBonusItem_LT.Subtype::"Main Waregroup", ItemJournalLine_PT."BET FN Main Waregroup") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::"Sales Person", ItemJournalLine_PT."Salespers./Purch. Code",
            SalesBonusItem_LT.Subtype::Division, ItemJournalLine_PT."BET FN Division") then
            exit(true);

        if TryFindBonusByTypeAndSubtype(SalesBonusItem_LT, ItemJournalLine_PT,
            SalesBonusItem_LT.Type::"Sales Person", ItemJournalLine_PT."Salespers./Purch. Code",
            SalesBonusItem_LT.Subtype::" ", '') then
            exit(true);

        exit(false);
    end;

    local procedure TryFindBonusByTypeAndSubtype(var SalesBonusItem_LT: Record "BET FN Sales Bonus Item"; var ItemJournalLine_PT: Record "Item Journal Line"; BonusType: Option; TypeCode: Code[20]; BonusSubtype: Option; SubCode: Code[20]): Boolean
    begin
        if (BonusSubtype <> SalesBonusItem_LT.Subtype::" ") and (SubCode = '') then
            exit(false);

        SalesBonusItem_LT.Reset();
        SalesBonusItem_LT.SetCurrentKey(Type, "Code", "Item Variant", Colour, "Size Run", Size, Subtype, "Sub Code", "Location Code", "Start Date");
        SalesBonusItem_LT.SetRange(Type, BonusType);
        SalesBonusItem_LT.SetRange(Code, TypeCode);
        SalesBonusItem_LT.SetRange(Subtype, BonusSubtype);
        if BonusSubtype = SalesBonusItem_LT.Subtype::" " then
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', '')
        else
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', SubCode);
        SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
        SalesBonusItem_LT.SetFilter(Colour, '%1', '');
        SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
        SalesBonusItem_LT.SetFilter(Size, '%1', '');
        SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
        SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
        SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
        if SalesBonusItem_LT.FindLast() then begin
            ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
            exit(true);
        end;
        exit(false);
    end;
}
