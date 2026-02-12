/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
codeunit 5079228 "BET FN Sales Bonus Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Sales Bonus Item" = r;

    procedure GetSalesBonus_FN(var ItemJournalLine_PT: Record "Item Journal Line")
    var
        SalesBonusItem_LT: Record "BET FN Sales Bonus Item";
    begin
        // Übernommen aus TAB83
        if ItemJournalLine_PT."Entry Type" <> ItemJournalLine_PT."Entry Type"::Sale then
            exit;

        // 1. Item
        SalesBonusItem_LT.Reset();
        SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Item);
        SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Item No.");
        SalesBonusItem_LT.SetFilter("Item Variant", '%1|%2', ItemJournalLine_PT."Variant Code", '');
        SalesBonusItem_LT.SetFilter(Colour, '%1|%2', ItemJournalLine_PT."BET FN Colour", '');
        SalesBonusItem_LT.SetFilter("Size Run", '%1|%2', ItemJournalLine_PT."BET FN Size Run", '');
        SalesBonusItem_LT.SetFilter(Size, '%1|%2', ItemJournalLine_PT."BET FN Size", '');
        SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
        SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
        SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
        if SalesBonusItem_LT.FindLast() then
            ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";

        // 2. Brand
        // 2.1. without Subtype
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."BET FN Brand" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Brand);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."BET FN Brand");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::" ");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', '');
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 2.2. with Subtype::Division
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."BET FN Brand" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Brand);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."BET FN Brand");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::Division);
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."BET FN Division");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 2.3. with Subtype::"Main Waregroup"
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."BET FN Brand" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Brand);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."BET FN Brand");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Main Waregroup");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."BET FN Main Waregroup");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 2.4. with Subtype::"Item Category"
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."BET FN Brand" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Brand);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."BET FN Brand");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Item Category");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Item Category Code");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;

        // 3. Vendor
        // 3.1. without Subtype
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."BET FN Vendor No" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Vendor);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."BET FN Vendor No");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::" ");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', '');
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 3.2. with Subtype::Division
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."BET FN Vendor No" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Vendor);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."BET FN Vendor No");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::Division);
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."BET FN Division");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 3.3. with Subtype::"Main Waregroup"
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."BET FN Vendor No" <> '') then begin
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Vendor);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."BET FN Vendor No");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Main Waregroup");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."BET FN Main Waregroup");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 3.4. with Subtype::"Item Category"
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."BET FN Vendor No" <> '') then begin
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::Vendor);
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."BET FN Vendor No");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Item Category");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Item Category Code");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.Find('+') then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;

        // 4. Sales Person
        // 4.1. without Subtype
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."Salespers./Purch. Code" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::"Sales Person");
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Salespers./Purch. Code");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::" ");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', '');
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 4.2. with Subtype::Division
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."Salespers./Purch. Code" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::"Sales Person");
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Salespers./Purch. Code");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::Division);
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."BET FN Division");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 4.3. with Subtype::"Main Waregroup"
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."Salespers./Purch. Code" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::"Sales Person");
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Salespers./Purch. Code");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Main Waregroup");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."BET FN Main Waregroup");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
        // 4.4. with Subtype::"Item Category"
        if (ItemJournalLine_PT."BET FN Sales Bonus" = '') and (ItemJournalLine_PT."Salespers./Purch. Code" <> '') then begin
            SalesBonusItem_LT.Reset();
            SalesBonusItem_LT.SetRange(Type, SalesBonusItem_LT.Type::"Sales Person");
            SalesBonusItem_LT.SetRange(Code, ItemJournalLine_PT."Salespers./Purch. Code");
            SalesBonusItem_LT.SetRange(Subtype, SalesBonusItem_LT.Subtype::"Item Category");
            SalesBonusItem_LT.SetFilter("Sub Code", '%1', ItemJournalLine_PT."Item Category Code");
            SalesBonusItem_LT.SetFilter("Item Variant", '%1', '');
            SalesBonusItem_LT.SetFilter(Colour, '%1', '');
            SalesBonusItem_LT.SetFilter("Size Run", '%1', '');
            SalesBonusItem_LT.SetFilter(Size, '%1', '');
            SalesBonusItem_LT.SetFilter("Location Code", '%1|%2', ItemJournalLine_PT."Location Code", '');
            SalesBonusItem_LT.SetFilter("Start Date", '<=%1', ItemJournalLine_PT."Posting Date");
            SalesBonusItem_LT.SetFilter("End Date", '>%1|%2', ItemJournalLine_PT."Posting Date", 0D);
            if SalesBonusItem_LT.FindLast() then
                ItemJournalLine_PT."BET FN Sales Bonus" := SalesBonusItem_LT."Bonus Code";
        end;
    end;

}
