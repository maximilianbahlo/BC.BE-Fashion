/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
codeunit 5079237 "BET FN In Season Ctrlg Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Line" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN First Receipt Date" = rmi,
                      tabledata "BET FN In Season Ctrlg Mtx" = rmid,
                      tabledata "BET FN In Season Item Trkg" = rmid,
                      tabledata "BET FN In Season Loc Cont Mtx" = rmid,
                      tabledata "BET FN Last Receipt Date" = rmi,
                      tabledata "BET FN Price Mgt Date" = r,
                      tabledata "BET FN Price Mgt Header" = ri,
                      tabledata "BET FN Price Mgt Line" = rmd,
                      tabledata "BET FN Retail Action Assigned" = r,
                      tabledata "BET FN Season" = r,
                      tabledata "Customer Price Group" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Posted Whse. Receipt Line" = r,
                      tabledata "Price List Line" = r,
                      tabledata "Purch. Rcpt. Line" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Purchase Line Archive" = r,
                      tabledata "Sales Line" = r;

    var
        CalcNoOfBranches_G: Boolean;
        CalcWithSwimmingLoc_G: Boolean;
        CalledFromPriceManagement_G: Boolean;
        GrossSalesProfitCurrent_G: Boolean;
        HideDialog_G: Boolean;
        PriceGroup_G: Code[10];
        ProposeNewGrSalesPrice_G: Decimal;
        SalesRateTo_G: Decimal;
        Window_G: Dialog;
        Counter_G: Integer;
        Total_G: Integer;
        CalcMode_G: Option Tracking,View;

    /// <summary>
    /// UpdateStatisticTables.
    /// </summary>
    /// <param name="ItemLedgerEntry_PT">VAR Record "Item Ledger Entry".</param>
    procedure UpdateStatisticTables(var ItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        FirstReceiptDate_LT: Record "BET FN First Receipt Date";
        LastReceiptDate_LT: Record "BET FN Last Receipt Date";
        Location2_LT: Record Location;
        Location_LT: Record Location;
        CreateFirstLastReceipt_L: Boolean;
    begin
        if ItemLedgerEntry_PT.IsTemporary then
            exit;

        if ItemLedgerEntry_PT."Location Code" = '' then
            exit;

        if ItemLedgerEntry_PT.Quantity <> 0 then begin
            Location_LT.Get(ItemLedgerEntry_PT."Location Code");
            if Location_LT."BET FN Shop"
                or Location_LT."BET FN Main Warehouse"
            then
                if ItemLedgerEntry_PT.Quantity > 0 then begin
                    CreateFirstLastReceipt_L := false;
                    case ItemLedgerEntry_PT."Entry Type" of
                        ItemLedgerEntry_PT."Entry Type"::Purchase:
                            CreateFirstLastReceipt_L := true;
                        ItemLedgerEntry_PT."Entry Type"::Transfer:
                            if Location_LT."BET FN Main Warehouse" then begin
                                Location2_LT.Get(ItemLedgerEntry_PT."BET FN Equation Location Code");
                                CreateFirstLastReceipt_L := Location2_LT."BET FN Advice Location"
                            end else
                                CreateFirstLastReceipt_L := true;
                        else
                            CreateFirstLastReceipt_L := false;
                    end;

                    if CreateFirstLastReceipt_L then begin
                        //Erstes WE-Datum
                        FirstReceiptDate_LT.ReadIsolation := FirstReceiptDate_LT.ReadIsolation::UpdLock;

                        if not FirstReceiptDate_LT.Get(ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."BET FN Colour", ItemLedgerEntry_PT."Location Code") then begin
                            FirstReceiptDate_LT.Init();
                            FirstReceiptDate_LT."Item No." := ItemLedgerEntry_PT."Item No.";
                            FirstReceiptDate_LT."Location Code" := ItemLedgerEntry_PT."Location Code";
                            FirstReceiptDate_LT."Colour Code" := ItemLedgerEntry_PT."BET FN Colour";
                            FirstReceiptDate_LT."First Receipt Date" := ItemLedgerEntry_PT."Posting Date";
                            FirstReceiptDate_LT."Swimming Goods Whse." := Location_LT."BET FN Advice Location";
                            FirstReceiptDate_LT.Insert();
                        end;

                        if FirstReceiptDate_LT."First Receipt Date" = ItemLedgerEntry_PT."Posting Date" then begin
                            FirstReceiptDate_LT.Quantity += ItemLedgerEntry_PT.Quantity;
                            FirstReceiptDate_LT.Modify();
                        end;

                        //Letztes WE-Datum
                        LastReceiptDate_LT.ReadIsolation := LastReceiptDate_LT.ReadIsolation::UpdLock;

                        if not LastReceiptDate_LT.Get(ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."BET FN Colour", ItemLedgerEntry_PT."Location Code") then begin
                            LastReceiptDate_LT.Init();
                            LastReceiptDate_LT."Item No." := ItemLedgerEntry_PT."Item No.";
                            LastReceiptDate_LT."Location Code" := ItemLedgerEntry_PT."Location Code";
                            LastReceiptDate_LT."Colour Code" := ItemLedgerEntry_PT."BET FN Colour";
                            LastReceiptDate_LT."Item Category Code" := CopyStr(ItemLedgerEntry_PT."Item Category Code", 1, MaxStrLen(LastReceiptDate_LT."Item Category Code"));
                            LastReceiptDate_LT."Origin Purch. Order No." := ItemLedgerEntry_PT."BET FN Origin Purchase Ord No";
                            LastReceiptDate_LT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
                            LastReceiptDate_LT."Last Receipt Date" := ItemLedgerEntry_PT."Posting Date";
                            LastReceiptDate_LT."Last Receipt Quantity" := ItemLedgerEntry_PT.Quantity;
                            LastReceiptDate_LT.Insert();
                        end else
                            if LastReceiptDate_LT."Last Receipt Date" <> ItemLedgerEntry_PT."Posting Date" then begin
                                LastReceiptDate_LT."Last Receipt Date" := ItemLedgerEntry_PT."Posting Date";
                                LastReceiptDate_LT."Origin Purch. Order No." := ItemLedgerEntry_PT."BET FN Origin Purchase Ord No";
                                LastReceiptDate_LT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
                                LastReceiptDate_LT."Last Receipt Quantity" := ItemLedgerEntry_PT.Quantity;
                                LastReceiptDate_LT.Modify();
                            end else begin
                                LastReceiptDate_LT."Last Receipt Quantity" += ItemLedgerEntry_PT.Quantity;
                                LastReceiptDate_LT.Modify();
                            end;
                    end;
                end;
        end;
    end;

    /// <summary>
    /// InsertInSeasonFromItemLedgerEntry.
    /// </summary>
    /// <param name="ItemLedgerEntry">VAR Record "Item Ledger Entry".</param>
    procedure InsertInSeasonFromItemLedgerEntry(var ItemLedgerEntry: Record "Item Ledger Entry")
    var
        BETFNInSeasonItemTrkg: Record "BET FN In Season Item Trkg";
        Item: Record Item;
        Location: Record Location;
        IsBranch: Boolean;
        CurrentCalendarWeek: Integer;
        CurrentYear: Integer;
    begin
        if ItemLedgerEntry.IsTemporary() then
            exit;

        Item.Get(ItemLedgerEntry."Item No.");
        if not Item."BET FN In Seas Item Trkg Activ" then
            exit;

        //In-Season Artikelverfolgung
        if ItemLedgerEntry.Quantity <> 0 then begin
            BETFNInSeasonItemTrkg.ReadIsolation := BETFNInSeasonItemTrkg.ReadIsolation::UpdLock;

            Clear(CurrentCalendarWeek);
            Clear(CurrentYear);
            CurrentCalendarWeek := Date2DWY(ItemLedgerEntry."Posting Date", 2);
            CurrentYear := Date2DWY(ItemLedgerEntry."Posting Date", 3);
            if not BETFNInSeasonItemTrkg.Get(ItemLedgerEntry."Item No.", ItemLedgerEntry."BET FN Colour",
                                               CurrentYear, CurrentCalendarWeek, ItemLedgerEntry."Location Code"
                                               , CompanyName()) then begin

                Clear(IsBranch);
                if (ItemLedgerEntry."Location Code" <> '') and (ItemLedgerEntry."Location Code" <> Location.Code) then begin
                    Location.Reset();

                    if Location.Get(ItemLedgerEntry."Location Code") then
                        if (not Location."Use As In-Transit") and Location."BET FN Shop" then
                            IsBranch := true;
                end;

                BETFNInSeasonItemTrkg.Init();
                BETFNInSeasonItemTrkg."Item No." := ItemLedgerEntry."Item No.";
                BETFNInSeasonItemTrkg."Colour Code" := ItemLedgerEntry."BET FN Colour";
                BETFNInSeasonItemTrkg."Item Category Code" := ItemLedgerEntry."Item Category Code";
                BETFNInSeasonItemTrkg."Location Code" := ItemLedgerEntry."Location Code";
                BETFNInSeasonItemTrkg."Company Name" := Format(CompanyName(), 30);
                BETFNInSeasonItemTrkg."Is Branch" := IsBranch;
                BETFNInSeasonItemTrkg.Year := CurrentYear;
                BETFNInSeasonItemTrkg."Calendar Week" := CurrentCalendarWeek;
                BETFNInSeasonItemTrkg."Swimming Goods" := Location."BET FN Advice Location";
                BETFNInSeasonItemTrkg."From Date" := DWY2Date(1, CurrentCalendarWeek, CurrentYear);
                BETFNInSeasonItemTrkg."To Date" := DWY2Date(7, CurrentCalendarWeek, CurrentYear);
                BETFNInSeasonItemTrkg."Inventory Modification" := ItemLedgerEntry.Quantity;
                case ItemLedgerEntry."Entry Type" of
                    ItemLedgerEntry."Entry Type"::Sale:
                        if not ItemLedgerEntry."BET FN Is Intercompany Sale" then
                            BETFNInSeasonItemTrkg."Sales Quantity" := -ItemLedgerEntry.Quantity
                        else
                            BETFNInSeasonItemTrkg."Sales Quantity (IC)" := -ItemLedgerEntry.Quantity;
                    ItemLedgerEntry."Entry Type"::Purchase:
                        BETFNInSeasonItemTrkg."Purchase Quantity" := ItemLedgerEntry.Quantity;
                    ItemLedgerEntry."Entry Type"::"Positive Adjmt.":
                        BETFNInSeasonItemTrkg."Pos. Adjmt. Quantity" := ItemLedgerEntry.Quantity;
                    ItemLedgerEntry."Entry Type"::"Negative Adjmt.":
                        BETFNInSeasonItemTrkg."Neg. Adjmt. Quantity" := -ItemLedgerEntry.Quantity;
                    ItemLedgerEntry."Entry Type"::Transfer:
                        if ItemLedgerEntry.Quantity > 0 then
                            BETFNInSeasonItemTrkg."Transfer Receipt Qty." := ItemLedgerEntry.Quantity;
                end;
                BETFNInSeasonItemTrkg."Gross Sales Price (LCY)" := ItemLedgerEntry."BET FN Gross Sales Price LCY";
                BETFNInSeasonItemTrkg.Insert();
            end else begin
                BETFNInSeasonItemTrkg."Inventory Modification" := BETFNInSeasonItemTrkg."Inventory Modification" +
                                                                    ItemLedgerEntry.Quantity;
                case ItemLedgerEntry."Entry Type" of
                    ItemLedgerEntry."Entry Type"::Sale:
                        if not ItemLedgerEntry."BET FN Is Intercompany Sale" then
                            BETFNInSeasonItemTrkg."Sales Quantity" := BETFNInSeasonItemTrkg."Sales Quantity" + (-ItemLedgerEntry.Quantity)
                        else
                            BETFNInSeasonItemTrkg."Sales Quantity (IC)" := BETFNInSeasonItemTrkg."Sales Quantity (IC)" + (-ItemLedgerEntry.Quantity);
                    ItemLedgerEntry."Entry Type"::Purchase:
                        BETFNInSeasonItemTrkg."Purchase Quantity" := BETFNInSeasonItemTrkg."Purchase Quantity" + ItemLedgerEntry.Quantity;
                    ItemLedgerEntry."Entry Type"::"Positive Adjmt.":
                        BETFNInSeasonItemTrkg."Pos. Adjmt. Quantity" := BETFNInSeasonItemTrkg."Pos. Adjmt. Quantity" +
                                                                          ItemLedgerEntry.Quantity;
                    ItemLedgerEntry."Entry Type"::"Negative Adjmt.":
                        BETFNInSeasonItemTrkg."Neg. Adjmt. Quantity" := BETFNInSeasonItemTrkg."Neg. Adjmt. Quantity" +
                                                                          (-ItemLedgerEntry.Quantity);
                    ItemLedgerEntry."Entry Type"::Transfer:
                        if ItemLedgerEntry.Quantity > 0 then
                            BETFNInSeasonItemTrkg."Transfer Receipt Qty." := BETFNInSeasonItemTrkg."Transfer Receipt Qty." +
                                                                                ItemLedgerEntry.Quantity;
                end;
                BETFNInSeasonItemTrkg."Gross Sales Price (LCY)" := ItemLedgerEntry."BET FN Gross Sales Price LCY";
                BETFNInSeasonItemTrkg.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Creates/deletes all records in 'In-Season Item Tracking' for a given item no based on the existien ILE. #26772
    /// </summary>
    /// <param name="Item"></param>
    procedure InsertInSeasonFromItemLedgerEntries(Item: Record Item)
    var
        BETFNInSeasonItemTrkg: Record "BET FN In Season Item Trkg";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ProcessingDialog: Dialog;
        ConfirmActiveTxt: Label 'This will create all records in %1 for existing Item Ledger Entries. Do you want to continue?', Comment = '%1: Item No.';
        ConfirmDeactiveTxt: Label 'This will delete all records in %1 for existing Item Ledger Entries. Do you want to continue?', Comment = '%1: Item No.';
        DialogTxt: Label 'Processing...';
    begin
        if Item."BET FN In Seas Item Trkg Activ" then begin
            if ConfirmManagement.GetResponse(StrSubstNo(ConfirmActiveTxt, BETFNInSeasonItemTrkg.TableCaption()), true) then begin
                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Item No.", Item."No.");

                if ItemLedgerEntry.FindSet() then begin
                    BETFNDialogMgt.OpenDialog(ItemLedgerEntry.Count, DialogTxt);

                    repeat
                        BETFNDialogMgt.UpdateDialog(0);
                        InsertInSeasonFromItemLedgerEntry(ItemLedgerEntry);
                    until ItemLedgerEntry.Next() = 0;

                    BETFNDialogMgt.CloseDialog();
                end;
            end;
        end else
            if ConfirmManagement.GetResponse(StrSubstNo(ConfirmDeactiveTxt, Item."No."), true) then begin
                BETFNInSeasonItemTrkg.Reset();
                BETFNInSeasonItemTrkg.SetRange("Item No.", Item."No.");

                Clear(ProcessingDialog);
                ProcessingDialog.Open(DialogTxt);

                if not BETFNInSeasonItemTrkg.IsEmpty() then
                    BETFNInSeasonItemTrkg.DeleteAll();

                ProcessingDialog.Close();
            end;
    end;

    /// <summary>
    /// CreateMatrix.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CreateMatrix(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"): Boolean
    var
        FilterControllingMatrix_LT: Record "BET FN In Season Ctrlg Mtx";
        ShowIgnoredItems_L: Boolean;
        Summarized_L: Boolean;
        InSeasonControllingCreatedLbl: Label 'In season controlling created.';
    begin
        if not HideDialog_G then
            Window_G.Open(InSeasonControllingCreatedLbl + '@1@@@@@@@@@@@@@@@@@@@@@@');
        Clear(Total_G);
        Clear(Counter_G);

        FilterControllingMatrix_LT.CopyFilters(ControllingMatrix_PT);
        CheckMinFiltering(FilterControllingMatrix_LT);
        Summarized_L := ControllingMatrix_PT.Summary;
        ShowIgnoredItems_L := ControllingMatrix_PT."Show Ignored Items";

        ControllingMatrix_PT.Reset();
        ControllingMatrix_PT.DeleteAll();

        ControllingMatrix_PT.CopyFilters(FilterControllingMatrix_LT);

        case ControllingMatrix_PT."Compression Type" of
            ControllingMatrix_PT."Compression Type"::Item:
                CreateMatrixByItem(ControllingMatrix_PT, Summarized_L, ShowIgnoredItems_L);
            ControllingMatrix_PT."Compression Type"::"Item Colour":
                CreateMatrixByItemColour(ControllingMatrix_PT, Summarized_L, ShowIgnoredItems_L);
            ControllingMatrix_PT."Compression Type"::"Item Category":
                CreateMatrixByItemCat(ControllingMatrix_PT, Summarized_L);
        end;

        if not HideDialog_G then
            Window_G.Close();
        ControllingMatrix_PT.Reset();
        if not ControllingMatrix_PT.IsEmpty() then
            exit(true)
        else
            exit(false);
    end;

    local procedure CreateMatrixByItem(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; Summarized_P: Boolean; ShowIgnoredItems_P: Boolean)
    var
        Item_LT: Record Item;
        GetInSeasonPerItem_LQ: Query "BET FN In Season Item";
        GetInSeasonPerItemDESC_LQ: Query "BET FN In Season Item Desc";
        CreateLines_L: Boolean;
        OnlyWithInventory_L: Boolean;
        xItemNo_L: Code[20];
        NextLineNo_L: Integer;
        CompanyFilter_L: Text;
        DateFilter_L: Text;
        LocationFilter_L: Text;
        ColourFilter_L: Text[250];
        ItemCatFilter_L: Text[250];
        ItemFilter_L: Text[250];
        SeasonFilter_L: Text[250];
        VendorFilter_L: Text[250];
        SkipLocationFilter: Boolean;
    begin

        NextLineNo_L := 0;
        xItemNo_L := '';

        CompanyFilter_L := ControllingMatrix_PT.GetFilter("Company Filter");
        DateFilter_L := ControllingMatrix_PT.GetFilter("Date Filter");
        GrossSalesProfitCurrent_G := ControllingMatrix_PT."Gross Sales Profit Cumulative";
        ItemCatFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Item Category Filter"), 1, MaxStrLen(ItemCatFilter_L));
        ItemFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Item No. Filter"), 1, MaxStrLen(ItemFilter_L));
        ColourFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Colour Filter"), 1, MaxStrLen(ColourFilter_L));
        SeasonFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Season Filter"), 1, MaxStrLen(SeasonFilter_L));
        VendorFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Vendor Filter"), 1, MaxStrLen(VendorFilter_L));
        LocationFilter_L := ControllingMatrix_PT.GetFilter("Location Filter");

        Item_LT.Reset();
        Item_LT.SetCurrentKey("Item Category Code", "No.", "BET FN In Seas Show Item Trkg");
        Item_LT.SetFilter("No.", ItemFilter_L);

        if not ShowIgnoredItems_P then
            Item_LT.SetRange("BET FN In Seas Show Item Trkg", true);

        Item_LT.SetFilter("Item Category Code", ItemCatFilter_L);
        Item_LT.SetFilter("BET FN Season", SeasonFilter_L);
        Item_LT.SetFilter("Vendor No.", VendorFilter_L);

        CheckPriceGroupFilter(ControllingMatrix_PT);
        if (ControllingMatrix_PT.GetFilter("Price Group Filter") <> '') and
           (ControllingMatrix_PT.GetFilter("Location Filter") = '') then begin
            SkipLocationFilter := false;
            OnCreateMatrixByItemBeforeGetLocationFilter(ControllingMatrix_PT, CompanyFilter_L, LocationFilter_L, SkipLocationFilter);
            if not SkipLocationFilter then
                LocationFilter_L := GetLocationFilterFromPriceGroup(CopyStr(ControllingMatrix_PT.GetFilter("Price Group Filter"), 1, 10), CompanyFilter_L);
        end;

        GetFilterForAdviceLocation(LocationFilter_L);
        ControllingMatrix_PT.SetFilter("Location Filter", LocationFilter_L);
        OnlyWithInventory_L := ControllingMatrix_PT."Only With Inventory";
        OnCreateMatrixByItemBeforeFindItem(ControllingMatrix_PT, Item_LT, ShowIgnoredItems_P);
        if Item_LT.FindSet() then begin
            Total_G := Item_LT.Count();
            repeat
                CreateLines_L := true;
                if OnlyWithInventory_L then
                    CreateLines_L := CalcCurrInventory(Item_LT."No.", '', LocationFilter_L, CompanyFilter_L) > 0;

                ControllingMatrix_PT."Compression Type" := ControllingMatrix_PT."Compression Type"::Item;
                if CreateLines_L and (SalesRateTo_G > 0) then
                    if SalesRateTo_G < GetCurrentTotalSalesRate(ControllingMatrix_PT, LocationFilter_L, Item_LT."No.", '') then
                        CreateLines_L := false;

                if CreateLines_L then begin
                    Clear(GetInSeasonPerItem_LQ);
                    GetInSeasonPerItem_LQ.SetFilter(Company_Name_Filter, CompanyFilter_L);
                    GetInSeasonPerItem_LQ.SetRange(Item_No_Filter, Item_LT."No.");
                    GetInSeasonPerItem_LQ.SetFilter(From_Date_Filter, DateFilter_L);
                    GetInSeasonPerItem_LQ.SetFilter(Location_Code_Filter, LocationFilter_L);
                    if not Summarized_P then begin
                        GetInSeasonPerItem_LQ.Open();
                        while GetInSeasonPerItem_LQ.Read() do begin
                            if (xItemNo_L <> GetInSeasonPerItem_LQ.Item_No) and (xItemNo_L <> '') then begin
                                NextLineNo_L += 10;
                                InitSpaceLine(NextLineNo_L, ControllingMatrix_PT);
                            end;

                            NextLineNo_L += 10;
                            InsertBufferMatrixLine(ControllingMatrix_PT,
                                                    NextLineNo_L, Database::Item,
                                                    Item_LT."No.",
                                                    '',
                                                    GetInSeasonPerItem_LQ.Year,
                                                    GetInSeasonPerItem_LQ.Calendar_Week,
                                                    Summarized_P,
                                                    LocationFilter_L
                                                    );



                            xItemNo_L := GetInSeasonPerItem_LQ.Item_No;
                        end;
                    end else begin

                        Clear(GetInSeasonPerItemDESC_LQ);
                        GetInSeasonPerItemDESC_LQ.SetFilter(Company_Name_Filter, GetInSeasonPerItem_LQ.GetFilter(Company_Name_Filter));
                        GetInSeasonPerItemDESC_LQ.SetFilter(Item_No_Filter, GetInSeasonPerItem_LQ.GetFilter(Item_No_Filter));
                        GetInSeasonPerItemDESC_LQ.SetFilter(Colour_Code_Filter, GetInSeasonPerItem_LQ.GetFilter(Colour_Code_Filter));
                        GetInSeasonPerItemDESC_LQ.SetFilter(Year_Filter, GetInSeasonPerItem_LQ.GetFilter(Year_Filter));
                        GetInSeasonPerItemDESC_LQ.SetFilter(Calendar_Week_Filter, GetInSeasonPerItem_LQ.GetFilter(Calendar_Week_Filter));
                        GetInSeasonPerItemDESC_LQ.SetFilter(To_Date_Filter, GetInSeasonPerItem_LQ.GetFilter(To_Date_Filter));
                        GetInSeasonPerItemDESC_LQ.SetFilter(Location_Code_Filter, GetInSeasonPerItem_LQ.GetFilter(Location_Code_Filter));
                        GetInSeasonPerItemDESC_LQ.SetFilter(Is_Branch_Filter, GetInSeasonPerItem_LQ.GetFilter(Is_Branch_Filter));
                        GetInSeasonPerItemDESC_LQ.SetFilter(From_Date_Filter, GetInSeasonPerItem_LQ.GetFilter(From_Date_Filter));
                        GetInSeasonPerItemDESC_LQ.TopNumberOfRows(1);
                        GetInSeasonPerItemDESC_LQ.Open();
                        if GetInSeasonPerItemDESC_LQ.Read() then begin
                            NextLineNo_L += 10;
                            InsertBufferMatrixLine(ControllingMatrix_PT,
                                                    NextLineNo_L, Database::Item,
                                                    Item_LT."No.",
                                                    '',
                                                    GetInSeasonPerItemDESC_LQ.Year,
                                                    GetInSeasonPerItemDESC_LQ.Calendar_Week,
                                                    Summarized_P,
                                                    LocationFilter_L
                                                    );
                        end;
                    end;
                end;
                Counter_G += 1;
                if not HideDialog_G then //ML FD 16.01.13
                    Window_G.Update(1, Round(Counter_G / Total_G * 10000, 1));
            until Item_LT.Next() = 0;
        end;
    end;

    local procedure CreateMatrixByItemColour(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; Summarized_P: Boolean; ShowIgnoredItems_P: Boolean)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        GetInSeasonPerItemColDESC_LQ: Query "BET FN In Seas Item Colr Desc";
        GetInSeasonPerItemColour_LQ: Query "BET FN In Season Item Colr";
        CreateLines_L: Boolean;
        OnlyWithInventory_L: Boolean;
        xItemNo_L: Code[20];
        xColourCode_L: Code[35];
        NextLineNo_L: Integer;
        CompanyFilter_L: Text;
        DateFilter_L: Text;
        LocationFilter_L: Text;
        ColourFilter_L: Text[250];
        ItemCatFilter_L: Text[250];
        ItemFilter_L: Text[250];
        SeasonFilter_L: Text[250];
        VendorFilter_L: Text[250];
        SkipLocationFilter: Boolean;
    begin
        NextLineNo_L := 0;
        xItemNo_L := '';
        xColourCode_L := '';

        CompanyFilter_L := ControllingMatrix_PT.GetFilter("Company Filter");
        DateFilter_L := ControllingMatrix_PT.GetFilter("Date Filter");
        GrossSalesProfitCurrent_G := ControllingMatrix_PT."Gross Sales Profit Cumulative";
        ItemFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Item No. Filter"), 1, MaxStrLen(ItemFilter_L));
        ColourFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Colour Filter"), 1, MaxStrLen(ColourFilter_L));
        ItemCatFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Item Category Filter"), 1, MaxStrLen(ItemCatFilter_L));
        SeasonFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Season Filter"), 1, MaxStrLen(SeasonFilter_L));
        VendorFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Vendor Filter"), 1, MaxStrLen(VendorFilter_L));
        LocationFilter_L := ControllingMatrix_PT.GetFilter("Location Filter");

        Item_LT.Reset();
        Item_LT.SetCurrentKey("Item Category Code", "No.", "BET FN In Seas Show Item Trkg");
        if ItemFilter_L <> '' then
            Item_LT.SetFilter("No.", ItemFilter_L);

        if not ShowIgnoredItems_P then
            Item_LT.SetRange("BET FN In Seas Show Item Trkg", true);

        Item_LT.SetFilter("BET FN Season", SeasonFilter_L);

        if VendorFilter_L <> '' then
            Item_LT.SetFilter("Vendor No.", VendorFilter_L);

        if ControllingMatrix_PT."Season Type Filter" <> ControllingMatrix_PT."Season Type Filter"::" " then
            Item_LT.SetRange("BET FN Season Type", ControllingMatrix_PT."Season Type Filter" - 1)
        else
            Item_LT.SetRange("BET FN Season Type");

        Item_LT.SetFilter("Item Category Code", ItemCatFilter_L);

        CheckPriceGroupFilter(ControllingMatrix_PT);
        if (ControllingMatrix_PT.GetFilter("Price Group Filter") <> '') and
           (ControllingMatrix_PT.GetFilter("Location Filter") = '') then begin
            SkipLocationFilter := false;
            OnCreateMatrixByItemColourBeforeGetLocationFilter(ControllingMatrix_PT, CompanyFilter_L, LocationFilter_L, SkipLocationFilter);
            if not SkipLocationFilter then
                LocationFilter_L := GetLocationFilterFromPriceGroup(CopyStr(ControllingMatrix_PT.GetFilter("Price Group Filter"), 1, 10), CompanyFilter_L);
        end;

        GetFilterForAdviceLocation(LocationFilter_L);
        ControllingMatrix_PT.SetFilter("Location Filter", LocationFilter_L);
        OnlyWithInventory_L := ControllingMatrix_PT."Only With Inventory";

        OnCreateMatrixByItemColourBeforeFindItem(ControllingMatrix_PT, Item_LT, ShowIgnoredItems_P);
        if Item_LT.FindSet() then begin
            Total_G := Item_LT.Count();
            repeat
                ColoursAssigned_LT.Reset();
                ColoursAssigned_LT.SetRange("Item No.", Item_LT."No.");
                if ColourFilter_L <> '' then
                    ColoursAssigned_LT.SetFilter("Colour Code", ColourFilter_L);

                if ColoursAssigned_LT.FindSet() then
                    repeat
                        CreateLines_L := true;
                        if OnlyWithInventory_L then
                            CreateLines_L := CalcCurrInventory(Item_LT."No.", ColoursAssigned_LT."Colour Code", LocationFilter_L, CompanyFilter_L) > 0;

                        ControllingMatrix_PT."Compression Type" := ControllingMatrix_PT."Compression Type"::"Item Colour";
                        if CreateLines_L and (SalesRateTo_G > 0) then
                            if SalesRateTo_G < GetCurrentTotalSalesRate(ControllingMatrix_PT, LocationFilter_L, Item_LT."No.", ColoursAssigned_LT."Colour Code") then
                                CreateLines_L := false;

                        if CreateLines_L then begin
                            Clear(GetInSeasonPerItemColour_LQ);
                            GetInSeasonPerItemColour_LQ.SetFilter(Company_Name_Filter, CompanyFilter_L);
                            GetInSeasonPerItemColour_LQ.SetRange(Item_No_Filter, ColoursAssigned_LT."Item No.");
                            GetInSeasonPerItemColour_LQ.SetRange(Colour_Code_Filter, ColoursAssigned_LT."Colour Code");
                            GetInSeasonPerItemColour_LQ.SetFilter(From_Date_Filter, DateFilter_L);
                            GetInSeasonPerItemColour_LQ.SetFilter(Location_Code_Filter, LocationFilter_L);
                            if not Summarized_P then begin
                                GetInSeasonPerItemColour_LQ.Open();
                                while GetInSeasonPerItemColour_LQ.Read() do begin
                                    if ((xItemNo_L <> GetInSeasonPerItemColour_LQ.Item_No) and (xItemNo_L <> '')) or
                                        ((xColourCode_L <> GetInSeasonPerItemColour_LQ.Colour_Code) and (xColourCode_L <> ''))
                                    then begin
                                        NextLineNo_L += 10;
                                        InitSpaceLine(NextLineNo_L, ControllingMatrix_PT);
                                    end;

                                    NextLineNo_L += 10;
                                    InsertBufferMatrixLine(ControllingMatrix_PT,
                                                           NextLineNo_L, Database::"BET FN Colours Assigned",
                                                           ColoursAssigned_LT."Item No.",
                                                           CopyStr(ColoursAssigned_LT."Colour Code", 1, 20),
                                                           GetInSeasonPerItemColour_LQ.Year,
                                                           GetInSeasonPerItemColour_LQ.Calendar_Week,
                                                           Summarized_P,
                                                           LocationFilter_L
                                                            );


                                    xItemNo_L := GetInSeasonPerItemColour_LQ.Item_No;
                                    xColourCode_L := GetInSeasonPerItemColour_LQ.Colour_Code;
                                end;
                                GetInSeasonPerItemColour_LQ.Close()
                            end else begin
                                Clear(GetInSeasonPerItemColDESC_LQ);
                                GetInSeasonPerItemColDESC_LQ.SetFilter(Company_Name_Filter, GetInSeasonPerItemColour_LQ.GetFilter(Company_Name_Filter));
                                GetInSeasonPerItemColDESC_LQ.SetRange(Item_No_Filter, GetInSeasonPerItemColour_LQ.GetFilter(Item_No_Filter));
                                GetInSeasonPerItemColDESC_LQ.SetRange(Colour_Code_Filter, GetInSeasonPerItemColour_LQ.GetFilter(Colour_Code_Filter));
                                GetInSeasonPerItemColDESC_LQ.SetFilter(Year_Filter, GetInSeasonPerItemColour_LQ.GetFilter(Year_Filter));
                                GetInSeasonPerItemColDESC_LQ.SetFilter(Calendar_Week_Filter, GetInSeasonPerItemColour_LQ.GetFilter(Calendar_Week_Filter));
                                GetInSeasonPerItemColDESC_LQ.SetFilter(To_Date_Filter, GetInSeasonPerItemColour_LQ.GetFilter(To_Date_Filter));
                                GetInSeasonPerItemColDESC_LQ.SetFilter(Location_Code_Filter, GetInSeasonPerItemColour_LQ.GetFilter(Location_Code_Filter));
                                GetInSeasonPerItemColDESC_LQ.SetFilter(Is_Branch_Filter, GetInSeasonPerItemColour_LQ.GetFilter(Is_Branch_Filter));
                                GetInSeasonPerItemColDESC_LQ.SetFilter(From_Date_Filter, GetInSeasonPerItemColour_LQ.GetFilter(From_Date_Filter));
                                GetInSeasonPerItemColDESC_LQ.TopNumberOfRows(1);
                                GetInSeasonPerItemColDESC_LQ.Open();
                                if GetInSeasonPerItemColDESC_LQ.Read() then begin
                                    NextLineNo_L += 10;
                                    InsertBufferMatrixLine(ControllingMatrix_PT,
                                                           NextLineNo_L, Database::"BET FN Colours Assigned",
                                                           ColoursAssigned_LT."Item No.",
                                                           CopyStr(ColoursAssigned_LT."Colour Code", 1, 20),
                                                           GetInSeasonPerItemColDESC_LQ.Year,
                                                           GetInSeasonPerItemColDESC_LQ.Calendar_Week,
                                                           Summarized_P,
                                                           LocationFilter_L
                                                            );
                                end;
                            end;
                        end;
                    until ColoursAssigned_LT.Next() = 0;

                Counter_G += 1;
                if not HideDialog_G then
                    Window_G.Update(1, Round(Counter_G / Total_G * 10000, 1));
            until Item_LT.Next() = 0;
        end;
    end;

    local procedure CreateMatrixByItemCat(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; Summarized_P: Boolean)
    var
        ItemCategory_LT: Record "Item Category";
        GetInSeasonPerItemCategory_LQ: Query "BET FN In Season Item Cat";
        GetInSeasonPerItemCatDESC_LQ: Query "BET FN In Season Item Cat Desc";
        xItemCategory_L: Code[10];
        EndSeason_L: Date;
        StartSeason_L: Date;
        NextLineNo_L: Integer;
        CompanyFilter_L: Text;
        DateFilter_L: Text;
        LocationFilter_L: Text;
        ColourFilter_L: Text[250];
        ItemCatFilter_L: Text[250];
        ItemFilter_L: Text[250];
        SeasonFilter_L: Text[250];
        VendorFilter_L: Text[250];
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreateMatrixByItemCat(ControllingMatrix_PT, Summarized_P, IsHandled);
        if IsHandled then
            exit;

        NextLineNo_L := 0;
        xItemCategory_L := '';

        CompanyFilter_L := ControllingMatrix_PT.GetFilter("Company Filter");
        DateFilter_L := ControllingMatrix_PT.GetFilter("Date Filter");
        ItemCatFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Item Category Filter"), 1, MaxStrLen(ItemCatFilter_L));
        ItemFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Item No. Filter"), 1, MaxStrLen(ItemFilter_L));
        ColourFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Colour Filter"), 1, MaxStrLen(ColourFilter_L));
        SeasonFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Season Filter"), 1, MaxStrLen(SeasonFilter_L));
        VendorFilter_L := CopyStr(ControllingMatrix_PT.GetFilter("Vendor Filter"), 1, MaxStrLen(VendorFilter_L));
        LocationFilter_L := ControllingMatrix_PT.GetFilter("Location Filter");

        GetSeasonStartEndDate(CopyStr(SeasonFilter_L, 1, 100), StartSeason_L, EndSeason_L);

        ItemCategory_LT.Reset();
        if ItemCatFilter_L <> '' then
            ItemCategory_LT.SetFilter(Code, ItemCatFilter_L);

        CheckPriceGroupFilter(ControllingMatrix_PT);
        if (ControllingMatrix_PT.GetFilter("Price Group Filter") <> '') and
           (ControllingMatrix_PT.GetFilter("Location Filter") = '')
        then
            LocationFilter_L := GetLocationFilterFromPriceGroup(CopyStr(ControllingMatrix_PT.GetFilter("Price Group Filter"), 1, 10), CompanyFilter_L);

        GetFilterForAdviceLocation(LocationFilter_L);
        ControllingMatrix_PT.SetFilter("Location Filter", LocationFilter_L);

        if ItemCategory_LT.FindSet() then begin
            Total_G := ItemCategory_LT.Count();
            repeat
                Clear(GetInSeasonPerItemCategory_LQ);
                GetInSeasonPerItemCategory_LQ.SetFilter(Company_Name_Filter, CompanyFilter_L);
                GetInSeasonPerItemCategory_LQ.SetRange(Item_Category_Code_Filter, ItemCategory_LT.Code);
                GetInSeasonPerItemCategory_LQ.SetFilter(Item_No_Filter, ItemFilter_L);
                GetInSeasonPerItemCategory_LQ.SetFilter(Colour_Code_Filter, ColourFilter_L);
                GetInSeasonPerItemCategory_LQ.SetFilter(From_Date_Filter, DateFilter_L);
                GetInSeasonPerItemCategory_LQ.SetFilter(Location_Code_Filter, LocationFilter_L);
                if not Summarized_P then begin
                    if (StartSeason_L <> 0D) and (EndSeason_L <> 0D) then
                        GetInSeasonPerItemCategory_LQ.SetFilter(To_Date_Filter, '>=%1&<=%2', StartSeason_L, EndSeason_L);
                    GetInSeasonPerItemCategory_LQ.Open();
                    while GetInSeasonPerItemCategory_LQ.Read() do begin
                        if (xItemCategory_L <> ItemCategory_LT.Code) and (xItemCategory_L <> '') then begin
                            NextLineNo_L += 10;
                            InitSpaceLine(NextLineNo_L, ControllingMatrix_PT);
                        end;

                        NextLineNo_L += 10;
                        InsertBufferMatrixLine(ControllingMatrix_PT,
                                                NextLineNo_L, Database::"Item Category",
                                                ItemCategory_LT.Code,
                                                '',
                                                GetInSeasonPerItemCategory_LQ.Year,
                                                GetInSeasonPerItemCategory_LQ.Calendar_Week,
                                                Summarized_P,
                                                LocationFilter_L
                                                );


                        xItemCategory_L := GetInSeasonPerItemCategory_LQ.Item_Category_Code;
                    end;
                end else begin
                    Clear(GetInSeasonPerItemCatDESC_LQ);
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Company_Name_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(Company_Name_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Item_Category_Code_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(Item_Category_Code_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Item_No_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(Item_No_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Colour_Code_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(Colour_Code_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Year_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(Year_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Calendar_Week_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(Calendar_Week_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(To_Date_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(To_Date_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Location_Code_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(Location_Code_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Is_Branch_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(Is_Branch_Filter));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(From_Date_Filter, GetInSeasonPerItemCategory_LQ.GetFilter(From_Date_Filter));
                    GetInSeasonPerItemCatDESC_LQ.TopNumberOfRows(1);
                    GetInSeasonPerItemCatDESC_LQ.Open();
                    if GetInSeasonPerItemCatDESC_LQ.Read() then begin
                        NextLineNo_L += 10;
                        InsertBufferMatrixLine(ControllingMatrix_PT,
                                                NextLineNo_L, Database::"Item Category",
                                                ItemCategory_LT.Code,
                                                '',
                                                GetInSeasonPerItemCatDESC_LQ.Year,
                                                GetInSeasonPerItemCatDESC_LQ.Calendar_Week,
                                                Summarized_P,
                                                LocationFilter_L
                                                );
                    end;
                end;
                Counter_G += 1;
                if not HideDialog_G then
                    Window_G.Update(1, Round(Counter_G / Total_G * 10000, 1));
            until ItemCategory_LT.Next() = 0;
        end;
    end;

    local procedure GetReductionDates(ItemNo_P: Code[20]; ColourCode_P: Code[35]; var FirstRedDate_P: Date; var FirstRedPrice_P: Decimal; var SecRedDate_P: Date; var SecRedPrice_P: Decimal; var Reduced_P: Boolean; var OriginSalesPrice_P: Decimal; FromDate_P: Date; ToDate_P: Date; Summarized_P: Boolean; var ReducedOverall_P: Boolean)
    var
        GrossSalesPriceRedDate_LT: Record "BET FN Price Mgt Date";
    begin
        Clear(ReducedOverall_P);
        GrossSalesPriceRedDate_LT.Reset();
        if ColourCode_P = '' then
            GrossSalesPriceRedDate_LT.SetCurrentKey("Item No.", "Reduction Date");
        GrossSalesPriceRedDate_LT.SetRange("Item No.", ItemNo_P);
        if ColourCode_P <> '' then
            GrossSalesPriceRedDate_LT.SetRange("Colour Code", ColourCode_P);
        GrossSalesPriceRedDate_LT.SetRange("First Reduction", true);
        if GrossSalesPriceRedDate_LT.FindFirst() then begin
            FirstRedDate_P := GrossSalesPriceRedDate_LT."Reduction Date";
            if ColourCode_P <> '' then begin
                OriginSalesPrice_P := GrossSalesPriceRedDate_LT."Old Gross Sales Price (LCY)";
                FirstRedPrice_P := GrossSalesPriceRedDate_LT."New Gross Sales Price (LCY)";

                ReducedOverall_P := true;
            end;
            if Summarized_P then
                Reduced_P := true;
        end;

        GrossSalesPriceRedDate_LT.SetRange("First Reduction");
        GrossSalesPriceRedDate_LT.SetRange("Entry No.", 2);
        if GrossSalesPriceRedDate_LT.FindFirst() then begin
            SecRedDate_P := GrossSalesPriceRedDate_LT."Reduction Date";
            if ColourCode_P <> '' then begin
                SecRedPrice_P := GrossSalesPriceRedDate_LT."New Gross Sales Price (LCY)";

                ReducedOverall_P := true;
            end;
            if Summarized_P then
                if not Reduced_P then
                    Reduced_P := true;
        end;

        if not Summarized_P then begin
            GrossSalesPriceRedDate_LT.SetRange("Entry No.");
            GrossSalesPriceRedDate_LT.SetRange("Reduction Date", FromDate_P, ToDate_P);
            Reduced_P := not GrossSalesPriceRedDate_LT.IsEmpty();
        end;
    end;



    /// <summary>
    ///  Erster vorhandener VK-Preis.
    /// </summary>
    /// <returns>unit price</returns>
    local procedure GetFirstSalesPriceLine(Item: Record Item; ColourCode: Code[35]): Decimal
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PriceListLine: Record "Price List Line";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup.TestField("Retail Price Group");

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset No.", Item."No.");
        if ColourCode <> '' then
            PriceListLine.SetRange("BET FN Colour Code", ColourCode);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", PriceGroup_G);
        if PriceListLine.FindFirst() then
            exit(PriceListLine."Unit Price");
    end;

    /// <summary>
    /// CallCreateReduction.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="CompressionType_P">Option "Item Category",Item,"Item Colour",SKU.</param>
    /// <param name="HideValidationDialog_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CallCreateReduction(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; CompressionType_P: Option "Item Category",Item,"Item Colour",SKU; HideValidationDialog_P: Boolean): Boolean
    var
        Item_LT: Record Item;
        ConfirmManagement: Codeunit "Confirm Management";
        IncludeNOS_L: Boolean;
        IncludeReturn_L: Boolean;
        IsHandled: Boolean;
        Result: Boolean;
        CancelledMsg: Label 'Canceled';
        ItemHasFollowingPropertiesQst: Label 'Item %1 has the following properties relevant for depreciation:\\%2: %3\%4: %5\\Continue anyway?', Comment = '%1 %2 %3 %4 %5';
        NoTranscriptPossibleErr: Label 'Depreciation is not possible for compression type %1.', Comment = '%1';
        ReduceCompleteItemQst: Label 'Do you really want to depreciate the complete item %1?', Comment = '%1';
        ReduceItemInColourQst: Label 'Do you really want to depreciate item %1, colour %2?', Comment = '%1 %2';
    begin
        IsHandled := false;
        Result := false;

        OnBeforeCallCreateReduction(ControllingMatrix_PT, CompressionType_P, HideValidationDialog_P, IsHandled, Result);

        if IsHandled then
            exit(Result);

        if CompressionType_P in [CompressionType_P::Item, CompressionType_P::"Item Colour"] then
            if ControllingMatrix_PT.NOS or (ControllingMatrix_PT."Item Status" = ControllingMatrix_PT."Item Status"::Retoure) then begin
                if not HideValidationDialog_P then
                    if not ConfirmManagement.GetResponse(StrSubstNo(ItemHasFollowingPropertiesQst, ControllingMatrix_PT."Item No.", ControllingMatrix_PT.FieldCaption(ControllingMatrix_PT.NOS), ControllingMatrix_PT.NOS, ControllingMatrix_PT.FieldCaption(ControllingMatrix_PT."Item Status"), ControllingMatrix_PT."Item Status"), false)
                    then begin
                        Message(CancelledMsg);
                        exit(false);
                    end;
                IncludeNOS_L := true;
                IncludeReturn_L := true;
            end;

        case CompressionType_P of
            CompressionType_P::"Item Category":
                Error(NoTranscriptPossibleErr, CompressionType_P);
            CompressionType_P::Item:
                if ControllingMatrix_PT."Item No." <> '' then begin
                    if not HideValidationDialog_P then
                        if not ConfirmManagement.GetResponse(StrSubstNo(ReduceCompleteItemQst, ControllingMatrix_PT."Item No."), false) then begin
                            Message(CancelledMsg);
                            exit(false);
                        end;
                    Item_LT.Reset();
                    Item_LT.SetRange("No.", ControllingMatrix_PT."Item No.");
                    if Item_LT.FindFirst() then
                        CollectReductions(ControllingMatrix_PT, Item_LT, IncludeNOS_L, IncludeReturn_L, HideValidationDialog_P);
                end;
            CompressionType_P::"Item Colour":
                if ControllingMatrix_PT."Item No." <> '' then begin
                    if not HideValidationDialog_P then
                        if not ConfirmManagement.GetResponse(StrSubstNo(ReduceItemInColourQst, ControllingMatrix_PT."Item No.", ControllingMatrix_PT."Colour Code"), false) then begin
                            Message(CancelledMsg);
                            exit(false);
                        end;
                    Item_LT.Reset();
                    Item_LT.SetRange("No.", ControllingMatrix_PT."Item No.");
                    if ControllingMatrix_PT."Colour Code" <> '' then
                        Item_LT.SetFilter("BET FN Colour Filter", ControllingMatrix_PT."Colour Code");
                    if Item_LT.FindFirst() then
                        CollectReductions(ControllingMatrix_PT, Item_LT, IncludeNOS_L, IncludeReturn_L, HideValidationDialog_P);
                end;
        end;

        exit(true);
    end;

    local procedure CollectReductions(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; var Item_PT: Record Item; IncludeNOS_P: Boolean; IncludeReturn_P: Boolean; HideValidationDialog_P: Boolean)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        GrossSalesPriceReduction_LT: Record "BET FN Price Mgt Header";
        GrossSalesPriceRedLine_LT: Record "BET FN Price Mgt Line";
        CreateRedLines_LR: Report "BET FN Create Price Mgt Lns";
        IsHandled: Boolean;
        ItemIsAlreadyInDepreciationMsg: Label 'Item %1 is already in a depreciation.', Comment = '%1';
    begin
        IsHandled := false;

        OnBeforeCollectReductions(ControllingMatrix_PT, Item_PT, IncludeNOS_P, IncludeReturn_P, HideValidationDialog_P, IsHandled);

        if IsHandled then
            exit;
        GrossSalesPriceRedLine_LT.Reset();
        GrossSalesPriceRedLine_LT.SetCurrentKey("Item No.", "Colour Code");
        GrossSalesPriceRedLine_LT.SetRange("Item No.", Item_PT."No.");
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
        if ControllingMatrix_PT."Colour Code" <> '' then
            ColoursAssigned_LT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
        if ColoursAssigned_LT.Find('-') then
            repeat
                GrossSalesPriceRedLine_LT.SetRange("Colour Code", ColoursAssigned_LT."Colour Code");
                if not GrossSalesPriceRedLine_LT.IsEmpty() then begin
                    if not HideValidationDialog_P then
                        Message(ItemIsAlreadyInDepreciationMsg, Item_PT."No.");
                    exit;
                end;
            until ColoursAssigned_LT.Next() = 0
        else
            if not GrossSalesPriceRedLine_LT.IsEmpty() then begin
                if not HideValidationDialog_P then
                    Message(ItemIsAlreadyInDepreciationMsg, Item_PT."No.");
                exit;
            end;

        GrossSalesPriceReduction_LT.Reset();
        GrossSalesPriceReduction_LT.SetCurrentKey("From In-Season Controlling", Status);
        GrossSalesPriceReduction_LT.SetRange("From In-Season Controlling", true);
        GrossSalesPriceReduction_LT.SetRange(Status, GrossSalesPriceReduction_LT.Status::Open);
        GrossSalesPriceReduction_LT.SetRange("Customer Price Group", ControllingMatrix_PT.GetFilter("Price Group Filter"));
        if not GrossSalesPriceReduction_LT.FindFirst() then begin
            GrossSalesPriceReduction_LT.Reset();
            GrossSalesPriceReduction_LT.Init();
            GrossSalesPriceReduction_LT."No." := '';
            GrossSalesPriceReduction_LT."From In-Season Controlling" := true;
            GrossSalesPriceReduction_LT."Customer Price Group" := CopyStr(ControllingMatrix_PT.GetFilter("Price Group Filter"), 1, MaxStrLen(GrossSalesPriceReduction_LT."Customer Price Group"));
            GrossSalesPriceReduction_LT.Insert(true);
            Commit();
        end;

        GrossSalesPriceReduction_LT.Find();
        GrossSalesPriceReduction_LT.SetRecFilter();

        Clear(CreateRedLines_LR);
        CreateRedLines_LR.SetTableView(GrossSalesPriceReduction_LT);
        CreateRedLines_LR.SetItemFilters(Item_PT);
        CreateRedLines_LR.SetTableView(ColoursAssigned_LT);
        CreateRedLines_LR.SetProposeReductionValue(ControllingMatrix_PT."New Gr. Sales Price");
        CreateRedLines_LR.HideDialog(HideValidationDialog_P);
        CreateRedLines_LR.UseRequestPage(false);
        CreateRedLines_LR.RunModal();

        GrossSalesPriceRedLine_LT.Reset();
        GrossSalesPriceRedLine_LT.SetCurrentKey("Item No.", "Colour Code");
        GrossSalesPriceRedLine_LT.SetRange("Document No.", GrossSalesPriceReduction_LT."No.");
        GrossSalesPriceRedLine_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
        if ControllingMatrix_PT."Colour Code" <> '' then
            GrossSalesPriceRedLine_LT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
        if GrossSalesPriceRedLine_LT.FindFirst() then begin
            ControllingMatrix_PT."Gr. Sales Price Red Doc. No." := GrossSalesPriceReduction_LT."No.";
            ControllingMatrix_PT."Gr. Sales Price Red Line No." := GrossSalesPriceRedLine_LT."Line No.";
            ControllingMatrix_PT."Record Modified" := false;
            ControllingMatrix_PT.Modify();
        end;

        ControllingMatrix_PT.Reset();
        ControllingMatrix_PT.SetRange("Item No.", Item_PT."No.");
        if ControllingMatrix_PT."Colour Code" <> '' then
            ControllingMatrix_PT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
        ControllingMatrix_PT.ModifyAll("In Gross Sales Price Reduction", true);
    end;

    /// <summary>
    /// CallCreateRestacking.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="CompressionType_P">Option "Item Category",Item,"Item Colour",SKU.</param>
    procedure CallCreateRestacking(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; CompressionType_P: Option "Item Category",Item,"Item Colour",SKU)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CancelledMsg: Label 'Canceled';
        RestackCompleteItemQst: Label 'Do you really want to restack the complete item %1?', Comment = '%1';
        RestackingNotPossibleErr: Label 'Restacking is not possible for compression type %1.', Comment = '%1';
        RestackItemInColourQst: Label 'Do you really want to restack the item %1, colour %2?', Comment = '%1 %2';
    begin
        case CompressionType_P of
            CompressionType_P::"Item Category":
                Error(RestackingNotPossibleErr, CompressionType_P);
            CompressionType_P::Item:
                if ControllingMatrix_PT."Item No." <> '' then begin
                    if not ConfirmManagement.GetResponse(StrSubstNo(RestackCompleteItemQst, ControllingMatrix_PT."Item No."), false) then begin
                        Message(CancelledMsg);
                        exit;
                    end;
                    CollectRestackings(ControllingMatrix_PT, false);
                end;
            CompressionType_P::"Item Colour":
                if ControllingMatrix_PT."Item No." <> '' then begin
                    if not ConfirmManagement.GetResponse(StrSubstNo(RestackItemInColourQst, ControllingMatrix_PT."Item No.", ControllingMatrix_PT."Colour Code"), false) then begin
                        Message(CancelledMsg);
                        exit;
                    end;
                    CollectRestackings(ControllingMatrix_PT, true);
                end;
        end;
    end;

    /// <summary>
    /// CollectRestackings.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="PerColour_P">Boolean.</param>
    procedure CollectRestackings(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; PerColour_P: Boolean)
    // var
    //     Item_LT: Record Item;
    //     Text001_L: Label 'Created from In-Season Controlling';
    //     Text002_L: Label 'Artikel %1 kann nicht in zur Umschichtungsauswahl hinzugefügt werden, da er bereits für eine Umschichtung vorgesehen ist.';
    begin
        /*ToDo Umschichtung aus JF
        RestackSelLine_LT.Reset();
        RestackSelLine_LT.SetCurrentKey("Item No.",Processed);
        RestackSelLine_LT.SetRange("Item No.",ControllingMatrix_PT."Item No.");
        if PerColour_P and (ControllingMatrix_PT."Colour Code" <> '') then
          RestackSelLine_LT.SetRange("Colour Code",ControllingMatrix_PT."Colour Code");
        RestackSelLine_LT.SetRange(Processed,false);
        RestackSelLine_LT.SetRange(Status,RestackSelLine_LT.Status::Open);
        if not RestackSelLine_LT.IsEmpty() then begin
          Message(Text002_L,ControllingMatrix_PT."Item No.");
          exit;
        end;
        
        RestackSelection_LT.Reset();
        RestackSelection_LT.SetCurrentKey("In-Season Purchasing Area","From In-Season Controlling","Restacking Level");
        RestackSelection_LT.SetRange("From In-Season Controlling",true);
        RestackSelection_LT.SetRange("In-Season Purchasing Area",ControllingMatrix_PT."Purchase Area");
        RestackSelection_LT.SetRange("Creation Date",WORKDATE);
        if not PerColour_P then
          RestackSelection_LT.SetRange("Restacking Level",RestackSelection_LT."Restacking Level"::Item)
        else
          RestackSelection_LT.SetRange("Restacking Level",RestackSelection_LT."Restacking Level"::"Item Colour");
        RestackSelection_LT.SetRange(Status,RestackSelection_LT.Status::Open);
        if not RestackSelection_LT.FindFirst() then begin
          RestackSelection_LT.Reset();
          RestackSelection_LT.Init();
          RestackSelection_LT."No." := '';
          RestackSelection_LT."In-Season Purchasing Area" := ControllingMatrix_PT."Purchase Area";
          RestackSelection_LT."From In-Season Controlling" := true;
          if not PerColour_P then
            RestackSelection_LT."Restacking Level" := RestackSelection_LT."Restacking Level"::Item
          else
            RestackSelection_LT."Restacking Level" := RestackSelection_LT."Restacking Level"::"Item Colour";
          RestackSelection_LT.Description := Text001_L;
          RestackSelection_LT.Insert(true);
        end;
        
        Item_LT.Get(ControllingMatrix_PT."Item No.");
        RestackSelectionMgt_LC.UpdateItemPreSelectionList(RestackSelection_LT,Item_LT,ControllingMatrix_PT."Colour Code");
        
        ControllingMatrix_PT.Reset();
        ControllingMatrix_PT.SetRange("Item No.",Item_LT."No.");
        if PerColour_P then
          ControllingMatrix_PT.SetRange("Colour Code",ControllingMatrix_PT."Colour Code");
        ControllingMatrix_PT.ModifyAll("In Inventory Restacking",true);
        */
    end;

    /// <summary>
    /// CalcTotalCalendarWeeks.
    /// </summary>
    /// <param name="Date_P">Date.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure CalcTotalCalendarWeeks(Date_P: Date): Integer
    begin
        if Date_P = 0D then
            exit;

        //Bestimmung der Anzahl KW für LUG-Berechnung
        if Date2DWY(CalcDate('<CY>', Date_P), 2) <= Date2DWY(Date_P, 2) then begin
            if Date2DWY(CalcDate('<CY-1W>', Date_P), 2) < Date2DWY(Date_P, 2) then
                exit(Date2DWY(CalcDate('<CY-2W>', Date_P), 2))
            else
                exit(Date2DWY(CalcDate('<CY-1W>', Date_P), 2));
        end else
            exit(Date2DWY(CalcDate('<CY>', Date_P), 2));
    end;

    /// <summary>
    /// GetCommissionSign.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetCommissionSign(ItemNo_P: Code[20]): Boolean
    // var
    //     ColoursAssigned_LT: Record "Colours Assigned";
    begin
        exit(false); //ML FD 10.04.12
        /*statt:
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.",ItemNo_P);
        ColoursAssigned_LT.SetRange("Released on Commission",true);
        exit(not ColoursAssigned_LT.IsEmpty());
        */
    end;

    /// <summary>
    /// GetPurchRefPrice.
    /// </summary>
    /// <param name="Item_PT">Record Item.</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetPurchRefPrice(Item_PT: Record Item; ColourCode_P: Code[35]; var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"): Decimal
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
        ItemCostMgt_LC: Codeunit ItemCostManagement;
        AverageCost_L: Decimal;
        AverageCostACY_L: Decimal;
    begin
        //durchschnittlicher Einstandspreis
        FashionSetup_LT.Get();
        Clear(AverageCost_L);
        if Item_PT."No." = '' then
            exit(0);
        Item_LT.Get(Item_PT."No.");
        Item_LT.SetFilter("Date Filter", '..%1', WorkDate());
        if ColourCode_P <> '' then
            Item_LT.SetRange("BET FN Colour Filter", ColourCode_P);
        ItemCostMgt_LC.CalculateAverageCost(Item_LT, AverageCost_L, AverageCostACY_L);
        exit(AverageCost_L);
    end;

    /// <summary>
    /// GetCurrentSeason.
    /// </summary>
    /// <returns>Return value of type Code[10].</returns>
    procedure GetCurrentSeason(): Code[10]
    var
        Season_LT: Record "BET FN Season";
    begin
        Season_LT.Reset();
        Season_LT.SetFilter("Starting Date", '<=%1', WorkDate());
        Season_LT.SetFilter("End Date", '>=%1', WorkDate());
        if Season_LT.FindFirst() then
            exit(Season_LT.Code);
    end;

    local procedure SetLastReceiptValues(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
    begin
        if InSeasonControllingMatrix_PT."Item No." <> '' then begin
            FashionSetup_LT.Get();

            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Item No.", InSeasonControllingMatrix_PT."Item No.");
            PostedWhseReceiptLine_LT.SetFilter("BET FN Colour", InSeasonControllingMatrix_PT."Colour Code");
            PostedWhseReceiptLine_LT.SetRange("Location Code", FashionSetup_LT."Central Warehouse Retail");
            PostedWhseReceiptLine_LT.SetRange("Posting Date", 0D, WorkDate());
            if PostedWhseReceiptLine_LT.FindLast() then begin
                InSeasonControllingMatrix_PT."Last Receipt Date" := PostedWhseReceiptLine_LT."Posting Date";
                PostedWhseReceiptLine_LT.CalcSums(Quantity);
                InSeasonControllingMatrix_PT."Last Receipt Quantity" := PostedWhseReceiptLine_LT.Quantity;
                if PostedWhseReceiptLine_LT."BET FN Order No" <> '' then
                    InSeasonControllingMatrix_PT."Last Order No." := PostedWhseReceiptLine_LT."BET FN Order No";

                if InSeasonControllingMatrix_PT."Last Order No." <> '' then begin
                    PurchRcptLine_LT.Reset();
                    PurchRcptLine_LT.SetCurrentKey("Order No.");
                    PurchRcptLine_LT.SetRange("Order No.", InSeasonControllingMatrix_PT."Last Order No.");
                    PurchRcptLine_LT.SetRange(Type, PurchRcptLine_LT.Type::Item);
                    PurchRcptLine_LT.SetRange("No.", InSeasonControllingMatrix_PT."Item No.");
                    PurchRcptLine_LT.SetFilter("BET FN Colour", InSeasonControllingMatrix_PT."Colour Code");
                    if PurchRcptLine_LT.FindFirst() then begin
                        if (PurchRcptLine_LT."Buy-from Vendor No." <> '') and (PurchRcptLine_LT."Buy-from Vendor No." <> InSeasonControllingMatrix_PT."Vendor No.") then
                            InSeasonControllingMatrix_PT.Validate("Vendor No.", PurchRcptLine_LT."Buy-from Vendor No.");
                        if (PurchRcptLine_LT."Vendor Item No." <> '') and (PurchRcptLine_LT."Vendor Item No." <> InSeasonControllingMatrix_PT."Vendor Item No. 50") then begin
                            InSeasonControllingMatrix_PT."Vendor Item No. 50" := PurchRcptLine_LT."Vendor Item No.";
                            InSeasonControllingMatrix_PT."Vendor Item Description" := '';
                        end;
                    end;
                end;
            end;
        end;
    end;

    /// <summary>
    /// CheckIfRedExist.
    /// </summary>
    /// <param name="ControllingMatrix_PTT">Temporary VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="DocNo_P">VAR Code[20].</param>
    /// <param name="LineNo_P">VAR Integer.</param>
    /// <param name="ReductionGrossSalesPrice_P">VAR Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfRedExist(var ControllingMatrix_PTT: Record "BET FN In Season Ctrlg Mtx" temporary; var DocNo_P: Code[20]; var LineNo_P: Integer; var ReductionGrossSalesPrice_P: Decimal): Boolean
    var
        GrossSalesPriceRedLine_LT: Record "BET FN Price Mgt Line";
        IsHandled, Result : Boolean;
    begin
        Result := false;
        IsHandled := false;

        OnBeforeCheckIfRedExist(ControllingMatrix_PTT, DocNo_P, LineNo_P, ReductionGrossSalesPrice_P, IsHandled, Result);

        if IsHandled then
            exit(Result);

        GrossSalesPriceRedLine_LT.Reset();
        GrossSalesPriceRedLine_LT.SetCurrentKey("Item No.", "Colour Code");
        GrossSalesPriceRedLine_LT.SetRange("Item No.", ControllingMatrix_PTT."Item No.");
        GrossSalesPriceRedLine_LT.SetFilter("Colour Code", '=%1', ControllingMatrix_PTT."Colour Code");
        if GrossSalesPriceRedLine_LT.FindFirst() then begin
            ProposeNewGrSalesPrice_G := GrossSalesPriceRedLine_LT.Value;
            ReductionGrossSalesPrice_P := GrossSalesPriceRedLine_LT.Value;
            DocNo_P := GrossSalesPriceRedLine_LT."Document No.";
            LineNo_P := GrossSalesPriceRedLine_LT."Line No.";
            exit(GrossSalesPriceRedLine_LT."Perform Reduction");
        end;
    end;

    /// <summary>
    /// CheckIfRestackExist.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#35256. Pending removal - not needed, no calls', '25.1')]
    procedure CheckIfRestackExist(ItemNo_P: Code[20]; ColourCode_P: Code[35]): Boolean
    begin

    end;

    /// <summary>
    /// UpdateGrSalesPriceRedLine.
    /// </summary>
    /// <param name="ControllingMatrix_PTT">Temporary VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="GrossSalesPriceRedLine_PT">VAR Record "BET FN Price Mgt Line".</param>
    /// <param name="HideDialog_P">Boolean.</param>
    procedure UpdateGrSalesPriceRedLine(var ControllingMatrix_PTT: Record "BET FN In Season Ctrlg Mtx" temporary; var GrossSalesPriceRedLine_PT: Record "BET FN Price Mgt Line"; HideDialog_P: Boolean)
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        Confirmed_L: Boolean;
        IsHandled: Boolean;
        ChangePriceQst: Label 'Do you want to change the current depreciation price of %1 to %2?', Comment = '%1 %2';
        DeleteItemQst: Label 'Do you want to delete Item %1, colour %2 from the Gross Sales Price Reduction Document?', Comment = '%1 %2';
        SelectedItemDoesNotExistErr: Label 'The selected Item does not exist. The price was not updated.';
    begin
        IsHandled := false;
        OnBeforeUpdateGrSalesPriceRedLine(ControllingMatrix_PTT, GrossSalesPriceRedLine_PT, HideDialog_P, IsHandled);

        if IsHandled then
            exit;

        Clear(DialogMgt_LC);

        if GrossSalesPriceRedLine_PT.Get(ControllingMatrix_PTT."Gr. Sales Price Red Doc. No.", ControllingMatrix_PTT."Gr. Sales Price Red Line No.") then
            if (ControllingMatrix_PTT."Item No." = GrossSalesPriceRedLine_PT."Item No.")
               and (ControllingMatrix_PTT."Colour Code" = GrossSalesPriceRedLine_PT."Colour Code")
            then begin
                if not HideDialog_P then begin
                    if ControllingMatrix_PTT."New Gr. Sales Price" <> 0 then begin
                        //ML axS 25.01.13...
                        if GrossSalesPriceRedLine_PT."Perform Reduction" then
                            Confirmed_L := ConfirmManagement.GetResponse(StrSubstNo(ChangePriceQst, GrossSalesPriceRedLine_PT.Value, ControllingMatrix_PTT."New Gr. Sales Price"), true)
                        else
                            Confirmed_L := true;
                        if Confirmed_L then begin
                            //statt: if Confirm(StrSubstNo(Text001_L,GrossSalesPriceRedLine_PT.Value,ControllingMatrix_PTT."New Gr. Sales Price"),true) then begin
                            GrossSalesPriceRedLine_PT.Validate(Value, ControllingMatrix_PTT."New Gr. Sales Price");
                            GrossSalesPriceRedLine_PT.Modify();
                        end;
                    end else
                        if ControllingMatrix_PTT."New Gr. Sales Price" = 0 then begin
                            if ConfirmManagement.GetResponse(StrSubstNo(DeleteItemQst, ControllingMatrix_PTT."Item No.", ControllingMatrix_PTT."Colour Text"), false) then begin
                                GrossSalesPriceRedLine_PT.SetRecFilter();
                                GrossSalesPriceRedLine_PT.Delete(true);
                            end;
                        end else
                            ControllingMatrix_PTT."New Gr. Sales Price" := GrossSalesPriceRedLine_PT.Value;
                end else begin
                    GrossSalesPriceRedLine_PT.Validate(Value, ControllingMatrix_PTT."New Gr. Sales Price");
                    GrossSalesPriceRedLine_PT.Modify();
                end;
            end else
                Error(SelectedItemDoesNotExistErr);
    end;

    /// <summary>
    /// UpdateGrSalesPriceReductions.
    /// </summary>
    /// <param name="ControllingMatrix_PTT">Temporary VAR Record "BET FN In Season Ctrlg Mtx".</param>
    procedure UpdateGrSalesPriceReductions(var ControllingMatrix_PTT: Record "BET FN In Season Ctrlg Mtx" temporary)
    var
        TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
        GrossSalesPriceRedLine_LT: Record "BET FN Price Mgt Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        MatrixEntryNo_L: Integer;
        CancelledMsg: Label 'Canceled';
        ThereAreXWithValueZeroQst: Label 'There are %1 with value 0. Continue?', Comment = '%1';
        UpdateLbl: Label 'Update';
    begin
        if CheckIfNewPriceIsZero(ControllingMatrix_PTT) then
            if not ConfirmManagement.GetResponse(StrSubstNo(ThereAreXWithValueZeroQst, ControllingMatrix_PTT.FieldCaption("New Gr. Sales Price")), true) then begin
                Message(CancelledMsg);
                exit;
            end;


        GrossSalesPriceRedLine_LT.Reset();

        MatrixEntryNo_L := ControllingMatrix_PTT."Entry No.";

        ControllingMatrix_PTT.Reset();
        ControllingMatrix_PTT.SetFilter("New Gr. Sales Price", '>%1', 0);
        DialogMgt_LC.OpenDialog(ControllingMatrix_PTT.Count(), UpdateLbl);
        if ControllingMatrix_PTT.Find('-') then
            repeat
                Clear(TempControllingMatrix_LTT);
                TempControllingMatrix_LTT.Init();
                TempControllingMatrix_LTT.TransferFields(ControllingMatrix_PTT);
                UpdateGrSalesPriceRedLine(TempControllingMatrix_LTT, GrossSalesPriceRedLine_LT, true);
                DialogMgt_LC.UpdateDialog(0);
            until ControllingMatrix_PTT.Next() = 0;
        DialogMgt_LC.CloseDialog();

        if ControllingMatrix_PTT.Get(MatrixEntryNo_L) then;
    end;

    /// <summary>
    /// CheckIfNewPriceIsZero.
    /// </summary>
    /// <param name="ControllingMatrix_PTT">Temporary VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIfNewPriceIsZero(var ControllingMatrix_PTT: Record "BET FN In Season Ctrlg Mtx" temporary): Boolean
    var
        TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
    begin
        ControllingMatrix_PTT.SetFilter("New Gr. Sales Price", '%1', 0);
        exit(not TempControllingMatrix_LTT.IsEmpty());
    end;

    /// <summary>
    /// CreateGrossSalesPriceReductions.
    /// </summary>
    /// <param name="ControllingMatrix_PTT">Temporary VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="CompressionType_P">Option "Item Category",Item,"Item Colour",SKU.</param>
    /// <param name="HideValidationDialog_P">Boolean.</param>
    procedure CreateGrossSalesPriceReductions(var ControllingMatrix_PTT: Record "BET FN In Season Ctrlg Mtx" temporary; CompressionType_P: Option "Item Category",Item,"Item Colour",SKU; HideValidationDialog_P: Boolean)
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateTxt: Label 'Calculate';
    begin
        DialogMgt_LC.OpenDialog(ControllingMatrix_PTT.Count(), CalculateTxt);
        if ControllingMatrix_PTT.Find('-') then
            repeat
                CallCreateReduction(ControllingMatrix_PTT, CompressionType_P, HideValidationDialog_P);
                DialogMgt_LC.UpdateDialog(0);
            until ControllingMatrix_PTT.Next() = 0;
        DialogMgt_LC.CloseDialog();
    end;

    /// <summary>
    /// SetHideDialog.
    /// </summary>
    /// <param name="Set_P">Boolean.</param>
    procedure SetHideDialog(Set_P: Boolean)
    begin
        HideDialog_G := Set_P;
    end;

    /// <summary>
    /// CalcCurrInventory.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="Colour_P">Code[35].</param>
    /// <param name="LocationFilter_P">Text.</param>
    /// <param name="CompanyFilter_P">Text.</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcCurrInventory(ItemNo_P: Code[20]; Colour_P: Code[35]; LocationFilter_P: Text; CompanyFilter_P: Text): Decimal
    var
        InSeasonItemTracking_LT: Record "BET FN In Season Item Trkg";
    begin
        InSeasonItemTracking_LT.Reset();
        InSeasonItemTracking_LT.SetCurrentKey("Item No.", "Colour Code", "Location Code");
        InSeasonItemTracking_LT.SetFilter("Company Name", CompanyFilter_P);
        InSeasonItemTracking_LT.SetRange("Item No.", ItemNo_P);
        InSeasonItemTracking_LT.SetFilter("Colour Code", Colour_P);
        InSeasonItemTracking_LT.SetFilter("Location Code", LocationFilter_P);

        if not InSeasonItemTracking_LT.IsEmpty() then
            InSeasonItemTracking_LT.CalcSums("Inventory Modification");

        exit(InSeasonItemTracking_LT."Inventory Modification");
    end;

    /// <summary>
    /// CalcProfit.
    /// </summary>
    /// <param name="GrossSalesProfit_P">VAR Decimal.</param>
    /// <param name="CurrentGrossSalesPr_P">Decimal.</param>
    /// <param name="UnitCost_P">Decimal.</param>
    procedure CalcProfit(var GrossSalesProfit_P: Decimal; CurrentGrossSalesPr_P: Decimal; UnitCost_P: Decimal)
    begin
        //ACHTUNG: Statt CalcProfit direkt nur noch GetGrossSalesProfit aufrufen!

        if CurrentGrossSalesPr_P = 0 then
            GrossSalesProfit_P := 0
        else
            GrossSalesProfit_P := Round((CurrentGrossSalesPr_P - UnitCost_P) / CurrentGrossSalesPr_P * 100, 0.1);
    end;

    procedure CallInitSpaceLine(NextLineNo_P: Integer; var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    begin
        InitSpaceLine(NextLineNo_P, ControllingMatrix_PT);
    end;

    local procedure InitSpaceLine(NextLineNo_P: Integer; var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    begin
        ControllingMatrix_PT.Init();
        ControllingMatrix_PT."Entry No." := NextLineNo_P;
        ControllingMatrix_PT."Line Type" := ControllingMatrix_PT."Line Type"::Spaceline;
        ControllingMatrix_PT."Season Type" := ControllingMatrix_PT."Season Type"::" ";
        ControllingMatrix_PT.Insert();
    end;

    procedure CallInsertBufferMatrixLine(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; NextLineNo_P: Integer; SourceType_P: Integer; SourceCode1_P: Code[20]; SourceCode2_P: Code[20]; Year_P: Integer; CalenderWeek_P: Integer; Summarized_P: Boolean; LocationFilter_P: Text)
    begin
        InsertBufferMatrixLine(ControllingMatrix_PT, NextLineNo_P, SourceType_P, SourceCode1_P, SourceCode2_P, Year_P, CalenderWeek_P, Summarized_P, LocationFilter_P);
    end;

    local procedure InsertBufferMatrixLine(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; NextLineNo_P: Integer; SourceType_P: Integer; SourceCode1_P: Code[20]; SourceCode2_P: Code[20]; Year_P: Integer; CalenderWeek_P: Integer; Summarized_P: Boolean; LocationFilter_P: Text)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        Reduced_L: Boolean;
        FromDateByMovement_L: Date;
        RefDate_L: Date;
        EndingInventorySum_L: Decimal;
        ProposeGrossSalesPrice_L: Decimal;
        StartingInventorySum_L: Decimal;
        FieldNo_L: Integer;
        Index_L: Integer;
        LastWeek_L: Integer;
        LastWeekYear_L: Integer;
        TotalNoOfWeeks_L: Integer;
        PriceGroupCode: Code[10];
    begin
        PriceGroupCode := CopyStr(ControllingMatrix_PT.GetFilter("Price Group Filter"), 1, MaxStrLen(PriceGroupCode));    // save price group code
        ControllingMatrix_PT.Init();
        ControllingMatrix_PT."Entry No." := NextLineNo_P;
        ControllingMatrix_PT."Price Group Filter" := PriceGroupCode;    // restore price group code

        case SourceType_P of
            Database::"Item Category":
                begin
                    ControllingMatrix_PT."Source Type" := Database::"Item Category";
                    ControllingMatrix_PT."Source Code 1" := SourceCode1_P;
                    ItemCategory_LT.Get(SourceCode1_P);
                    ControllingMatrix_PT."Line Type" := ControllingMatrix_PT."Line Type"::"Item Category";
                    ControllingMatrix_PT."Item Category Code" := ItemCategory_LT.Code;
                    ControllingMatrix_PT.Description := ItemCategory_LT.Description;
                end;

            Database::Item:
                begin
                    ControllingMatrix_PT."Source Type" := Database::Item;
                    ControllingMatrix_PT."Source Code 1" := SourceCode1_P;
                    Item_LT.Get(SourceCode1_P);

                    ControllingMatrix_PT.Validate("Item No.", Item_LT."No.");
                    ControllingMatrix_PT."Line Type" := ControllingMatrix_PT."Line Type"::Item;
                    ControllingMatrix_PT.Description := Item_LT.Description;
                    ControllingMatrix_PT.Brand := Item_LT."BET FN Brand";
                    ControllingMatrix_PT.NOS := Item_LT."BET FN NOS";
                    ControllingMatrix_PT."Vendor Item No. 50" := Item_LT."Vendor Item No.";
                end;

            Database::"BET FN Colours Assigned":
                begin
                    ControllingMatrix_PT."Source Type" := Database::"BET FN Colours Assigned";
                    ControllingMatrix_PT."Source Code 1" := SourceCode1_P;
                    ControllingMatrix_PT."Source Code 2" := SourceCode2_P;
                    Item_LT.Get(SourceCode1_P);
                    ColoursAssigned_LT.Get(SourceCode1_P, SourceCode2_P);

                    ControllingMatrix_PT.Validate("Item No.", ColoursAssigned_LT."Item No.");
                    ControllingMatrix_PT.Validate("Colour Code", ColoursAssigned_LT."Colour Code");
                    ControllingMatrix_PT."Line Type" := ControllingMatrix_PT."Line Type"::"Item Colour";
                    ControllingMatrix_PT."Colour Text" := ColoursAssigned_LT."Colour Description";
                    ControllingMatrix_PT.Description := Item_LT.Description;
                    ControllingMatrix_PT.Brand := Item_LT."BET FN Brand";
                    ControllingMatrix_PT.NOS := Item_LT."BET FN NOS";
                    ControllingMatrix_PT."Vendor Item No. 50" := Item_LT."Vendor Item No.";
                end;
        end;

        if CalcMode_G = CalcMode_G::View then begin
            LastWeek_L := Date2DWY(CalcDate('<0W>', WorkDate()), 2);
            LastWeekYear_L := Date2DWY(CalcDate('<0W>', WorkDate()), 3);
            ControllingMatrix_PT."Sales Qty. Curr. Calendar Week" := CalcLastWeekSales(ControllingMatrix_PT,
                                                                                       LastWeekYear_L,
                                                                                       LastWeek_L);

            LastWeek_L := Date2DWY(CalcDate('<-1W>', WorkDate()), 2);
            LastWeekYear_L := Date2DWY(CalcDate('<-1W>', WorkDate()), 3);
            ControllingMatrix_PT."Sales Qty. Last Calendar Week" := CalcLastWeekSales(ControllingMatrix_PT,
                                                                                      LastWeekYear_L,
                                                                                      LastWeek_L);
            Clear(RecRef_LTR);
            Clear(Index_L);
            RecRef_LTR.GetTable(ControllingMatrix_PT);
            Index_L := 1;
            for FieldNo_L := ControllingMatrix_PT.FieldNo("2Sales Qty. Last Calendar Week") to
                             ControllingMatrix_PT.FieldNo("4Sales Qty. Last Calendar Week") do begin
                Index_L += 1;
                LastWeek_L := Date2DWY(CalcDate('<-' + Format(Index_L) + 'W>', WorkDate()), 2);
                LastWeekYear_L := Date2DWY(CalcDate('<-' + Format(Index_L) + 'W>', WorkDate()), 3);
                FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                FieldRef_L.Value(CalcLastWeekSales(ControllingMatrix_PT, LastWeekYear_L, LastWeek_L));
                RecRef_LTR.SetTable(ControllingMatrix_PT);
            end;
        end;

        ControllingMatrix_PT.Year := Year_P;
        ControllingMatrix_PT."Calendar Week" := CalenderWeek_P;
        if not Summarized_P then begin
            TotalNoOfWeeks_L := CalcTotalCalendarWeeks(GetFromDate(ControllingMatrix_PT."Calendar Week", ControllingMatrix_PT.Year));
            ControllingMatrix_PT."From Date" := GetFromDate(ControllingMatrix_PT."Calendar Week", ControllingMatrix_PT.Year);
        end else begin
            Clear(FromDateByMovement_L);
            FromDateByMovement_L := GetFromDateByFirstMovement(ControllingMatrix_PT."Item Category Code",
                                                               ControllingMatrix_PT."Item No.",
                                                               ControllingMatrix_PT."Colour Code",
                                                               ControllingMatrix_PT.GetFilter("Company Filter"),
                                                               LocationFilter_P);
            TotalNoOfWeeks_L := CalcTotalCalendarWeeks(FromDateByMovement_L);
            ControllingMatrix_PT."From Date" := FromDateByMovement_L;
        end;
        ControllingMatrix_PT."To Date" := GetToDate(ControllingMatrix_PT."Calendar Week", ControllingMatrix_PT.Year);
        ControllingMatrix_PT."First Receipt Date" := GetFirstReceiptDate(Item_LT, ColoursAssigned_LT."Colour Code");
        RefDate_L := ControllingMatrix_PT."First Receipt Date";
        if RefDate_L <> 0D then
            ControllingMatrix_PT."Week No." := Round((ControllingMatrix_PT."To Date" - RefDate_L) / 7, 1, '<') + 1;

        if ControllingMatrix_PT."Week No." < 0 then
            ControllingMatrix_PT."Week No." := 0;

        ControllingMatrix_PT."Total Sales Quantity" := CalcSales(ControllingMatrix_PT, true, Summarized_P, LocationFilter_P, false);
        ControllingMatrix_PT."Cumulated Sales Qty." := CalcSales(ControllingMatrix_PT, false, Summarized_P, LocationFilter_P, false);
        ControllingMatrix_PT."Total Sales Quantity (IC)" := CalcSales(ControllingMatrix_PT, true, Summarized_P, LocationFilter_P, true);
        ControllingMatrix_PT."Total Ending Inventory" := CalcInventory(ControllingMatrix_PT, false, Summarized_P, LocationFilter_P);
        ControllingMatrix_PT."Total Starting Inventory" := ControllingMatrix_PT."Total Sales Quantity" + ControllingMatrix_PT."Total Ending Inventory";
        StartingInventorySum_L := StartingInventorySum_L + ControllingMatrix_PT."Total Starting Inventory";
        EndingInventorySum_L := EndingInventorySum_L + ControllingMatrix_PT."Total Ending Inventory";
        ControllingMatrix_PT."Cumulated Starting Inventory" := StartingInventorySum_L;
        ControllingMatrix_PT."Cumulated Ending Inventory" := EndingInventorySum_L;
        ControllingMatrix_PT."No. of Calendar Weeks" := TotalNoOfWeeks_L;
        if ((ControllingMatrix_PT."Total Starting Inventory" + ControllingMatrix_PT."Total Ending Inventory") <> 0) and (TotalNoOfWeeks_L <> 0) then
            ControllingMatrix_PT."Weekly Stock Turnover" := (ControllingMatrix_PT."Total Sales Quantity" /
                                                            ((ControllingMatrix_PT."Total Starting Inventory" + ControllingMatrix_PT."Total Ending Inventory") / 2)) * TotalNoOfWeeks_L;

        if (ControllingMatrix_PT."Cumulated Sales Qty." <> ControllingMatrix_PT."Total Ending Inventory") and
           ((ControllingMatrix_PT."Total Ending Inventory" + ControllingMatrix_PT."Cumulated Sales Qty." + ControllingMatrix_PT."Total Ending Inventory") <> 0) and
            (ControllingMatrix_PT."Week No." <> 0) and (TotalNoOfWeeks_L <> 0)
        then
            ControllingMatrix_PT."Total Stock Turnover" := (ControllingMatrix_PT."Cumulated Sales Qty." / ControllingMatrix_PT."Week No." * TotalNoOfWeeks_L) /
                                                           ((ControllingMatrix_PT."Total Ending Inventory" + ControllingMatrix_PT."Cumulated Sales Qty." +
                                                             ControllingMatrix_PT."Total Ending Inventory") / 2);

        ControllingMatrix_PT."Branch Ending Inventory" := CalcInventory(ControllingMatrix_PT, true, Summarized_P, LocationFilter_P);
        ControllingMatrix_PT."Branch Receipts" := CalcReceipts(ControllingMatrix_PT, true, Summarized_P, LocationFilter_P);
        ControllingMatrix_PT."Transfer Receipt Qty. Branch" := CalcTransferReceipts(ControllingMatrix_PT, true, Summarized_P, false, LocationFilter_P) +
                                                               ControllingMatrix_PT."Branch Receipts";
        ControllingMatrix_PT."Transfer Receipt Qty. Whse." := CalcTransferReceipts(ControllingMatrix_PT, false, Summarized_P, true, LocationFilter_P);
        ControllingMatrix_PT."No. of Branches with Inventory" := CalcNoOfBranches(ControllingMatrix_PT, LocationFilter_P);
        ControllingMatrix_PT."Total Receipts" := CalcReceipts(ControllingMatrix_PT, false, Summarized_P, LocationFilter_P);

        if ControllingMatrix_PT."Total Starting Inventory" <> 0 then
            ControllingMatrix_PT."Weekly Sales Rate" := (ControllingMatrix_PT."Total Sales Quantity" / ControllingMatrix_PT."Total Starting Inventory") * 100;

        if (ControllingMatrix_PT."Cumulated Sales Qty." + ControllingMatrix_PT."Total Ending Inventory") <> 0 then
            ControllingMatrix_PT."Total Sales Rate" := (ControllingMatrix_PT."Cumulated Sales Qty." / (ControllingMatrix_PT."Cumulated Sales Qty." + ControllingMatrix_PT."Total Ending Inventory")) * 100;

        //Abschriften
        GetReductionDates(ControllingMatrix_PT."Item No.",
                          ControllingMatrix_PT."Colour Code",
                          ControllingMatrix_PT."First Reduction Date",
                          ControllingMatrix_PT."Gr. Sales Pr. after first Red.",
                          ControllingMatrix_PT."Second Reduction Date",
                          ControllingMatrix_PT."Gr. Sales Pr. after sec. Red.",
                          ControllingMatrix_PT.Reduced,
                          ControllingMatrix_PT."First Gross Sales Price",
                          ControllingMatrix_PT."From Date",
                          ControllingMatrix_PT."To Date",
                          Summarized_P,
                          Reduced_L);

        if not Reduced_L then
            ControllingMatrix_PT."First Gross Sales Price" := GetFirstSalesPriceLine(Item_LT, ColoursAssigned_LT."Colour Code");

        ControllingMatrix_PT."Current Gr. Sales Price" := GetSalesPrice(Item_LT, ColoursAssigned_LT."Colour Code", ControllingMatrix_PT."To Date");


        if not CheckIsPriceLinePrice(Item_LT, ColoursAssigned_LT."Colour Code", ControllingMatrix_PT."Current Gr. Sales Price") then
            ControllingMatrix_PT."Current Gr. Sales Price" := ControllingMatrix_PT."First Gross Sales Price";

        ControllingMatrix_PT.Ordered := GetOpenOrders(Item_LT, ColoursAssigned_LT."Colour Code", ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
        ControllingMatrix_PT.Restacked := GetRestacking();
        UpdateMeasureActive(ControllingMatrix_PT, ColoursAssigned_LT."Colour Code");

        if CalledFromPriceManagement_G then begin
            LastWeek_L := Date2DWY(CalcDate('<-1W>', WorkDate()), 2);
            LastWeekYear_L := Date2DWY(CalcDate('<-1W>', WorkDate()), 3);
            ControllingMatrix_PT."Sales Qty. Last Calendar Week" := CalcLastWeekSales(ControllingMatrix_PT,
                                                                                      LastWeekYear_L,
                                                                                      LastWeek_L);
            if ControllingMatrix_PT."Sales Qty. Last Calendar Week" <> 0 then
                ControllingMatrix_PT."Current Rest Range in Weeks" := Round(ControllingMatrix_PT."Total Ending Inventory" / ControllingMatrix_PT."Sales Qty. Last Calendar Week", 1, '>');
        end else
            if (ControllingMatrix_PT."Total Sales Quantity" <> 0) and (ControllingMatrix_PT."From Date" <> 0D) then
                ControllingMatrix_PT."Current Rest Range in Weeks" := Round(ControllingMatrix_PT."Total Ending Inventory" / (ControllingMatrix_PT."Total Sales Quantity" /
                                                                           (ControllingMatrix_PT."To Date" - ControllingMatrix_PT."From Date" + 1)) / 7, 0.1);

        ControllingMatrix_PT."Reference Price" := GetPurchRefPrice(Item_LT, ColoursAssigned_LT."Colour Code", ControllingMatrix_PT);
        if ControllingMatrix_PT."Current Gr. Sales Price" <> 0 then
            ControllingMatrix_PT."Realized Calculation" := (ControllingMatrix_PT."Current Gr. Sales Price" - ControllingMatrix_PT."Reference Price") / ControllingMatrix_PT."Current Gr. Sales Price" * 100;

        ControllingMatrix_PT."Cumul. Realized Calculation" := CalcCumulRealizedCalculation(ControllingMatrix_PT);

        //Abschriften
        if CheckIfRedExist(ControllingMatrix_PT,
                           ControllingMatrix_PT."Gr. Sales Price Red Doc. No.",
                           ControllingMatrix_PT."Gr. Sales Price Red Line No.",
                           ProposeGrossSalesPrice_L)
        then begin
            ControllingMatrix_PT."New Gr. Sales Price" := ProposeNewGrSalesPrice_G;
            ControllingMatrix_PT."Total Reduction Amount" := ControllingMatrix_PT."Total Ending Inventory" * (ControllingMatrix_PT."Current Gr. Sales Price" - ControllingMatrix_PT."New Gr. Sales Price");
        end;

        ControllingMatrix_PT."Last Reduction Date" := GetLastReductionDate(ControllingMatrix_PT);
        ControllingMatrix_PT."Purchase Amount Sales (LCY)" := ControllingMatrix_PT."Reference Price" * ControllingMatrix_PT."Total Sales Quantity";
        ControllingMatrix_PT."Sales Amount (LCY)" := ControllingMatrix_PT."Current Gr. Sales Price" * ControllingMatrix_PT."Total Sales Quantity";
        ControllingMatrix_PT."Warehouse Ending Iventory" := ControllingMatrix_PT."Total Ending Inventory" - ControllingMatrix_PT."Branch Ending Inventory";

        ControllingMatrix_PT."Item Runtime Since" := CalcItemRuntime(ControllingMatrix_PT);

        SetLastReceiptValues(ControllingMatrix_PT);

        if CalcMode_G = CalcMode_G::View then begin
            Clear(FieldNo_L);
            Clear(RecRef_LTR);
            RecRef_LTR.GetTable(ControllingMatrix_PT);
            Index_L := -1;
            for FieldNo_L := ControllingMatrix_PT.FieldNo("Exp. Shipment Cur. Month") to
                              ControllingMatrix_PT.FieldNo("Exp. Shipment o.t.n. Month")
            do begin
                Index_L += 1;
                FieldRef_L := RecRef_LTR.Field(FieldNo_L);
                FieldRef_L.Value(CalcExpShipment(ControllingMatrix_PT,
                                                 CalcDate('<+' + Format(Index_L) + 'M>', WorkDate())));
                RecRef_LTR.SetTable(ControllingMatrix_PT);
            end;

            ControllingMatrix_PT."Exp. Shipment Foll. Month" := CalcExpShipmentFollMonths(ControllingMatrix_PT,
                                                                                          CalcDate('<+3M>', WorkDate()));
        end;

        ControllingMatrix_PT."Av. Gr. SalesPr. (all colours)" := GetAverageGrSalesPriceAllColours(ControllingMatrix_PT."Item No.");
        ControllingMatrix_PT."Gross Sales Profit %" := GetGrossSalesProfit(ControllingMatrix_PT);

        GetCampaign(ControllingMatrix_PT);
        MarkCurrentLine(ControllingMatrix_PT);
        ControllingMatrix_PT.Insert();
    end;

    local procedure CalcSales(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; Weekly_P: Boolean; Summarized_P: Boolean; LocationFilter_P: Text; CalcIC_P: Boolean): Decimal
    var
        GetInSeasonPerItem_LQ: Query "BET FN In Season Item";
        GetInSeasonPerItemCategory_LQ: Query "BET FN In Season Item Cat";
        GetInSeasonPerItemColour_LQ: Query "BET FN In Season Item Colr";
        Sale_L: Decimal;
    begin
        Clear(Sale_L);
        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    //ItemCategory_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItemCategory_LQ);
                    GetInSeasonPerItemCategory_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemCategory_LQ.SetRange(Item_Category_Code_Filter, InSeasonControllingMatrix_PT."Item Category Code");
                    GetInSeasonPerItemCategory_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then
                        if not Weekly_P then
                            GetInSeasonPerItemCategory_LQ.SetFilter(To_Date_Filter, '..%1', InSeasonControllingMatrix_PT."To Date")
                        else begin
                            GetInSeasonPerItemCategory_LQ.SetFilter(Year_Filter, Format(InSeasonControllingMatrix_PT.Year));
                            GetInSeasonPerItemCategory_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                        end;
                    if GetInSeasonPerItemCategory_LQ.Open() then
                        while GetInSeasonPerItemCategory_LQ.Read() do
                            if not CalcIC_P then
                                Sale_L += GetInSeasonPerItemCategory_LQ.Sum_Sales_Quantity
                            else
                                Sale_L += GetInSeasonPerItemCategory_LQ.Sum_Sales_Quantity_IC;
                    exit(Sale_L);
                end;

            Database::Item:
                begin
                    //Item_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItem_LQ);
                    GetInSeasonPerItem_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItem_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then
                        if not Weekly_P then
                            GetInSeasonPerItem_LQ.SetFilter(To_Date_Filter, '..%1', InSeasonControllingMatrix_PT."To Date")
                        else begin
                            GetInSeasonPerItem_LQ.SetFilter(Year_Filter, Format(InSeasonControllingMatrix_PT.Year));
                            GetInSeasonPerItem_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                        end;
                    if GetInSeasonPerItem_LQ.Open() then begin
                        while GetInSeasonPerItem_LQ.Read() do
                            if not CalcIC_P then
                                Sale_L += GetInSeasonPerItem_LQ.Sum_Sales_Quantity
                            else
                                Sale_L += GetInSeasonPerItem_LQ.Sum_Sales_Quantity_IC;
                        exit(Sale_L);
                    end;
                end;

            Database::"BET FN Colours Assigned":
                begin
                    Clear(GetInSeasonPerItemColour_LQ);
                    GetInSeasonPerItemColour_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemColour_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItemColour_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT."Colour Code");
                    GetInSeasonPerItemColour_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then
                        if not Weekly_P then
                            GetInSeasonPerItemColour_LQ.SetFilter(To_Date_Filter, '..%1', InSeasonControllingMatrix_PT."To Date")
                        else begin
                            GetInSeasonPerItemColour_LQ.SetFilter(Year_Filter, Format(InSeasonControllingMatrix_PT.Year));
                            GetInSeasonPerItemColour_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                        end;
                    if GetInSeasonPerItemColour_LQ.Open() then begin
                        while GetInSeasonPerItemColour_LQ.Read() do
                            if not CalcIC_P then
                                Sale_L += GetInSeasonPerItemColour_LQ.Sum_Sales_Quantity
                            else
                                Sale_L += GetInSeasonPerItemColour_LQ.Sum_Sales_Quantity_IC;
                        exit(Sale_L);
                    end;
                end;
        end;


        exit(0);
    end;

    local procedure CalcLastWeekSales(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; Year_P: Integer; Week_P: Integer): Decimal
    var
        GetInSeasonPerItem_LQ: Query "BET FN In Season Item";
        GetInSeasonPerItemCategory_LQ: Query "BET FN In Season Item Cat";
        GetInSeasonPerItemColour_LQ: Query "BET FN In Season Item Colr";
        WeekSale_L: Decimal;
    begin
        Clear(WeekSale_L);
        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    //ItemCategory_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItemCategory_LQ);
                    GetInSeasonPerItemCategory_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemCategory_LQ.SetRange(Item_Category_Code_Filter, InSeasonControllingMatrix_PT."Item Category Code");
                    GetInSeasonPerItemCategory_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Year_Filter, Format(Year_P));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Calendar_Week_Filter, Format(Week_P));
                    if GetInSeasonPerItemCategory_LQ.Open() then
                        while GetInSeasonPerItemCategory_LQ.Read() do
                            WeekSale_L += GetInSeasonPerItemCategory_LQ.Sum_Sales_Quantity;
                    exit(WeekSale_L);
                end;

            Database::Item:
                begin
                    //Item_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItem_LQ);
                    GetInSeasonPerItem_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItem_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Location_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Location Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Year_Filter, Format(Year_P));
                    GetInSeasonPerItem_LQ.SetFilter(Calendar_Week_Filter, Format(Week_P));
                    if GetInSeasonPerItem_LQ.Open() then
                        while GetInSeasonPerItem_LQ.Read() do
                            WeekSale_L += GetInSeasonPerItem_LQ.Sum_Sales_Quantity;
                    exit(WeekSale_L);
                end;

            Database::"BET FN Colours Assigned":
                begin
                    //ColoursAssigned_LT.Get(SourceCode1_P,SourceCode2_P);
                    Clear(GetInSeasonPerItemColour_LQ);
                    GetInSeasonPerItemColour_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemColour_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItemColour_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT."Colour Code");
                    GetInSeasonPerItemColour_LQ.SetFilter(Location_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Location Filter"));
                    GetInSeasonPerItemColour_LQ.SetFilter(Year_Filter, Format(Year_P));
                    GetInSeasonPerItemColour_LQ.SetFilter(Calendar_Week_Filter, Format(Week_P));
                    if GetInSeasonPerItemColour_LQ.Open() then
                        while GetInSeasonPerItemColour_LQ.Read() do
                            WeekSale_L += GetInSeasonPerItemColour_LQ.Sum_Sales_Quantity;
                    exit(WeekSale_L);
                end;
        end;

        exit(0);
    end;

    local procedure CalcInventory(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; BranchesOnly_P: Boolean; Summarized_P: Boolean; LocationFilter_P: Text): Decimal
    var
        Location_LT: Record Location;
        GetInSeasonPerItem_LQ: Query "BET FN In Season Item";
        GetInSeasonPerItemCategory_LQ: Query "BET FN In Season Item Cat";
        GetInSeasonPerItemColour_LQ: Query "BET FN In Season Item Colr";
        Inventory_L: Decimal;
        SubFilter_L: Text;
    begin
        Clear(Inventory_L);
        Location_LT.Reset();
        Location_LT.SetRange("BET FN Advice Location", true);
        if Location_LT.FindFirst() then begin
            SubFilter_L := '<>' + Location_LT.Code;
            if LocationFilter_P <> '' then
                LocationFilter_P := SubFilter_L + '&' + LocationFilter_P
            else
                LocationFilter_P := SubFilter_L;
        end;

        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    //ItemCategory_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItemCategory_LQ);
                    GetInSeasonPerItemCategory_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemCategory_LQ.SetRange(Item_Category_Code_Filter, InSeasonControllingMatrix_PT."Item Category Code");
                    GetInSeasonPerItemCategory_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then
                        GetInSeasonPerItemCategory_LQ.SetFilter(To_Date_Filter, '..%1', InSeasonControllingMatrix_PT."To Date");
                    if BranchesOnly_P then
                        GetInSeasonPerItemCategory_LQ.SetRange(Is_Branch_Filter, true);

                    if GetInSeasonPerItemCategory_LQ.Open() then begin
                        while GetInSeasonPerItemCategory_LQ.Read() do
                            Inventory_L += GetInSeasonPerItemCategory_LQ.Sum_Inventory_Modification;
                        GetInSeasonPerItemCategory_LQ.Close();
                        exit(Inventory_L);
                    end;
                end;

            Database::Item:
                begin
                    //Item_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItem_LQ);
                    GetInSeasonPerItem_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItem_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then
                        GetInSeasonPerItem_LQ.SetFilter(To_Date_Filter, '..%1', InSeasonControllingMatrix_PT."To Date");

                    if BranchesOnly_P then
                        GetInSeasonPerItem_LQ.SetRange(Is_Branch_Filter, true);

                    if GetInSeasonPerItem_LQ.Open() then
                        while GetInSeasonPerItem_LQ.Read() do
                            Inventory_L += GetInSeasonPerItem_LQ.Sum_Inventory_Modification;
                    exit(Inventory_L);
                end;

            Database::"BET FN Colours Assigned":
                begin
                    Clear(GetInSeasonPerItemColour_LQ);
                    GetInSeasonPerItemColour_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemColour_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItemColour_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT."Colour Code");
                    GetInSeasonPerItemColour_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then
                        GetInSeasonPerItemColour_LQ.SetFilter(To_Date_Filter, '..%1', InSeasonControllingMatrix_PT."To Date");

                    if BranchesOnly_P then
                        GetInSeasonPerItemColour_LQ.SetRange(Is_Branch_Filter, true);

                    if GetInSeasonPerItemColour_LQ.Open() then
                        while GetInSeasonPerItemColour_LQ.Read() do
                            Inventory_L += GetInSeasonPerItemColour_LQ.Sum_Inventory_Modification;
                    exit(Inventory_L);
                end;
        end;

        exit(0);
    end;

    local procedure CalcReceipts(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; BranchesOnly_P: Boolean; Summarized_P: Boolean; LocationFilter_P: Text): Decimal
    var
        GetInSeasonPerItem_LQ: Query "BET FN In Season Item";
        GetInSeasonPerItemCategory_LQ: Query "BET FN In Season Item Cat";
        GetInSeasonPerItemColour_LQ: Query "BET FN In Season Item Colr";
        Receipts_L: Decimal;
    begin
        Clear(Receipts_L);
        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    //ItemCategory_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItemCategory_LQ);
                    GetInSeasonPerItemCategory_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemCategory_LQ.SetRange(Item_Category_Code_Filter, InSeasonControllingMatrix_PT."Item Category Code");
                    GetInSeasonPerItemCategory_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then begin
                        GetInSeasonPerItemCategory_LQ.SetFilter(Year_Filter, Format(InSeasonControllingMatrix_PT.Year));
                        GetInSeasonPerItemCategory_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                    end;
                    if BranchesOnly_P then
                        GetInSeasonPerItemCategory_LQ.SetRange(Is_Branch_Filter, true);
                    if GetInSeasonPerItemCategory_LQ.Open() then
                        while GetInSeasonPerItemCategory_LQ.Read() do
                            Receipts_L += (GetInSeasonPerItemCategory_LQ.Sum_Purchase_Quantity + GetInSeasonPerItemCategory_LQ.Sum_Pos_Adjmt_Quantity);
                    exit(Receipts_L);
                end;

            Database::Item:
                begin
                    //Item_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItem_LQ);
                    GetInSeasonPerItem_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItem_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then begin
                        GetInSeasonPerItem_LQ.SetFilter(Year, Format(InSeasonControllingMatrix_PT.Year));
                        GetInSeasonPerItem_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                    end;
                    if BranchesOnly_P then
                        GetInSeasonPerItem_LQ.SetRange(Is_Branch_Filter, true);
                    if GetInSeasonPerItem_LQ.Open() then
                        while GetInSeasonPerItem_LQ.Read() do
                            Receipts_L += (GetInSeasonPerItem_LQ.Sum_Purchase_Quantity + GetInSeasonPerItem_LQ.Sum_Pos_Adjmt_Quantity);
                    exit(Receipts_L);
                end;

            Database::"BET FN Colours Assigned":
                begin
                    Clear(GetInSeasonPerItemColour_LQ);
                    GetInSeasonPerItemColour_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemColour_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItemColour_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT."Colour Code");
                    GetInSeasonPerItemColour_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then begin
                        GetInSeasonPerItemColour_LQ.SetFilter(Year, Format(InSeasonControllingMatrix_PT.Year));
                        GetInSeasonPerItemColour_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                    end;
                    if BranchesOnly_P then
                        GetInSeasonPerItemColour_LQ.SetRange(Is_Branch_Filter, true);
                    if GetInSeasonPerItemColour_LQ.Open() then
                        while GetInSeasonPerItemColour_LQ.Read() do
                            Receipts_L += (GetInSeasonPerItemColour_LQ.Sum_Purchase_Quantity + GetInSeasonPerItemColour_LQ.Sum_Pos_Adjmt_Quantity);
                    exit(Receipts_L);
                end;
        end;

        exit(0);
    end;

    local procedure CalcTransferReceipts(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; BranchesOnly_P: Boolean; Summarized_P: Boolean; CentralWhseOnly_P: Boolean; LocationFilter_P: Text): Decimal
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        GetInSeasonPerItem_LQ: Query "BET FN In Season Item";
        GetInSeasonPerItemCategory_LQ: Query "BET FN In Season Item Cat";
        GetInSeasonPerItemColour_LQ: Query "BET FN In Season Item Colr";
        Transfers_L: Decimal;
    begin
        Clear(Transfers_L);
        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    //ItemCategory_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItemCategory_LQ);
                    GetInSeasonPerItemCategory_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemCategory_LQ.SetRange(Item_Category_Code_Filter, InSeasonControllingMatrix_PT."Item Category Code");
                    GetInSeasonPerItemCategory_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then begin
                        GetInSeasonPerItemCategory_LQ.SetFilter(Year_Filter, Format(InSeasonControllingMatrix_PT.Year));
                        GetInSeasonPerItemCategory_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                    end;
                    if BranchesOnly_P then
                        GetInSeasonPerItemCategory_LQ.SetRange(Is_Branch_Filter, true);
                    if CentralWhseOnly_P then begin
                        FashionSetup_LT.Get();
                        GetInSeasonPerItemCategory_LQ.SetFilter(Location_Code_Filter, GetLocationFilterFromMainWhse());
                    end;
                    if GetInSeasonPerItemCategory_LQ.Open() then
                        while GetInSeasonPerItemCategory_LQ.Read() do
                            Transfers_L += GetInSeasonPerItemCategory_LQ.Sum_Transfer_Receipt_Qty;
                    exit(Transfers_L);
                end;

            Database::Item:
                begin
                    //Item_LT.Get(SourceCode1_P);
                    Clear(GetInSeasonPerItem_LQ);
                    GetInSeasonPerItem_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItem_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then begin
                        GetInSeasonPerItem_LQ.SetFilter(Year, Format(InSeasonControllingMatrix_PT.Year));
                        GetInSeasonPerItem_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                    end;
                    if BranchesOnly_P then
                        GetInSeasonPerItem_LQ.SetRange(Is_Branch_Filter, true);
                    if CentralWhseOnly_P then begin
                        FashionSetup_LT.Get();
                        GetInSeasonPerItem_LQ.SetFilter(Location_Code_Filter, GetLocationFilterFromMainWhse());
                    end;
                    if GetInSeasonPerItem_LQ.Open() then
                        while GetInSeasonPerItem_LQ.Read() do
                            Transfers_L += GetInSeasonPerItem_LQ.Sum_Transfer_Receipt_Qty;
                    exit(Transfers_L);
                end;

            Database::"BET FN Colours Assigned":
                begin
                    Clear(GetInSeasonPerItemColour_LQ);
                    GetInSeasonPerItemColour_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemColour_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItemColour_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT."Colour Code");
                    GetInSeasonPerItemColour_LQ.SetFilter(Location_Code_Filter, LocationFilter_P);
                    if not Summarized_P then begin
                        GetInSeasonPerItemColour_LQ.SetFilter(Year, Format(InSeasonControllingMatrix_PT.Year));
                        GetInSeasonPerItemColour_LQ.SetFilter(Calendar_Week_Filter, Format(InSeasonControllingMatrix_PT."Calendar Week"));
                    end;
                    if BranchesOnly_P then
                        GetInSeasonPerItemColour_LQ.SetRange(Is_Branch_Filter, true);
                    if CentralWhseOnly_P then begin
                        FashionSetup_LT.Get();
                        GetInSeasonPerItemColour_LQ.SetFilter(Location_Code_Filter, GetLocationFilterFromMainWhse());
                    end;
                    if GetInSeasonPerItemColour_LQ.Open() then
                        while GetInSeasonPerItemColour_LQ.Read() do
                            Transfers_L += GetInSeasonPerItemColour_LQ.Sum_Transfer_Receipt_Qty;
                    exit(Transfers_L);
                end;
        end;
    end;

    local procedure CalcNoOfBranches(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; LocationFilter_P: Text): Integer
    var
        Location_LT: Record Location;
        GetInSeasonItemCol_Inv_LQ: Query "BET FN In Seas Item Colr Invt";
        GetInSeasonItemCat_Inv_LQ: Query "BET FN In Season Item Cat Invt";
        GetInSeasonItem_Inv_LQ: Query "BET FN In Season Item Invt";
        Counter_L: Integer;
    begin
        if not CalcNoOfBranches_G then
            exit;

        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    //ItemCategory_LT.Get(SourceCode1_P);
                    Clear(Counter_L);
                    Location_LT.Reset();
                    Location_LT.SetFilter(Code, LocationFilter_P);
                    Location_LT.SetRange("BET FN Shop", true);
                    Location_LT.SetRange("BET FN Main Warehouse", false);
                    Location_LT.SetRange("Use As In-Transit", false);
                    Location_LT.SetRange("BET FN Advice Location", false);
                    if Location_LT.FindSet() then begin
                        Clear(GetInSeasonItemCat_Inv_LQ);
                        GetInSeasonItemCat_Inv_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                        GetInSeasonItemCat_Inv_LQ.SetRange(Item_No_Filter, InSeasonControllingMatrix_PT."Item Category Code");
                        GetInSeasonItemCat_Inv_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                        GetInSeasonItemCat_Inv_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                        GetInSeasonItemCat_Inv_LQ.SetRange(To_Date_Filter, 0D, InSeasonControllingMatrix_PT."To Date");
                        repeat
                            GetInSeasonItemCat_Inv_LQ.SetRange(Location_Code_Filter, Location_LT.Code);
                            if GetInSeasonItemCat_Inv_LQ.Open() and GetInSeasonItemCat_Inv_LQ.Read() then
                                if GetInSeasonItemCat_Inv_LQ.Sum_Inventory_Modification > 0 then
                                    Counter_L += 1;
                        until Location_LT.Next() = 0;
                    end;
                    exit(Counter_L);
                end;

            Database::Item:
                begin
                    //Item_LT.Get(SourceCode1_P);
                    Clear(Counter_L);
                    Location_LT.Reset();
                    Location_LT.SetFilter(Code, LocationFilter_P);
                    Location_LT.SetRange("BET FN Shop", true);
                    Location_LT.SetRange("BET FN Main Warehouse", false);
                    Location_LT.SetRange("Use As In-Transit", false);
                    Location_LT.SetRange("BET FN Advice Location", false);
                    if Location_LT.FindSet() then begin
                        Clear(GetInSeasonItem_Inv_LQ);
                        GetInSeasonItem_Inv_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                        GetInSeasonItem_Inv_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                        GetInSeasonItem_Inv_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                        GetInSeasonItem_Inv_LQ.SetRange(To_Date_Filter, 0D, InSeasonControllingMatrix_PT."To Date");
                        repeat
                            GetInSeasonItem_Inv_LQ.SetRange(Location_Code_Filter, Location_LT.Code);
                            if GetInSeasonItem_Inv_LQ.Open() and GetInSeasonItem_Inv_LQ.Read() then
                                if GetInSeasonItem_Inv_LQ.Sum_Inventory_Modification > 0 then
                                    Counter_L += 1;
                        until Location_LT.Next() = 0;
                    end;
                    exit(Counter_L);
                end;

            Database::"BET FN Colours Assigned":
                begin
                    Clear(Counter_L);
                    Location_LT.Reset();
                    Location_LT.SetFilter(Code, LocationFilter_P);
                    Location_LT.SetRange("BET FN Shop", true);
                    Location_LT.SetRange("BET FN Main Warehouse", false);
                    Location_LT.SetRange("Use As In-Transit", false);
                    Location_LT.SetRange("BET FN Advice Location", false);
                    if Location_LT.FindSet() then begin
                        Clear(GetInSeasonItemCol_Inv_LQ);
                        GetInSeasonItemCol_Inv_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                        GetInSeasonItemCol_Inv_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                        GetInSeasonItemCol_Inv_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT."Colour Code");
                        GetInSeasonItemCol_Inv_LQ.SetRange(To_Date_Filter, 0D, InSeasonControllingMatrix_PT."To Date");
                        repeat
                            GetInSeasonItemCol_Inv_LQ.SetRange(Location_Code_Filter, Location_LT.Code);
                            if GetInSeasonItemCol_Inv_LQ.Open() and GetInSeasonItemCol_Inv_LQ.Read() then
                                if GetInSeasonItemCol_Inv_LQ.Sum_Inventory_Modification > 0 then
                                    Counter_L += 1;
                        until Location_LT.Next() = 0;
                    end;
                    exit(Counter_L);
                end;
        end;
        exit(0);
    end;

    local procedure CalcItemRuntime(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"): Decimal
    var
        GetInSeasonPerItemColDESC_LQ: Query "BET FN In Seas Item Colr Desc";
        GetInSeasonPerItem_LQ: Query "BET FN In Season Item";
        GetInSeasonPerItemCategory_LQ: Query "BET FN In Season Item Cat";
        GetInSeasonPerItemCatDESC_LQ: Query "BET FN In Season Item Cat Desc";
        GetInSeasonPerItemColour_LQ: Query "BET FN In Season Item Colr";
        GetInSeasonPerItemDESC_LQ: Query "BET FN In Season Item Desc";
        EndingDate_L: Date;
        StartingDate_L: Date;
    begin
        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    //Sortierung auf DESC Year und CW umgestellt
                    Clear(GetInSeasonPerItemCatDESC_LQ);
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemCatDESC_LQ.SetRange(Item_Category_Code_Filter, InSeasonControllingMatrix_PT."Item Category Code");
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    GetInSeasonPerItemCatDESC_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemCatDESC_LQ.TopNumberOfRows(1);
                    GetInSeasonPerItemCatDESC_LQ.Open();
                    if GetInSeasonPerItemDESC_LQ.Read() then
                        EndingDate_L := GetToDate(GetInSeasonPerItemCatDESC_LQ.Calendar_Week, GetInSeasonPerItemCatDESC_LQ.Year);

                    Clear(GetInSeasonPerItemCategory_LQ);
                    GetInSeasonPerItemCategory_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemCategory_LQ.SetRange(Item_Category_Code_Filter, InSeasonControllingMatrix_PT."Item Category Code");
                    GetInSeasonPerItemCategory_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    GetInSeasonPerItemCategory_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemCategory_LQ.TopNumberOfRows(1);
                    GetInSeasonPerItemCategory_LQ.Open();
                    if GetInSeasonPerItemCategory_LQ.Read() then
                        StartingDate_L := GetFromDate(GetInSeasonPerItemCategory_LQ.Calendar_Week, GetInSeasonPerItemCategory_LQ.Year);
                end;
            Database::Item:
                begin
                    //Sortierung auf DESC Year und CW umgestellt
                    Clear(GetInSeasonPerItemDESC_LQ);
                    GetInSeasonPerItemDESC_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemDESC_LQ.SetRange(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItemDESC_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemDESC_LQ.SetFilter(Location_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Location Filter"));
                    GetInSeasonPerItemDESC_LQ.TopNumberOfRows(1);
                    GetInSeasonPerItemDESC_LQ.Open();
                    if GetInSeasonPerItemDESC_LQ.Read() then
                        EndingDate_L := GetToDate(GetInSeasonPerItemDESC_LQ.Calendar_Week, GetInSeasonPerItemDESC_LQ.Year);

                    Clear(GetInSeasonPerItem_LQ);
                    GetInSeasonPerItem_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItem_LQ.SetRange(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItem_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItem_LQ.SetFilter(Location_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Location Filter"));
                    GetInSeasonPerItem_LQ.TopNumberOfRows(1);
                    GetInSeasonPerItem_LQ.Open();
                    if GetInSeasonPerItem_LQ.Read() then
                        StartingDate_L := GetFromDate(GetInSeasonPerItem_LQ.Calendar_Week, GetInSeasonPerItem_LQ.Year);

                end;
            Database::"BET FN Colours Assigned":
                begin
                    //Sortierung auf DESC Year und CW umgestellt
                    Clear(GetInSeasonPerItemColDESC_LQ);
                    GetInSeasonPerItemColDESC_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemColDESC_LQ.SetRange(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItemColDESC_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT."Colour Code");
                    GetInSeasonPerItemColDESC_LQ.SetFilter(Location_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Location Filter"));
                    GetInSeasonPerItemColDESC_LQ.TopNumberOfRows(1);
                    GetInSeasonPerItemColDESC_LQ.Open();
                    if GetInSeasonPerItemColDESC_LQ.Read() then
                        EndingDate_L := GetToDate(GetInSeasonPerItemColDESC_LQ.Calendar_Week, GetInSeasonPerItemColDESC_LQ.Year);

                    Clear(GetInSeasonPerItemColour_LQ);
                    GetInSeasonPerItemColour_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
                    GetInSeasonPerItemColour_LQ.SetRange(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
                    GetInSeasonPerItemColour_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                    GetInSeasonPerItemColour_LQ.SetFilter(Location_Code_Filter, InSeasonControllingMatrix_PT.GetFilter("Location Filter"));
                    GetInSeasonPerItemColour_LQ.TopNumberOfRows(1);
                    GetInSeasonPerItemColour_LQ.Open();
                    if GetInSeasonPerItemColour_LQ.Read() then
                        StartingDate_L := GetFromDate(GetInSeasonPerItemColour_LQ.Calendar_Week, GetInSeasonPerItemColour_LQ.Year);
                end;
        end;

        if (StartingDate_L <> 0D) and
           (EndingDate_L <> 0D)
        then begin
            if (EndingDate_L - StartingDate_L) <> 0 then
                exit(Round((EndingDate_L - StartingDate_L) / 7, 1, '<') + 1);

            exit(0);
        end;
    end;

    /// <summary>
    /// CalcExpShipment.
    /// </summary>
    /// <param name="InSeasonControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="ExpReceiptDate_P">Date.</param>
    /// <returns>Return variable ExpShip of type Integer.</returns>
    procedure CalcExpShipment(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; ExpReceiptDate_P: Date) ExpShip: Integer
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        PurchaseLine_LT: Record "Purchase Line";
    begin
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("No.", "BET FN Colour", "Expected Receipt Date", Type, "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);

        AdviceLine_LT.Reset();
        AdviceLine_LT.SetCurrentKey("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);

        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    PurchaseLine_LT.SetRange("Item Category Code", InSeasonControllingMatrix_PT."Item Category Code");
                    PurchaseLine_LT.SetFilter("No.", InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    PurchaseLine_LT.SetFilter("BET FN Colour", InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                end;
            Database::Item:
                begin
                    PurchaseLine_LT.SetRange("No.", InSeasonControllingMatrix_PT."Item No.");
                    PurchaseLine_LT.SetFilter("BET FN Colour", InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));

                    AdviceLine_LT.SetFilter("Item No.", InSeasonControllingMatrix_PT."Item No.");
                    AdviceLine_LT.SetFilter(Colour, InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                end;
            Database::"BET FN Colours Assigned":
                begin
                    PurchaseLine_LT.SetRange("No.", InSeasonControllingMatrix_PT."Item No.");
                    PurchaseLine_LT.SetRange("BET FN Colour", InSeasonControllingMatrix_PT."Colour Code");

                    AdviceLine_LT.SetFilter("Item No.", InSeasonControllingMatrix_PT."Item No.");
                    AdviceLine_LT.SetFilter(Colour, InSeasonControllingMatrix_PT."Colour Code");
                end;
        end;

        PurchaseLine_LT.SetFilter("Expected Receipt Date", '%1..%2', CalcDate('<-CM>', ExpReceiptDate_P), CalcDate('<+CM>', ExpReceiptDate_P));
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        if not PurchaseLine_LT.IsEmpty() then
            PurchaseLine_LT.CalcSums("Outstanding Quantity");

        AdviceLine_LT.SetFilter("Expected Receipt Date", '%1..%2', CalcDate('<-CM>', ExpReceiptDate_P), CalcDate('<+CM>', ExpReceiptDate_P));
        AdviceLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        if not AdviceLine_LT.IsEmpty() then
            AdviceLine_LT.CalcSums("Outstanding Quantity");

        exit(PurchaseLine_LT."Outstanding Quantity" + AdviceLine_LT."Outstanding Quantity");
    end;

    /// <summary>
    /// CalcExpShipmentFollMonths.
    /// </summary>
    /// <param name="InSeasonControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="ExpReceiptDate_P">Date.</param>
    /// <returns>Return variable ExpShip of type Integer.</returns>
    procedure CalcExpShipmentFollMonths(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; ExpReceiptDate_P: Date) ExpShip: Integer
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("No.", "BET FN Colour", "Expected Receipt Date", Type, "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);

        case InSeasonControllingMatrix_PT."Source Type" of
            Database::"Item Category":
                begin
                    PurchaseLine_LT.SetRange("Item Category Code", InSeasonControllingMatrix_PT."Item Category Code");
                    PurchaseLine_LT.SetFilter("No.", InSeasonControllingMatrix_PT.GetFilter("Item No. Filter"));
                    PurchaseLine_LT.SetFilter("BET FN Colour", InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                end;
            Database::Item:
                begin
                    PurchaseLine_LT.SetRange("No.", InSeasonControllingMatrix_PT."Item No.");
                    PurchaseLine_LT.SetFilter("BET FN Colour", InSeasonControllingMatrix_PT.GetFilter("Colour Filter"));
                end;
            Database::"BET FN Colours Assigned":
                begin
                    PurchaseLine_LT.SetRange("No.", InSeasonControllingMatrix_PT."Item No.");
                    PurchaseLine_LT.SetRange("BET FN Colour", InSeasonControllingMatrix_PT."Colour Code");
                end;
        end;

        PurchaseLine_LT.SetFilter("Expected Receipt Date", '%1..', CalcDate('<-CM>', ExpReceiptDate_P));
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        if not PurchaseLine_LT.IsEmpty() then
            PurchaseLine_LT.CalcSums("Outstanding Quantity");
        exit(PurchaseLine_LT."Outstanding Quantity");
    end;

    local procedure GetFromDate(Week_P: Integer; Year_P: Integer): Date
    begin
        exit(DWY2Date(1, Week_P, Year_P));
    end;

    local procedure GetToDate(Week_P: Integer; Year_P: Integer): Date
    begin
        exit(DWY2Date(7, Week_P, Year_P));
    end;

    local procedure GetFirstReceiptDate(Item_PT: Record Item; ColourCode_P: Code[35]): Date
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
    begin
        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code");
        PostedWhseReceiptLine_LT.SetRange("Item No.", Item_PT."No.");
        if ColourCode_P <> '' then
            PostedWhseReceiptLine_LT.SetRange("BET FN Colour", ColourCode_P);
        if PostedWhseReceiptLine_LT.FindFirst() then
            exit(PostedWhseReceiptLine_LT."Posting Date");
    end;

    local procedure GetOpenOrders(Item_PT: Record Item; ColourCode_P: Code[35]; FromDate_P: Date; ToDate_P: Date): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size",
                                   "BET FN Colour", "BET FN Lot Code", "Location Code", "Expected Receipt Date");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", Item_PT."No.");
        if ColourCode_P <> '' then
            PurchLine_LT.SetRange("BET FN Colour", ColourCode_P);
        PurchLine_LT.SetRange("Expected Receipt Date", FromDate_P, ToDate_P);
        PurchLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        exit(not PurchLine_LT.IsEmpty());
    end;

    /// <summary>
    /// GetLastOrderNo.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="Colour_P">Code[35].</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetLastOrderNo(ItemNo_P: Code[20]; Colour_P: Code[35]): Code[20]
    var
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLineArch_LT: Record "Purchase Line Archive";
    begin
        if ItemNo_P = '' then
            exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("No.", "BET FN Colour", "Expected Receipt Date", Type, "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("No.", ItemNo_P);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("BET FN Colour", Colour_P);
        if PurchaseLine_LT.FindLast() then
            exit(PurchaseLine_LT."Document No.")
        else begin
            PurchaseLineArch_LT.Reset();
            PurchaseLineArch_LT.SetCurrentKey("No.", "BET FN Colour", "Expected Receipt Date", Type, "Document Type");
            PurchaseLineArch_LT.SetRange("Document Type", PurchaseLineArch_LT."Document Type"::Order);
            PurchaseLineArch_LT.SetRange(Type, PurchaseLineArch_LT.Type::Item);
            PurchaseLineArch_LT.SetRange("No.", ItemNo_P);
            PurchaseLineArch_LT.SetFilter("BET FN Colour", Colour_P);
            if PurchaseLineArch_LT.FindLast() then
                exit(PurchaseLineArch_LT."Document No.");
        end;
    end;

    local procedure GetRestacking(): Boolean
    begin
        /*ToDo Umschichtung
        RegInvRestackingLine_LT.Reset();
        RegInvRestackingLine_LT.SetCurrentKey("Item No.",Colour,"Registration Date");
        RegInvRestackingLine_LT.SetRange("Item No.",ItemNo_P);
        if ColourCode_P <> '' then begin
          RegInvRestackingLine_LT.SetFilter(Colour,'%1|%2',ColourCode_P,'');
        end;
        RegInvRestackingLine_LT.SetRange("Registration Date",FromDate_P,ToDate_P);
        
        if RegInvRestackingLine_LT.IsEmpty() then
          exit(false)
        else begin
          RegInvRestackingLine_LT.FindSet();
          repeat
            if InvMatrixRestackHeader_LT.Get(RegInvRestackingLine_LT."Inv. Restack. No.") AND
               InvMatrixRestackHeader_LT."Store Last Restacking Date" then
              exit(true);
          until RegInvRestackingLine_LT.Next() = 0;
          exit(false);
        end;
        
        //statt
        {Vorerst deaktiviert
        RegInvRestackingLine_LT.Reset();
        RegInvRestackingLine_LT.SetCurrentKey("Item No.",Colour,"Registration Date");
        RegInvRestackingLine_LT.SetRange("Item No.",Item_PT."No.");
        if ColourCode_P <> '' then
          RegInvRestackingLine_LT.SetRange(Colour,ColourCode_P);
        RegInvRestackingLine_LT.SetRange("Registration Date",FromDate_P,ToDate_P);
        exit(not RegInvRestackingLine_LT.IsEmpty());
        }
        */

    end;

    /// <summary>
    /// GetLastReceiptDate.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="LocationCode_P">Code[20].</param>
    /// <returns>Return value of type Date.</returns>
    procedure GetLastReceiptDate(ItemNo_P: Code[20]; ColourCode_P: Code[35]; LocationCode_P: Code[20]): Date
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
    begin
        if ItemNo_P <> '' then begin
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Item No.", ItemNo_P);
            PostedWhseReceiptLine_LT.SetFilter("BET FN Colour", '%1', ColourCode_P);
            PostedWhseReceiptLine_LT.SetFilter("Posting Date", '..%1', WorkDate());
            if PostedWhseReceiptLine_LT.FindLast() then
                exit(PostedWhseReceiptLine_LT."Posting Date");
        end;
    end;

    /// <summary>
    /// GetLastReceiptQuantity.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="LocationCode_P">Code[20].</param>
    /// <returns>Return value of type Integer.</returns>
    procedure GetLastReceiptQuantity(ItemNo_P: Code[20]; ColourCode_P: Code[35]; LocationCode_P: Code[20]): Integer
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
    begin
        if ItemNo_P <> '' then begin
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Item No.", ItemNo_P);
            PostedWhseReceiptLine_LT.SetFilter("BET FN Colour", '%1', ColourCode_P);
            PostedWhseReceiptLine_LT.SetFilter("Posting Date", '..%1', WorkDate());
            if PostedWhseReceiptLine_LT.FindLast() then
                exit(PostedWhseReceiptLine_LT.Quantity);
        end;
    end;

    /// <summary>
    /// GetAverageGrSalesPriceAllColours.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetAverageGrSalesPriceAllColours(ItemNo_P: Code[20]): Decimal
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemVariant_LT: Record "Item Variant";
        SalesLine_LT: Record "Sales Line";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        AverageGrSalesPrice_L: Decimal;
        Counter_L: Integer;
    begin
        FashionSetup_LT.Get();
        Clear(Counter_L);
        Clear(AverageGrSalesPrice_L);

        if ItemNo_P = '' then
            exit(0);
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", ItemNo_P);
        if ColoursAssigned_LT.FindSet() then
            repeat
                Clear(SalesLine_LT);
                Clear(SalesPriceCalcFunctions_LC);
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                ItemVariant_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                if ItemVariant_LT.FindFirst() then begin
                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LT, '', ItemNo_P, ItemVariant_LT, '', '', '', PriceGroup_G, WorkDate());
                    AverageGrSalesPrice_L := AverageGrSalesPrice_L + SalesLine_LT."Unit Price";
                end;
            until ColoursAssigned_LT.Next() = 0;

        exit(AverageGrSalesPrice_L / ColoursAssigned_LT.Count());
    end;

    /// <summary>
    /// GetGrossSalesProfit.
    /// </summary>
    /// <param name="InSeasonControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <returns>Return variable GrossSalesProfit_R of type Decimal.</returns>
    procedure GetGrossSalesProfit(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx") GrossSalesProfit_R: Decimal
    begin
        if not (InSeasonControllingMatrix_PT."Source Type" in [Database::Item, Database::"BET FN Colours Assigned"]) then begin
            GrossSalesProfit_R := 0;
            exit;
        end;

        if GrossSalesProfitCurrent_G then
            CalcProfit(GrossSalesProfit_R, InSeasonControllingMatrix_PT."Current Gr. Sales Price", InSeasonControllingMatrix_PT."Reference Price");
        // else begin
        /*ToDo kumulierte Kalkulation
        ItemSalesView_LT.SetRange("Company Name",InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
        ItemSalesView_LT.SetRange("Item No.",InSeasonControllingMatrix_PT."Item No.");
        ItemSalesView_LT.SetFilter("Colour Code",InSeasonControllingMatrix_PT."Colour Code");
        ItemSalesView_LT.CalcSums("Cost Amount","Realized Gross Sales Amount");
        if ItemSalesView_LT."Realized Gross Sales Amount" = 0 then
          GrossSalesProfit_R := 0
        else
          GrossSalesProfit_R := Round((1 - ItemSalesView_LT."Cost Amount" / ItemSalesView_LT."Realized Gross Sales Amount") * 100,0.1);
        */
        // end;

    end;

    local procedure GetSalesPrice(Item_PT: Record Item; ColourCode_P: Code[35]; StartingDate_P: Date): Decimal
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemVariant_LT: Record "Item Variant";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if Item_PT."No." = '' then
            exit(0);

        FashionSetup_LT.Reset();
        FashionSetup_LT.Get();
        if FashionSetup_LT."Retail Price Group" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Retail Price Group"));

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
        ItemVariant_LT.SetFilter("BET FN Colour", '%1', ColourCode_P);
        if ItemVariant_LT.FindFirst() then begin
            SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                  '',
                                                  Item_PT."No.",
                                                  ItemVariant_LT,
                                                   '',
                                                  '',
                                                  '',
                                                  PriceGroup_G,
                                                  StartingDate_P);
            exit(TempSalesLine_LTT."Unit Price");
        end;
    end;

    procedure CallGetSeasonStartEndDate(SeasonFilter_P: Code[100]; var StartSeason_P: Date; var EndSeason_P: Date)
    begin
        GetSeasonStartEndDate(SeasonFilter_P, StartSeason_P, EndSeason_P);
    end;

    local procedure GetSeasonStartEndDate(SeasonFilter_P: Code[100]; var StartSeason_P: Date; var EndSeason_P: Date)
    var
        Season_LT: Record "BET FN Season";
    begin
        if SeasonFilter_P <> '' then begin
            Season_LT.Reset();
            Season_LT.SetFilter(Code, SeasonFilter_P);
            if Season_LT.FindFirst() then begin
                StartSeason_P := Season_LT."Starting Date";
                EndSeason_P := Season_LT."End Date";
                if Season_LT.Count() > 1 then
                    if Season_LT.FindLast() then
                        EndSeason_P := Season_LT."End Date";
            end;
        end;
    end;

    /// <summary>
    /// UpdateMeasureActive.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="ColourCode_P">Code[35].</param>
    procedure UpdateMeasureActive(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; ColourCode_P: Code[35])
    var
        PriceManagementLine_LT: Record "BET FN Price Mgt Line";
    begin
        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetCurrentKey("Item No.", "Colour Code");
        PriceManagementLine_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
        PriceManagementLine_LT.SetRange("Perform Reduction", true);
        if ColourCode_P <> '' then
            PriceManagementLine_LT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
        if not PriceManagementLine_LT.IsEmpty() then
            ControllingMatrix_PT."In Gross Sales Price Reduction" := true;
    end;

    /// <summary>
    /// CheckIsPriceLinePrice.
    /// </summary>
    /// <param name="Item">Record Item.</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="UnitPrice">Decimal.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckIsPriceLinePrice(Item: Record Item; ColourCode: Code[35]; UnitPrice: Decimal): Boolean
    var
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", PriceGroup_G);
        PriceListLine.SetRange("Unit Price", UnitPrice);
        exit(not PriceListLine.IsEmpty());
    end;

    /// <summary>
    /// SetSwimmingLocation.
    /// </summary>
    /// <param name="CalcWithSwimmingLoc_P">Boolean.</param>
    procedure SetSwimmingLocation(CalcWithSwimmingLoc_P: Boolean)
    begin
        CalcWithSwimmingLoc_G := CalcWithSwimmingLoc_P;
    end;

    local procedure GetCampaign(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    var
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
    begin
        if ControllingMatrix_PT."Colour Code" = '' then begin
            RetailActionAssigned_LT.Reset();
            RetailActionAssigned_LT.SetCurrentKey("Item No.", "Campaign Starting Date", Canceled);
            RetailActionAssigned_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
            RetailActionAssigned_LT.SetFilter("Campaign Starting Date", '%1..%2', ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
            RetailActionAssigned_LT.SetRange(Canceled, false);
            if RetailActionAssigned_LT.FindFirst() then
                ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action
            else begin
                RetailActionAssigned_LT.SetRange("Campaign Starting Date");
                RetailActionAssigned_LT.SetFilter("Campaign Ending Date", '%1..%2', ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
                if RetailActionAssigned_LT.FindFirst() then
                    ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action
                else begin
                    RetailActionAssigned_LT.SetRange("Campaign Ending Date");
                    if RetailActionAssigned_LT.FindSet() then
                        repeat
                            if (RetailActionAssigned_LT."Campaign Starting Date" <= ControllingMatrix_PT."From Date") and
                                (RetailActionAssigned_LT."Campaign Ending Date" >= ControllingMatrix_PT."To Date") then
                                ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action;
                        until RetailActionAssigned_LT.Next() = 0;
                end;
            end;
        end else begin
            RetailActionAssigned_LT.Reset();
            RetailActionAssigned_LT.SetCurrentKey("Item No.", "Campaign Starting Date", Canceled);
            RetailActionAssigned_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
            RetailActionAssigned_LT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
            RetailActionAssigned_LT.SetFilter("Campaign Starting Date", '%1..%2', ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
            RetailActionAssigned_LT.SetRange(Canceled, false);
            if RetailActionAssigned_LT.FindFirst() then
                ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action
            else begin
                RetailActionAssigned_LT.SetRange("Colour Code", '');
                if RetailActionAssigned_LT.FindFirst() then
                    ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action
                else begin
                    RetailActionAssigned_LT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
                    RetailActionAssigned_LT.SetRange("Campaign Starting Date");
                    RetailActionAssigned_LT.SetFilter("Campaign Ending Date", '%1..%2', ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
                    if RetailActionAssigned_LT.FindFirst() then
                        ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action
                    else begin
                        RetailActionAssigned_LT.SetRange("Colour Code", '');
                        if RetailActionAssigned_LT.FindFirst() then
                            ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action
                        else begin
                            RetailActionAssigned_LT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
                            RetailActionAssigned_LT.SetRange("Campaign Ending Date");
                            if RetailActionAssigned_LT.FindSet() then
                                repeat
                                    if (RetailActionAssigned_LT."Campaign Starting Date" <= ControllingMatrix_PT."From Date") and
                                        (RetailActionAssigned_LT."Campaign Ending Date" >= ControllingMatrix_PT."To Date") then
                                        ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action;
                                until RetailActionAssigned_LT.Next() = 0
                            else begin
                                RetailActionAssigned_LT.SetRange("Colour Code", '');
                                if RetailActionAssigned_LT.FindSet() then
                                    repeat
                                        if (RetailActionAssigned_LT."Campaign Starting Date" <= ControllingMatrix_PT."From Date") and
                                            (RetailActionAssigned_LT."Campaign Ending Date" >= ControllingMatrix_PT."To Date") then
                                            ControllingMatrix_PT."Campaign No." := RetailActionAssigned_LT.Action;
                                    until RetailActionAssigned_LT.Next() = 0;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    /// <summary>
    /// CalcCumulRealizedCalculation.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure CalcCumulRealizedCalculation(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"): Decimal
    var
        TempControllingMatrix2_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
        CostValueCW_L: Decimal;
        CumulCostAmount_L: Decimal;
        CumulSalesAmount_L: Decimal;
        SalesValueCW_L: Decimal;
    begin
        TempControllingMatrix2_LTT.Copy(ControllingMatrix_PT, true);
        TempControllingMatrix2_LTT.Reset();
        TempControllingMatrix2_LTT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
        TempControllingMatrix2_LTT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
        TempControllingMatrix2_LTT.SetFilter("Entry No.", '<%1', ControllingMatrix_PT."Entry No.");
        if not TempControllingMatrix2_LTT.IsEmpty() then begin
            TempControllingMatrix2_LTT.CalcSums("Purchase Amount Sales (LCY)", "Sales Amount (LCY)");
            CumulCostAmount_L := TempControllingMatrix2_LTT."Purchase Amount Sales (LCY)";
            CumulSalesAmount_L := TempControllingMatrix2_LTT."Sales Amount (LCY)";
        end;

        CostValueCW_L := ControllingMatrix_PT."Total Sales Quantity" * ControllingMatrix_PT."Reference Price";
        SalesValueCW_L := ControllingMatrix_PT."Total Sales Quantity" * ControllingMatrix_PT."Current Gr. Sales Price";
        CumulCostAmount_L += CostValueCW_L;
        CumulSalesAmount_L += SalesValueCW_L;
        if CumulSalesAmount_L <> 0 then
            exit((CumulSalesAmount_L - CumulCostAmount_L) / CumulSalesAmount_L * 100);


        exit(0);
    end;

    /// <summary>
    /// SetCalcNoOfBranches.
    /// </summary>
    /// <param name="Set_P">Boolean.</param>
    procedure SetCalcNoOfBranches(Set_P: Boolean)
    begin
        CalcNoOfBranches_G := Set_P;
    end;

    local procedure GetLastReductionDate(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"): Date
    var
        PriceManagementDate_LT: Record "BET FN Price Mgt Date";
    begin
        PriceManagementDate_LT.Reset();
        PriceManagementDate_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
        PriceManagementDate_LT.SetFilter("Colour Code", ControllingMatrix_PT."Colour Code");
        if PriceManagementDate_LT.FindLast() then
            exit(PriceManagementDate_LT."Reduction Date");
    end;

    /// <summary>
    /// SetCalcMode.
    /// </summary>
    /// <param name="CalcMode_P">Option Tracking,View.</param>
    procedure SetCalcMode(CalcMode_P: Option Tracking,View)
    begin
        CalcMode_G := CalcMode_P;
    end;

    local procedure MarkCurrentLine(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    var
        TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
    begin
        ControllingMatrix_PT."Is Current Line" := true;

        TempControllingMatrix_LTT.Copy(ControllingMatrix_PT, true);
        TempControllingMatrix_LTT.Reset();
        TempControllingMatrix_LTT.SetRange("Item Category Code", ControllingMatrix_PT."Item Category Code");
        TempControllingMatrix_LTT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
        TempControllingMatrix_LTT.SetRange("Colour Code", ControllingMatrix_PT."Colour Code");
        TempControllingMatrix_LTT.SetFilter("Entry No.", '<%1', ControllingMatrix_PT."Entry No.");
        TempControllingMatrix_LTT.ModifyAll("Is Current Line", false);
        TempControllingMatrix_LTT.ModifyAll("New Gr. Sales Price", 0);
        TempControllingMatrix_LTT.ModifyAll("Total Reduction Amount", 0);
    end;

    procedure CallCheckPriceGroupFilter(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    begin
        CheckPriceGroupFilter(ControllingMatrix_PT);
    end;

    local procedure CheckPriceGroupFilter(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    var
        CustomerPriceGroup_LT: Record "Customer Price Group";
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 %2';
        MustBeUniqueErr: Label '%1 must be unique.', Comment = '%1';
    begin
        CustomerPriceGroup_LT.Reset();
        CustomerPriceGroup_LT.SetFilter(Code, ControllingMatrix_PT.GetFilter("Price Group Filter"));
        if CustomerPriceGroup_LT.Find('-') and (CustomerPriceGroup_LT.Next() <> 0) then
            Error(MustBeUniqueErr, ControllingMatrix_PT.FieldCaption("Price Group Filter"));
        if CustomerPriceGroup_LT.IsEmpty() then
            Error(DoesNotExistErr, ControllingMatrix_PT.FieldCaption("Price Group Filter"), ControllingMatrix_PT."Price Group Filter");

        PriceGroup_G := CopyStr(ControllingMatrix_PT.GetFilter("Price Group Filter"), 1, MaxStrLen(PriceGroup_G));
    end;

    local procedure GetLocationFilterFromPriceGroup(PriceGroup_P: Code[10]; CompanyFilter_P: Text): Text
    var
        Location_LT: Record Location;
        SelectionFilterMgt_LC: Codeunit SelectionFilterManagement;
    begin
        if PriceGroup_P = '' then
            exit('');

        Location_LT.Reset();
        Location_LT.SetRange("BET FN Attached To Company", CompanyFilter_P);
        Location_LT.SetRange("BET FN Location Price Group", PriceGroup_P);

        exit(SelectionFilterMgt_LC.GetSelectionFilterForLocation(Location_LT));
    end;

    procedure CallGetFilterForAdviceLocation(var LocationFilter_P: Text)
    begin
        GetFilterForAdviceLocation(LocationFilter_P);
    end;

    local procedure GetFilterForAdviceLocation(var LocationFilter_P: Text)
    var
        Location_LT: Record Location;
    begin
        if not CalcWithSwimmingLoc_G then begin
            Location_LT.Reset();
            Location_LT.SetRange("BET FN Advice Location", true);
            if Location_LT.Find('-') then
                repeat
                    if LocationFilter_P <> '' then
                        LocationFilter_P += StrSubstNo('&<>%1', Location_LT.Code)
                    else
                        LocationFilter_P := StrSubstNo('<>%1', Location_LT.Code);
                until Location_LT.Next() = 0;
        end else
            if LocationFilter_P <> '' then begin
                Location_LT.Reset();
                Location_LT.SetRange("BET FN Advice Location", true);
                if Location_LT.Find('-') then
                    repeat
                        LocationFilter_P += StrSubstNo('|%1', Location_LT.Code);
                    until Location_LT.Next() = 0;
            end;
    end;

    /// <summary>
    /// GetCurrentTotalSalesRate.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="LocationFilter_P">Text.</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetCurrentTotalSalesRate(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; LocationFilter_P: Text; ItemNo_P: Code[20]; ColourCode_P: Code[35]): Decimal
    var
        CumSales_L: Decimal;
        EndingInventory_L: Decimal;
    begin
        if not (ControllingMatrix_PT."Compression Type" in [ControllingMatrix_PT."Compression Type"::Item, ControllingMatrix_PT."Compression Type"::"Item Colour"]) then
            exit;

        case ControllingMatrix_PT."Compression Type" of
            ControllingMatrix_PT."Compression Type"::Item:
                begin
                    ControllingMatrix_PT."Source Type" := Database::Item;
                    ControllingMatrix_PT."Source Code 1" := ItemNo_P;
                    ControllingMatrix_PT."Item No." := ItemNo_P;
                end;
            ControllingMatrix_PT."Compression Type"::"Item Colour":
                begin
                    ControllingMatrix_PT."Source Type" := Database::"BET FN Colours Assigned";
                    ControllingMatrix_PT."Source Code 1" := ItemNo_P;
                    ControllingMatrix_PT."Source Code 2" := CopyStr(ColourCode_P, 1, MaxStrLen(ControllingMatrix_PT."Source Code 2"));
                    ControllingMatrix_PT."Item No." := ItemNo_P;
                    ControllingMatrix_PT."Colour Code" := ColourCode_P;
                end;
        end;

        CumSales_L := CalcSales(ControllingMatrix_PT, false, true, LocationFilter_P, false);
        EndingInventory_L := CalcInventory(ControllingMatrix_PT, false, true, LocationFilter_P);

        if (CumSales_L + EndingInventory_L) <> 0 then
            exit((CumSales_L / (CumSales_L + EndingInventory_L)) * 100);
    end;

    local procedure GetLocationFilterFromMainWhse(): Text
    var
        Location_LT: Record Location;
        SelectionFilterMgt_LC: Codeunit SelectionFilterManagement;
    begin
        Location_LT.Reset();
        Location_LT.SetRange("BET FN Main Warehouse", true);
        Location_LT.SetRange("BET FN Advice Location", false);
        Location_LT.SetRange("BET FN Attached To Company", CompanyName());
        exit(SelectionFilterMgt_LC.GetSelectionFilterForLocation(Location_LT));
    end;

    local procedure CheckMinFiltering(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    var
        IsHandled: Boolean;
        ParameterNeedsToBeFilteredErr: Label 'One of the following parameters needs to be filtered:\\%1\%2', Comment = '%1 %2';
    begin
        IsHandled := false;
        OnBeforeCheckMinFiltering(InSeasonControllingMatrix_PT, IsHandled);
        if IsHandled then
            exit;

        if (InSeasonControllingMatrix_PT.GetFilter("Season Filter") = '') and
           (InSeasonControllingMatrix_PT.GetFilter("Item No. Filter") = '') then
            Error(ParameterNeedsToBeFilteredErr,
              InSeasonControllingMatrix_PT.FieldCaption("Item No. Filter"),
              InSeasonControllingMatrix_PT.FieldCaption("Season Filter"));
    end;

    /// <summary>
    /// SetCalledFromPriceManagement.
    /// </summary>
    /// <param name="Value_P">Boolean.</param>
    procedure SetCalledFromPriceManagement(Value_P: Boolean)
    begin
        CalledFromPriceManagement_G := Value_P;
    end;

    /// <summary>
    /// FillInSeasonLocationContMatrix.
    /// </summary>
    /// <param name="InSeasonLocContMatrix_PT">VAR Record "BET FN In Season Loc Cont Mtx".</param>
    /// <param name="InSeasonControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    procedure FillInSeasonLocationContMatrix(var InSeasonLocContMatrix_PT: Record "BET FN In Season Loc Cont Mtx"; var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    var
        Location_LT: Record Location;
        GetInSeasonPerLocation_LQ: Query "BET FN In Season Location";
        InvEnd_L: Decimal;
        SumSalesQty_L: Decimal;
        NextLineNo_L: Integer;
    begin
        InSeasonLocContMatrix_PT.Reset();
        InSeasonLocContMatrix_PT.DeleteAll();

        Location_LT.Reset();
        Location_LT.SetFilter("BET FN Location Price Group", InSeasonControllingMatrix_PT.GetFilter("Price Group Filter"));
        Location_LT.SetFilter(Code, InSeasonControllingMatrix_PT.GetFilter("Location Filter"));
        Location_LT.SetFilter("BET FN Attached To Company", '%1|%2', InSeasonControllingMatrix_PT.GetFilter("Company Filter"), '');
        Location_LT.SetRange("Use As In-Transit", false);
        Location_LT.SetRange("BET FN Shop", true);

        GetInSeasonPerLocation_LQ.SetFilter(Item_No_Filter, InSeasonControllingMatrix_PT."Item No.");
        GetInSeasonPerLocation_LQ.SetFilter(Colour_Code_Filter, InSeasonControllingMatrix_PT."Colour Code");
        GetInSeasonPerLocation_LQ.SetFilter(To_Date_Filter, StrSubstNo('..%1', Format(InSeasonControllingMatrix_PT."To Date")));
        GetInSeasonPerLocation_LQ.SetFilter(Company_Name_Filter, InSeasonControllingMatrix_PT.GetFilter("Company Filter"));
        GetInSeasonPerLocation_LQ.SetFilter(Location_Price_Group_Filter, InSeasonControllingMatrix_PT.GetFilter("Price Group Filter"));

        if Location_LT.FindSet() then
            repeat
                GetInSeasonPerLocation_LQ.SetFilter(Location_Code_Filter, Location_LT.Code);

                GetInSeasonPerLocation_LQ.Open();
                while GetInSeasonPerLocation_LQ.Read() do begin
                    InSeasonLocContMatrix_PT.Reset();
                    InSeasonLocContMatrix_PT.SetCurrentKey("Branch Sales Rate", "Location Code");
                    InSeasonLocContMatrix_PT.SetRange("Item No.", InSeasonControllingMatrix_PT."Item No.");
                    InSeasonLocContMatrix_PT.SetRange("Colour Code", InSeasonControllingMatrix_PT."Colour Code");
                    InSeasonLocContMatrix_PT.SetRange("From Date", InSeasonControllingMatrix_PT."From Date");
                    InSeasonLocContMatrix_PT.SetFilter("To Date", StrSubstNo('..%1', Format(InSeasonControllingMatrix_PT."To Date")));
                    InSeasonLocContMatrix_PT.SetRange("Location Code", Location_LT.Code);
                    if not InSeasonLocContMatrix_PT.FindFirst() then begin
                        NextLineNo_L += 10;
                        InSeasonLocContMatrix_PT.Init();
                        InSeasonLocContMatrix_PT."Entry No." := NextLineNo_L;
                        InSeasonLocContMatrix_PT."Item No." := InSeasonControllingMatrix_PT."Item No.";
                        InSeasonLocContMatrix_PT."Colour Code" := InSeasonControllingMatrix_PT."Colour Code";
                        InSeasonLocContMatrix_PT."Size Run Code" := InSeasonControllingMatrix_PT."Size Run Code";
                        InSeasonLocContMatrix_PT.Brand := InSeasonControllingMatrix_PT.Brand;
                        InSeasonLocContMatrix_PT.Description := InSeasonControllingMatrix_PT.Description;
                        InSeasonLocContMatrix_PT."From Date" := InSeasonControllingMatrix_PT."From Date";
                        InSeasonLocContMatrix_PT."To Date" := InSeasonControllingMatrix_PT."To Date";
                        InSeasonLocContMatrix_PT."Colour Text" := InSeasonControllingMatrix_PT."Colour Text";
                        InSeasonLocContMatrix_PT.Validate("Location Code", Location_LT.Code);
                        InSeasonLocContMatrix_PT.Insert();
                    end;

                    InvEnd_L := GetInSeasonPerLocation_LQ.Sum_Inventory_Modification;
                    SumSalesQty_L := GetInSeasonPerLocation_LQ.Sum_Sales_Quantity;
                    InSeasonLocContMatrix_PT."Branch Ending Inventory" += InvEnd_L;
                    InSeasonLocContMatrix_PT."Branch Sales Quantity" += SumSalesQty_L;
                    if InSeasonLocContMatrix_PT."Branch Ending Inventory" + InSeasonLocContMatrix_PT."Branch Sales Quantity" <> 0 then begin
                        InSeasonLocContMatrix_PT."Branch Sales Rate" := InSeasonLocContMatrix_PT."Branch Sales Quantity" /
                                                                       (InSeasonLocContMatrix_PT."Branch Ending Inventory" + InSeasonLocContMatrix_PT."Branch Sales Quantity") * 100;
                        InSeasonLocContMatrix_PT."Branch Stock Turnover" := InSeasonLocContMatrix_PT."Branch Sales Quantity" /
                                                                           ((InSeasonLocContMatrix_PT."Branch Ending Inventory" +
                                                                             InSeasonLocContMatrix_PT."Branch Ending Inventory" + InSeasonLocContMatrix_PT."Branch Sales Quantity") / 2);
                    end else begin
                        InSeasonLocContMatrix_PT."Branch Sales Rate" := 0;
                        InSeasonLocContMatrix_PT."Branch Stock Turnover" := 0;
                    end;
                    InSeasonLocContMatrix_PT."Total Ending Inventory" := InSeasonControllingMatrix_PT."Total Ending Inventory";
                    InSeasonLocContMatrix_PT."Total Stock Turnover" := InSeasonControllingMatrix_PT."Total Stock Turnover";
                    InSeasonLocContMatrix_PT."Total Sales Rate" := InSeasonControllingMatrix_PT."Total Sales Rate";
                    InSeasonLocContMatrix_PT."Total Sales Quantity" := InSeasonControllingMatrix_PT."Total Sales Quantity";
                    InSeasonLocContMatrix_PT.Modify();
                end;
                GetInSeasonPerLocation_LQ.Close();
            until Location_LT.Next() = 0;


        InSeasonLocContMatrix_PT.SetRange("Location Code");
    end;

    /// <summary>
    /// SetSalesRateToFilter.
    /// </summary>
    /// <param name="Set_P">Decimal.</param>
    procedure SetSalesRateToFilter(Set_P: Decimal)
    begin
        SalesRateTo_G := Set_P;
    end;

    /// <summary>
    /// GetFromDateByFirstMovement.
    /// </summary>
    /// <param name="ItemCat_P">Code[20].</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="Colour_P">Code[35].</param>
    /// <param name="CompanyFilter_P">Text.</param>
    /// <param name="LocationFilter_P">Text.</param>
    /// <returns>Return value of type Date.</returns>
    procedure GetFromDateByFirstMovement(ItemCat_P: Code[20]; ItemNo_P: Code[20]; Colour_P: Code[35]; CompanyFilter_P: Text; LocationFilter_P: Text): Date
    var
        InSeasonItemTracking_LT: Record "BET FN In Season Item Trkg";
    begin
        InSeasonItemTracking_LT.Reset();
        if ItemNo_P = '' then
            InSeasonItemTracking_LT.SetCurrentKey("Item Category Code", "Item No.", "Colour Code", Year, "Calendar Week", "To Date", "Is Branch");
        InSeasonItemTracking_LT.SetFilter("Company Name", CompanyFilter_P);
        InSeasonItemTracking_LT.SetRange("Item Category Code", ItemCat_P);
        InSeasonItemTracking_LT.SetFilter("Item No.", ItemNo_P);
        InSeasonItemTracking_LT.SetFilter("Colour Code", Colour_P);
        InSeasonItemTracking_LT.SetFilter("Location Code", LocationFilter_P);
        if InSeasonItemTracking_LT.FindFirst() then
            exit(InSeasonItemTracking_LT."From Date")
        else
            exit(0D);
    end;

    /// <summary>   
    /// Creates or updates price reductions for items in the "In-Season Controlling Matrix".
    /// </summary>
    /// <param name="BETFNInSeasonCtrlgMtx">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="BETFNInSeasonCtrlgMtxGlobal">Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="EntriesModified">VAR Boolean.</param>
    procedure CreateReductions(var BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx"; BETFNInSeasonCtrlgMtxGlobal: Record "BET FN In Season Ctrlg Mtx"; var EntriesModified: Boolean)
    var
        TempBETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx" temporary;
        TempBETFNInSeasonCtrlgMtx2: Record "BET FN In Season Ctrlg Mtx" temporary;
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNInSeasonCtrlgMgt: Codeunit "BET FN In Season Ctrlg Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        CreateReduction: Boolean;
        UpdateReduction: Boolean;
        ProposeGrossSalesPriceValue: Decimal;
        CalculateLbl: Label 'Calculate';
        ContinueQst: Label 'There are %1 with value 0. Continue?', Comment = '%1';
        UpdateItemReductionQst: Label 'There is already a reduction for item %1 in colour %2 with reduction value %3 Euro. Do you want to update them up to/down to %4 Euro?', Comment = '%1 %2 %3 %4';
    begin
        PriceGroup_G := BETFNInSeasonCtrlgMtx."Price Group Filter";
        Clear(BETFNDialogMgt);
        Clear(BETFNInSeasonCtrlgMgt);
        TempBETFNInSeasonCtrlgMtx.Copy(BETFNInSeasonCtrlgMtx, true);
        TempBETFNInSeasonCtrlgMtx2.Copy(BETFNInSeasonCtrlgMtx, true);

        if BETFNInSeasonCtrlgMgt.CheckIfNewPriceIsZero(TempBETFNInSeasonCtrlgMtx2) then
            Error(ContinueQst, TempBETFNInSeasonCtrlgMtx.FieldCaption("New Gr. Sales Price"));

        TempBETFNInSeasonCtrlgMtx.SetFilter("New Gr. Sales Price", '>%1', 0);

        //ML CZ 28.12.12 ...
        BETFNDialogMgt.OpenDialog(TempBETFNInSeasonCtrlgMtx.Count(), CalculateLbl);
        if TempBETFNInSeasonCtrlgMtx.Find('-') then
            repeat
                TempBETFNInSeasonCtrlgMtx2.Reset();
                TempBETFNInSeasonCtrlgMtx2.Get(TempBETFNInSeasonCtrlgMtx."Entry No.");
                if BETFNInSeasonCtrlgMgt.CheckIfRedExist(TempBETFNInSeasonCtrlgMtx2, TempBETFNInSeasonCtrlgMtx2."Gr. Sales Price Red Doc. No.",
                                                           TempBETFNInSeasonCtrlgMtx2."Gr. Sales Price Red Line No.", ProposeGrossSalesPriceValue)
                then begin

                    if ProposeGrossSalesPriceValue <> TempBETFNInSeasonCtrlgMtx2."New Gr. Sales Price" then begin
                        if ConfirmManagement.GetResponse(StrSubstNo(UpdateItemReductionQst, TempBETFNInSeasonCtrlgMtx2."Item No.", TempBETFNInSeasonCtrlgMtx2."Colour Code",
                                   TempBETFNInSeasonCtrlgMtx2."New Gr. Sales Price", ProposeGrossSalesPriceValue), false)
                        then begin
                            UpdateReduction := true;
                            CreateReduction := false;
                        end else begin
                            UpdateReduction := false;
                            CreateReduction := false;
                            TempBETFNInSeasonCtrlgMtx2."New Gr. Sales Price" := ProposeGrossSalesPriceValue;
                        end;
                    end else begin
                        UpdateReduction := false;
                        CreateReduction := false;
                    end;
                    TempBETFNInSeasonCtrlgMtx2.Modify();

                end else begin
                    UpdateReduction := false;
                    CreateReduction := true;
                end;

                if CreateReduction then begin
                    TempBETFNInSeasonCtrlgMtx2.SetFilter("Price Group Filter", PriceGroup_G);
                    BETFNInSeasonCtrlgMgt.CallCreateReduction(TempBETFNInSeasonCtrlgMtx2, BETFNInSeasonCtrlgMtxGlobal."Compression Type", true);
                end else
                    if UpdateReduction then begin
                        BETFNInSeasonCtrlgMgt.UpdateGrSalesPriceRedLine(TempBETFNInSeasonCtrlgMtx2, BETFNPriceMgtLine, true);
                        TempBETFNInSeasonCtrlgMtx2."New Gr. Sales Price" := BETFNPriceMgtLine.Value;
                        TempBETFNInSeasonCtrlgMtx2.Modify();
                    end;
                BETFNDialogMgt.UpdateDialog(0);
            until TempBETFNInSeasonCtrlgMtx.Next() = 0;
        BETFNDialogMgt.CloseDialog();

        EntriesModified := false;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallCreateReduction(var BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx"; CompressionType: Option "Item Category",Item,"Item Colour",SKU; HideValidationDialog: Boolean; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateGrSalesPriceRedLine(var TempBETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx" temporary; var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; HideDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCollectReductions(var BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx"; var Item: Record Item; IncludeNOS: Boolean; IncludeReturn: Boolean; HideValidationDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfRedExist(var TempBETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx" temporary; var DocumentNo: Code[20]; var LineNo: Integer; var ReductionGrossSalesPrice: Decimal; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateMatrixByItemBeforeGetLocationFilter(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; var CompanyFilter_P: Text; var LocationFilter_P: Text; var SkipLocationFilter: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateMatrixByItemBeforeFindItem(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; var Item_PT: Record Item; ShowIgnoredItems_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateMatrixByItemColourBeforeGetLocationFilter(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; var CompanyFilter_P: Text; var LocationFilter_P: Text; var SkipLocationFilter: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateMatrixByItemColourBeforeFindItem(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; var Item_PT: Record Item; ShowIgnoredItems_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckMinFiltering(var InSeasonControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateMatrixByItemCat(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; Summarized_P: Boolean; var IsHandled: Boolean)
    begin
    end;
}

