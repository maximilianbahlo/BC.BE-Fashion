/// <summary>
/// [store-manager]
/// </summary>
codeunit 5594150 "BET FN Mobile Storemanager Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Label Print Job Header" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "BET FN Mob Storemanager Setup" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Salesperson/Purchaser" = r,
                      tabledata "User Setup" = r,
                      tabledata "Value Entry" = r;

    #region general storemanager logic
    /// <summary>
    /// GetStore.
    /// </summary>
    /// <param name="ShowError">Boolean.</param>
    /// <returns>Return value of type Code[10].</returns>
    procedure GetStore(ShowError: Boolean): Code[10]
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
    begin
        exit(BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), ShowError));
    end;

    /// <summary>
    /// CheckTabletClient.
    /// </summary>
    /// <returns>Return variable IsTabletClient of type Boolean.</returns>
    procedure CheckTabletClient() IsTabletClient: Boolean
    var
        ClientTypeManagement: Codeunit "Client Type Management";
    begin
        if ClientTypeManagement.GetCurrentClientType() = ClientType::Tablet then
            IsTabletClient := true
        else
            IsTabletClient := false;
    end;
    #endregion general storemanager logic

    #region ContactStatisticMgt
    /// <summary>
    /// GetContactSalesValues.
    /// </summary>
    /// <param name="SourceType">Enum "BET FN Cont Stat Source Type".</param>
    /// <param name="ContactNo">Code[20].</param>
    /// <param name="Qty">VAR Decimal.</param>
    /// <param name="Amount">VAR Decimal.</param>
    /// <param name="DateFrom">Date.</param>
    /// <param name="DateTo">Date.</param>
    procedure GetContactSalesValues(SourceType: Enum "BET FN Cont Stat Source Type"; ContactNo: Code[20]; var Qty: Decimal; var Amount: Decimal; DateFrom: Date; DateTo: Date)
    var
        ValueEntry: Record "Value Entry";
    begin
        Qty := 0;
        Amount := 0;

        FilterEntries(ValueEntry, Database::Contact, SourceType, ContactNo, DateFrom, DateTo);

        if not ValueEntry.IsEmpty() then begin
            ValueEntry.CalcSums("Item Ledger Entry Quantity", "Sales Amount (Actual)", "Sales Amount (Expected)");
            Qty := ValueEntry."Item Ledger Entry Quantity" * -1;
            Amount := ValueEntry."Sales Amount (Actual)" + ValueEntry."Sales Amount (Expected)";
        end;
    end;

    /// <summary>
    /// GetContactStatistic.
    /// </summary>
    /// <param name="SourceType">Enum "BET FN Cont Stat Source Type".</param>
    /// <param name="ContactNo">Code[20].</param>
    /// <param name="BETFNContactStatisticView">VAR Record "BET FN Contact Statistic View".</param>
    /// <param name="DateFrom">Date.</param>
    /// <param name="DateTo">Date.</param>
    procedure GetContactStatistic(SourceType: Enum "BET FN Cont Stat Source Type"; ContactNo: Code[20]; var BETFNContactStatisticView: Record "BET FN Contact Statistic View"; DateFrom: Date; DateTo: Date)
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        SizesAssigned: Record "BET FN Sizes Assigned";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        Location: Record Location;
        ValueEntry: Record "Value Entry";
        Amount: Decimal;
        Qty: Decimal;
        LastEntry: Integer;
    begin
        if not BETFNContactStatisticView.IsTemporary() then
            exit;
        BETFNContactStatisticView.Reset();
        BETFNContactStatisticView.DeleteAll();

        FilterEntries(ValueEntry, Database::Contact, SourceType, ContactNo, DateFrom, DateTo);

        if ValueEntry.FindSet() then
            repeat
                Qty := ValueEntry."Item Ledger Entry Quantity" * -1;
                Amount := ValueEntry."Sales Amount (Actual)" + ValueEntry."Sales Amount (Expected)";

                if CheckStoreStatisticEntry(BETFNContactStatisticView, Database::Item, ValueEntry."Item No.", '', Qty, Amount, LastEntry) then begin
                    if Item."No." <> ValueEntry."Item No." then begin
                        Item.Get(ValueEntry."Item No.");
                        Item.CalcFields("BET FN Item Category Desc");
                    end;
                    BETFNContactStatisticView.Description := CopyStr(Item.Description, 1, 50);
                    BETFNContactStatisticView."Brick View 1" := Item."No.";
                    BETFNContactStatisticView."Brick View 2" := CopyStr(Item.Description, 1, 50);
                    BETFNContactStatisticView."Brick View 3" := Qty;
                    BETFNContactStatisticView."Brick View 4" := CopyStr(Item."BET FN Item Category Desc", 1, 50);
                    BETFNContactStatisticView."Brick View 5" := Amount;
                    BETFNContactStatisticView."Brick View 6" := '';
                    BETFNContactStatisticView.Modify();
                end;
                if CheckStoreStatisticEntry(BETFNContactStatisticView, Database::"BET FN Sizes Assigned", ValueEntry."BET FN Size Run", ValueEntry."BET FN Size", Qty, Amount, LastEntry) then begin
                    if (SizesAssigned."Size Run" <> ValueEntry."BET FN Size Run") and (SizesAssigned.Size <> ValueEntry."BET FN Size") then
                        SizesAssigned.Get(ValueEntry."BET FN Size Run", ValueEntry."BET FN Size");
                    BETFNContactStatisticView."Item No." := ValueEntry."Item No.";
                    BETFNContactStatisticView.Description := SizesAssigned."Size Run" + ' ' + SizesAssigned.Size;
                    BETFNContactStatisticView."Brick View 1" := SizesAssigned."Size Run";
                    BETFNContactStatisticView."Brick View 2" := SizesAssigned.Size;
                    BETFNContactStatisticView."Brick View 3" := Qty;
                    BETFNContactStatisticView."Brick View 4" := '';
                    BETFNContactStatisticView."Brick View 5" := Amount;
                    BETFNContactStatisticView."Brick View 6" := '';
                    BETFNContactStatisticView.Modify();
                end;
                if CheckStoreStatisticEntry(BETFNContactStatisticView, Database::"Item Category", ValueEntry."BET FN Item Category Code", '', Qty, Amount, LastEntry) then begin
                    if ItemCategory.Code <> ValueEntry."BET FN Item Category Code" then
                        ItemCategory.Get(ValueEntry."BET FN Item Category Code");

                    BETFNMainWaregroup.Get(ItemCategory."BET FN Main Waregroup");
                    BETFNContactStatisticView.Description := CopyStr(ItemCategory.Description, 1, 50);
                    BETFNContactStatisticView."Brick View 1" := ItemCategory.Code;
                    BETFNContactStatisticView."Brick View 2" := CopyStr(ItemCategory.Description, 1, 50);
                    BETFNContactStatisticView."Brick View 3" := Qty;
                    // BETFNContactStatisticView."Brick View 4" := ItemCategory."Main Waregroup Description";
                    BETFNContactStatisticView."Brick View 4" := BETFNMainWaregroup.Description;
                    BETFNContactStatisticView."Brick View 5" := Amount;
                    BETFNContactStatisticView."Brick View 6" := '';
                    BETFNContactStatisticView.Modify();
                end;
                if CheckStoreStatisticEntry(BETFNContactStatisticView, Database::Location, ValueEntry."Location Code", '', Qty, Amount, LastEntry) then begin
                    if Location.Code <> ValueEntry."Location Code" then
                        Location.Get(ValueEntry."Location Code");
                    BETFNContactStatisticView.Description := CopyStr(Location.Name, 1, 50);
                    BETFNContactStatisticView."Brick View 1" := Location.Code;
                    BETFNContactStatisticView."Brick View 2" := CopyStr(Location.Name, 1, 50);
                    BETFNContactStatisticView."Brick View 3" := Qty;
                    BETFNContactStatisticView."Brick View 4" := Location."Name 2";
                    BETFNContactStatisticView."Brick View 5" := Amount;
                    BETFNContactStatisticView."Brick View 6" := '';
                    BETFNContactStatisticView.Modify();
                end;
                if CheckStoreStatisticEntry(BETFNContactStatisticView, Database::"Item Ledger Entry", Format(ValueEntry."Entry No."), '', Qty, Amount, LastEntry) then begin
                    if Item."No." <> ValueEntry."Item No." then
                        Item.Get(ValueEntry."Item No.");
                    BETFNContactStatisticView.Description := CopyStr(ValueEntry.Description, 1, 50);
                    BETFNContactStatisticView."Item No." := ValueEntry."Item No.";
                    BETFNContactStatisticView."Variant Code" := ValueEntry."Variant Code";
                    BETFNContactStatisticView."Posting Date" := ValueEntry."Posting Date";
                    BETFNContactStatisticView."Location Code" := ValueEntry."Location Code";
                    BETFNContactStatisticView."Brick View 1" := Format(ValueEntry."Posting Date");
                    BETFNContactStatisticView."Brick View 2" := CopyStr(Item.Description, 1, 50);
                    BETFNContactStatisticView."Brick View 3" := Qty;
                    BETFNContactStatisticView."Brick View 4" := ValueEntry."BET FN Size";
                    BETFNContactStatisticView."Brick View 5" := Amount;
                    if (ColoursAssigned."Item No." <> ValueEntry."Item No.") and (ColoursAssigned."Colour Code" <> ValueEntry."BET FN Colour") then
                        if ColoursAssigned.Get(ValueEntry."Item No.", ValueEntry."BET FN Colour") then
                            BETFNContactStatisticView."Brick View 6" := ColoursAssigned."Colour Description";
                    BETFNContactStatisticView.Modify();
                end;
            //if CheckStoreStatisticEntry(BETFNContactStatisticView,Database::"POS Receipt",Format(ValueEntry."Receipt No."),Format(ValueEntry."POS Process No."),Qty,Amount,LastEntry) then begin
            // if CheckStoreStatisticEntry(BETFNContactStatisticView, Database::"POS Receipt", Format(ValueEntry."Document No."), Format(ValueEntry."External Document No."), Qty, Amount, LastEntry) then begin
            //     BETFNContactStatisticView."Posting Date" := ValueEntry."Posting Date";
            //     BETFNContactStatisticView."Location Code" := ValueEntry."Location Code";
            //     Location.Get(ValueEntry."Location Code");
            //     BETFNContactStatisticView."Source No." := Location.Name;
            //     BETFNContactStatisticView.Description := Format(ValueEntry."Posting Date");
            //     BETFNContactStatisticView."Brick View 1" := Format(ValueEntry."Posting Date");
            //     BETFNContactStatisticView."Brick View 2" := ValueEntry."Location Code";
            //     BETFNContactStatisticView."Brick View 3" := Qty;
            //     BETFNContactStatisticView."Brick View 4" := '';
            //     BETFNContactStatisticView."Brick View 5" := Amount;
            //     BETFNContactStatisticView."Brick View 6" := '';
            //     BETFNContactStatisticView.Modify();
            // end;
            until ValueEntry.Next() = 0;
    end;

    /// <summary>
    /// GetNoOfStoreStatisticEntries.
    /// </summary>
    /// <param name="BETFNContactStatisticView">VAR Record "BET FN Contact Statistic View".</param>
    /// <param name="SourceTable">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure GetNoOfStoreStatisticEntries(var BETFNContactStatisticView: Record "BET FN Contact Statistic View"; SourceTable: Integer): Integer
    begin
        BETFNContactStatisticView.Reset();
        BETFNContactStatisticView.SetRange("Source Table", SourceTable);
        exit(BETFNContactStatisticView.Count());
    end;

    /// <summary>
    /// GetSalesperson.
    /// </summary>
    /// <param name="ShowError">Boolean.</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetSalesperson(ShowError: Boolean): Code[20]
    var
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        UserSetup: Record "User Setup";
        NoSalesPerErr: Label 'User %1 has no salesperson assigned in %2.', Comment = '%1, %2';
        SalesPersNotFoundErr: Label 'Salesperson %1 not found.', Comment = '%1';
        UserNotFoundErr: Label 'No %2 found for User %1.', Comment = '%1, %2';
    begin
        if not UserSetup.Get(UserId()) then
            if ShowError then
                Error(UserNotFoundErr, UserSetup.TableCaption(), UserId())
            else
                exit('');

        if UserSetup."Salespers./Purch. Code" = '' then
            if ShowError then
                Error(NoSalesPerErr, UserId(), UserSetup.TableCaption())
            else
                exit('');

        if not SalespersonPurchaser.Get(UserSetup."Salespers./Purch. Code") then
            if ShowError then
                Error(SalesPersNotFoundErr)
            else
                exit('');

        exit(SalespersonPurchaser.Code);
    end;

    /// <summary>
    /// Opens the mob inventory matrix with filters specfied by function parameters. 
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ShowInventory"></param>
    /// <param name="ShowSales"></param>
    /// <param name="ShowPurchOrder"></param>
    procedure OpenItemInfoMatrix(var Item: Record Item; ShowInventory: Boolean; ShowSales: Boolean; ShowPurchOrder: Boolean)
    var
        BETFNMobileInventoryMatrix: Page "BET FN Mobile Inventory Matrix";
    begin
        Clear(BETFNMobileInventoryMatrix);
        BETFNMobileInventoryMatrix.SetItemFilter(Item."No.");
        if Item.GetFilter("BET FN Colour Filter") <> '' then
            BETFNMobileInventoryMatrix.SetColourFilter(CopyStr(Item.GetFilter("BET FN Colour Filter"), 1, 250));

        if Item.GetFilter("BET FN Size Run Filter") <> '' then
            BETFNMobileInventoryMatrix.SetSizeRunFilter(CopyStr(Item.GetFilter("BET FN Size Run Filter"), 1, 250));

        BETFNMobileInventoryMatrix.SetSkipSales(not ShowSales);
        BETFNMobileInventoryMatrix.SetSkipPurchases(not ShowPurchOrder);
        BETFNMobileInventoryMatrix.Run();
    end;

    /// <summary>
    /// ShowStoreStatisticEntries.
    /// </summary>
    /// <param name="BETFNContactStatisticView">VAR Record "BET FN Contact Statistic View".</param>
    /// <param name="SourceTable">Integer.</param>
    /// <param name="Contact">Code[20].</param>
    procedure ShowStoreStatisticEntries(var BETFNContactStatisticView: Record "BET FN Contact Statistic View"; SourceTable: Integer; Contact: Code[20])
    var
        BETFNContactStatisticViewPage: Page "BET FN Contact Statistic View";
        BETFNTempItemList: Page "BET FN Temp Item List";
    begin
        if SourceTable = Database::Item then begin
            BETFNTempItemList.SetItemsFromStatisticView(BETFNContactStatisticView);
            BETFNTempItemList.Run();
            exit;
        end;

        BETFNContactStatisticView.Reset();
        BETFNContactStatisticViewPage.SetParam(BETFNContactStatisticView, SourceTable, Contact);
        if SourceTable = Database::"Item Ledger Entry" then begin
            BETFNContactStatisticViewPage.LookupMode(true);
            if BETFNContactStatisticViewPage.RunModal() = Action::LookupOK then;
        end else
            BETFNContactStatisticViewPage.Run();
    end;

    local procedure CheckStoreStatisticEntry(var BETFNContactStatisticView: Record "BET FN Contact Statistic View"; SourceTable: Integer; SourceNo: Code[20]; SourceNo2: Code[20]; Qty: Decimal; Amount: Decimal; var LastEntry: Integer): Boolean
    begin
        if (SourceTable = 0) then
            exit(false);

        if SourceNo = '' then
            exit(false);

        case SourceTable of
            Database::"BET FN Sizes Assigned":
                if SourceNo2 = '' then
                    exit(false);
        end;

        if LastEntry = 0 then begin
            BETFNContactStatisticView.Reset();
            if BETFNContactStatisticView.FindLast() then
                LastEntry := BETFNContactStatisticView."Entry No.";
        end;

        BETFNContactStatisticView.Reset();
        // if SourceTable = Database::"POS Receipt" then begin
        //     BETFNContactStatisticView.SetRange("Receipt No.", SourceNo + SourceNo2);
        // end else begin
        BETFNContactStatisticView.SetRange("Source No.", SourceNo);
        BETFNContactStatisticView.SetRange("Source No. 2", SourceNo2);
        // end;
        BETFNContactStatisticView.SetRange("Source Table", SourceTable);
        if not BETFNContactStatisticView.Find('-') then begin
            BETFNContactStatisticView.Init();
            LastEntry += 1;
            BETFNContactStatisticView."Entry No." := LastEntry;
            BETFNContactStatisticView."Source Table" := SourceTable;
            // if SourceTable = Database::"POS Receipt" then begin
            //     BETFNContactStatisticView."Receipt No." := SourceNo + SourceNo2;
            // end else begin
            BETFNContactStatisticView."Source No." := SourceNo;
            BETFNContactStatisticView."Source No. 2" := SourceNo2;
            // end;
            BETFNContactStatisticView.Quantity := Qty;
            BETFNContactStatisticView."Sales Amount" := Amount;
            BETFNContactStatisticView.Insert();
            exit(true);
        end else begin
            BETFNContactStatisticView.Quantity += Qty;
            BETFNContactStatisticView."Sales Amount" += Amount;
            BETFNContactStatisticView.Modify();
            exit(false);
        end;
    end;

    local procedure FilterEntries(var ValueEntry: Record "Value Entry"; SourceTable: Integer; SourceType: Enum "BET FN Cont Stat Source Type"; SourceNo: Code[20]; DateFrom: Date; DateTo: Date)
    begin
        case SourceTable of
            Database::Contact:
                begin
                    case SourceType of
                        SourceType::Contact:
                            ValueEntry.SetRange("BET FN Contact No", SourceNo);
                        SourceType::Customer:
                            begin
                                ValueEntry.SetRange("Source Type", ValueEntry."Source Type"::Customer);
                                ValueEntry.SetRange("Source No.", SourceNo);
                            end;
                    end;
                    ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);
                end;
            Database::Location:
                begin
                    ValueEntry.SetRange("Location Code", SourceNo);
                    ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);
                end;
        end;
        if (DateFrom <> 0D) or (DateTo <> 0D) then begin
            if DateTo = 0D then
                DateTo := Today();
            ValueEntry.SetRange("Posting Date", DateFrom, DateTo);
        end;
    end;

    /// <summary>
    /// GetInventorySelectionLoc.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetInventorySelectionLoc(var Item: Record Item): Decimal
    var
        SelectionLocationFilter: Code[250];
    begin
        SelectionLocationFilter := GetSelectionLocation();
        if SelectionLocationFilter <> '' then
            exit(GetInventory(Item, SelectionLocationFilter))
        else
            exit(0);
    end;

    local procedure GetInventory(var Item: Record Item; LocationFilter: Code[250]): Decimal
    begin
        if LocationFilter <> '' then
            Item.SetFilter("Location Filter", LocationFilter);
        Item.CalcFields(Inventory);
        exit(Item.Inventory);
    end;

    /// <summary>
    /// GetInventoryForLocation.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="LocationCode">Code[10].</param>
    /// <param name="VariantCode">Code[10].</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="SizeCode">Code[10].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetInventoryForLocation(ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10]): Decimal
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit(0);

        Item.SetRange("Location Filter", LocationCode);
        if VariantCode <> '' then
            Item.SetRange("Variant Filter", VariantCode)
        else begin
            if ColourCode <> '' then
                Item.SetRange("BET FN Colour Filter", ColourCode);
            if SizeRunCode <> '' then
                Item.SetRange("BET FN Colour Filter", SizeRunCode);
            if SizeCode <> '' then
                Item.SetRange("BET FN Colour Filter", SizeCode);
        end;
        Item.CalcFields(Inventory);
        exit(Item.Inventory);
    end;

    /// <summary>
    /// GetSelectionLocation.
    /// </summary>
    /// <returns>Return value of type Code[10].</returns>
    procedure GetSelectionLocation(): Code[10]
    var
    // CashRegisterSetup_LT: Record 80021;
    begin
        // CashRegisterSetup_LT.SetRange(Location, GetStore(true));
        // CashRegisterSetup_LT.SetFilter("Selection Slip Inventory", '<>%1');
        // if CashRegisterSetup_LT.FindFirst then
        //     exit(CashRegisterSetup_LT."Selection Slip Inventory");
    end;

    /// <summary>
    /// GetCentralLocation.
    /// </summary>
    /// <returns>Return value of type Code[250].</returns>
    procedure GetCentralLocation(): Code[250]
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        exit(BETFNFashionSetup."Central Warehouse Retail");
    end;

    /// <summary>
    /// GetInventoryCentralLoc.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetInventoryCentralLoc(var Item: Record Item): Decimal
    var
        CentralLocationFilter: Code[250];
    begin
        CentralLocationFilter := GetCentralLocation();
        if CentralLocationFilter <> '' then
            exit(GetInventory(Item, CentralLocationFilter))
        else
            exit(0);
    end;

    /// <summary>
    /// ShowItemVariants.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    procedure ShowItemVariants(ItemNo: Code[20])
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.Reset();
        ItemVariant.SetRange(ItemVariant."Item No.", ItemNo);
        Page.RunModal(Page::"BET FN Item Search Mob. Vrnts.", ItemVariant);
    end;

    /// <summary>
    /// ShowItemColours.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    procedure ShowItemColours(ItemNo: Code[20])
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNMobileAssignedColours: Page "BET FN Mobile Assigned Colours";
    begin
        BETFNColoursAssigned.FilterGroup(2);
        BETFNColoursAssigned.SetRange("Item No.", ItemNo);
        BETFNColoursAssigned.FilterGroup(0);

        BETFNMobileAssignedColours.SetTableView(BETFNColoursAssigned);
        BETFNMobileAssignedColours.RunModal();
    end;

    /// <summary>
    /// OpenMatrix.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="LocationFilter">Code[250].</param>
    /// <param name="ShowInventory">Boolean.</param>
    /// <param name="ShowSales">Boolean.</param>
    /// <param name="ShowPurchOrder">Boolean.</param>
    procedure OpenMatrix(ItemNo: Code[20]; LocationFilter: Code[250]; ShowInventory: Boolean; ShowSales: Boolean; ShowPurchOrder: Boolean)
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit;

        if LocationFilter <> '' then
            Item.SetFilter("Location Filter", LocationFilter);

        OpenItemInfoMatrix(Item, ShowInventory, ShowSales, ShowPurchOrder);
    end;
    #endregion ContactStatisticMgt


    /// <summary>
    /// CreateLabelPrintJob.
    /// </summary>
    /// <param name="SourceType">Integer.</param>
    /// <param name="SourceSubType">Integer.</param>
    /// <param name="SourceNo">Code[20].</param>
    procedure CreateLabelPrintJob(SourceType: Integer; SourceSubType: Integer; SourceNo: Code[20])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        Location: Record Location;
        UserSetup: Record "User Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
        BETFNLabelPrintJob: Page "BET FN Label Print Job";
        LabelType: Code[10];
        LocationFilter: Code[10];
        SalesCode: Code[20];
    begin
        // Find Price Group for Location
        LocationFilter := GetStore(true);
        if LocationFilter <> '' then
            if Location.Get(LocationFilter) then
                SalesCode := Location."BET FN Location Price Group";

        if SalesCode = '' then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            SalesCode := BETFNFashionSetup."Retail Price Group";
        end;

        BETFNMobStoremanagerSetup.Get();
        UserSetup.Get(UserId());

        // Set Default Label Type 
        if BETFNMobStoremanagerSetup."Default Label Type" <> '' then
            LabelType := BETFNMobStoremanagerSetup."Default Label Type"
        else
            LabelType := '';


        BETFNLabelPrintJobMgt.CreateLabelPrintJobHeader(
            BETFNLabelPrintJobHeader, // PrintJobHeader as var
            SourceType, // SourceType
            SourceSubType, // SourceSubType
            SourceNo, // SourceNo
            LabelType, // LabelTypeCode
            UserSetup."BET FN Default Printer Name", // PrinterName
            Location.Code, // LocationCode
            '', // CurrencyCode
            BETFNLabelPrintJobHeader."Sales Type"::"Customer Price Group", // SalesType
            SalesCode, // SalesCode
            WorkDate() // // SalesPriceDate
        );

        BETFNLabelPrintJob.SetTableView(BETFNLabelPrintJobHeader);
        BETFNLabelPrintJob.SetRecord(BETFNLabelPrintJobHeader);
        BETFNLabelPrintJob.Run();
    end;

    /// <summary>
    /// Creates a Warehouse Receipt for a Transfer Order (Shipment) if this was configured in the Store Manager Setup.
    /// </summary>
    /// <param name="TransferHeader">The Warehouse Receipt will created for this Transfer Order (Ship)</param>
    internal procedure CreateWarehouseReceiptForTransferShipment(var TransferHeader: Record "Transfer Header")
    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        GetSourceDocInbound: Codeunit "Get Source Doc. Inbound";
    begin
        if not BETFNMobStoremanagerSetup.Get() then
            exit;

        if not BETFNMobStoremanagerSetup."Auto Warehouse Receipt" then
            exit;

        if TransferHeader."In-Transit Code" = '' then
            exit;

        GetSourceDocInbound.CreateFromInbndTransferOrderHideDialog(TransferHeader);
    end;
}