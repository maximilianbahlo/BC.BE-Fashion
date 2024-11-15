/// <summary>
/// 
/// 
/// Modules: [in-season-controlling]
/// </summary>
page 5407582 "BET FN In Seas Ctrlg Mtx"
{
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part
    // beterna FD 04.09.18  - Merge JF/ML-Erweiterungen
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert:
    //                             - "Calendar WeekVisible" -> CalendarWeekVisible_G
    //                             - "Weekly Stock TurnoverVisible" -> WeeklyStockTurnoverVisible_G
    //                             - "Weekly Sales RateVisible" -> WeeklySalesRateVisible_G
    //                             - "Cumulated Sales Qty.Visible" -> CumulatedSalesQtyVisible_G
    //                             - "Branch Ending InventoryVisible" -> BranchEndingInventoryVisible_G
    //                             - "Item Runtime SinceVisible" -> ItemRuntimeSinceVisible_G
    //                             - "Ignore ItemVisible" -> IgnoreItemVisible_G
    //                             - "Item No.Visible" -> ItemNoVisible_G
    //                             - "No. 2Visible" -> No2Visible_G
    //                             - "Colour CodeVisible" -> ColourCodeVisible_G
    //                             - "Colour TextVisible" -> ColourTextVisible_G
    //                             - "First Receipt DateVisible" -> FirstReceiptDateVisible_G
    //                             - "First Gross Sales PriceVisible" -> FirstGrossSalesPriceVisible_G
    //                             - "First Reduction DateVisible" -> FirstReductionDateVisible_G
    //                             - "Second Reduction DateVisible" -> SecondReductionDateVisible_G
    //                             - "Total Sales QuantityVisible" -> TotalSalesQuantityVisible_G
    //                             - "Total Ending InventoryVisible" -> TotalEndingInventoryVisible_G
    //                             - "Current Gr. Sales PriceVisible" -> CurrentGrSalesPriceVisible_G
    //                             - "Realized CalculationVisible" -> RealizedCalculationVisible_G
    //                             - "Ignore ItemEditable" -> IgnoreItemEditable_G

    ApplicationArea = All;
    Caption = 'In-Season Controlling Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = ListPlus;
    ShowFilter = true;
    SourceTable = "BET FN In Season Ctrlg Mtx";
    UsageCategory = Tasks;
    SourceTableTemporary = true;
    DataCaptionExpression = '';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(CompressionType; InSeasonControllingMatrix_GT."Compression Type")
                {
                    ToolTip = 'Specifies the Compression Type.';
                    Caption = 'Compression Type';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::CompressionType);
                        CurrPage.Subpage.Page.SetCompressionType(InSeasonControllingMatrix_GT."Compression Type");
                    end;
                }
                field(CompanyFilter; InSeasonControllingMatrix_GT."Company Filter")
                {
                    ToolTip = 'Specifies the Company Filter.';
                    Caption = 'Company Filter';
                    Enabled = false;
                    Importance = Additional;
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        // beterna FD 04.09.18

                        if Page.RunModal(0, Company_GT) = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Company Filter" := Company_GT.Name;
                            GOnAfterValidate(VarType_G::Company);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Company);
                    end;
                }
                field(ItemCategoryFilter; InSeasonControllingMatrix_GT."Item Category Filter")
                {
                    ToolTip = 'Specifies the Item Category Filter.';
                    Caption = 'Item Category Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCategories_LP: Page "Item Categories";
                    begin
                        // beterna FD 04.09.18
                        ItemCategories_LP.LookupMode(true);
                        if ItemCategories_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Item Category Filter" := CopyStr(ItemCategories_LP.GetSelectionFilter(), 1, MaxStrLen(InSeasonControllingMatrix_GT."Item Category Filter"));
                            GOnAfterValidate(VarType_G::ItemCategory);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::ItemCategory);
                    end;
                }
                field(ItemFilter; InSeasonControllingMatrix_GT."Item No. Filter")
                {
                    ToolTip = 'Specifies the Item Filter.';
                    Caption = 'Item Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList_LP: Page "Item List";
                    begin
                        if InSeasonControllingMatrix_GT."Item Category Filter" <> '' then begin
                            Item_GT.Reset();
                            Item_GT.SetCurrentKey("Item Category Code", "No.", "BET FN In Seas Show Item Trkg");
                            Item_GT.SetFilter("Item Category Code", InSeasonControllingMatrix_GT."Item Category Filter");
                        end else
                            Item_GT.Reset();


                        // beterna FD 04.09.18
                        ItemList_LP.LookupMode(true);
                        ItemList_LP.SetTableView(Item_GT);
                        if ItemList_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Item No. Filter" := CopyStr(ItemList_LP.GetSelectionFilter(), 1, MaxStrLen(InSeasonControllingMatrix_GT."Item No. Filter"));
                            GOnAfterValidate(VarType_G::ItemNo);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::ItemNo);
                    end;
                }
                field(ColourFiler; InSeasonControllingMatrix_GT."Colour Filter")
                {
                    ToolTip = 'Specifies the Colour Filer.';
                    Caption = 'Colour Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Colours_LP: Page "BET FN Colours";
                    begin
                        // beterna FD 04.09.18
                        Colours_LP.LookupMode(true);
                        if Colours_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Colour Filter" := CopyStr(Colours_LP.GetSelectionFilter(), 1, MaxStrLen(InSeasonControllingMatrix_GT."Colour Filter"));
                            ;
                            GOnAfterValidate(VarType_G::Colour);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Colour);
                    end;
                }
                field(SeasonFilter; InSeasonControllingMatrix_GT."Season Filter")
                {
                    ToolTip = 'Specifies the Season Filter.';
                    Caption = 'Season Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Season_LP: Page "BET FN Season";
                    begin
                        // beterna FD 04.09.18
                        Season_LP.LookupMode(true);
                        if Season_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Season Filter" := CopyStr(Season_LP.GetSelectionFilter_FN(), 1, MaxStrLen(InSeasonControllingMatrix_GT."Season Filter"));
                            GOnAfterValidate(VarType_G::Season);
                        end;
                        Season_GT.FilterGroup(2);
                        //TODO Season_GT.SetRange("Season Mode",Season_GT."Season Mode"::"0");
                        Season_GT.FilterGroup(0);
                        if Page.RunModal(0, Season_GT) = Action::LookupOK then begin
                            if (StrPos(InSeasonControllingMatrix_GT."Season Filter", '..') <> 0) or
                               (StrPos(InSeasonControllingMatrix_GT."Season Filter", '|') <> 0) or
                               (StrPos(InSeasonControllingMatrix_GT."Season Filter", '&') <> 0)
                            then
                                InSeasonControllingMatrix_GT."Season Filter" := CopyStr(InSeasonControllingMatrix_GT."Season Filter" + Season_GT.Code, 1, MaxStrLen(InSeasonControllingMatrix_GT."Season Filter"))
                            else
                                InSeasonControllingMatrix_GT."Season Filter" := Season_GT.Code;
                            GOnAfterValidate(VarType_G::Season);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Season);
                    end;
                }
                field(VendorFilter; InSeasonControllingMatrix_GT."Vendor Filter")
                {
                    ToolTip = 'Specifies the Vendor Filter.';
                    Caption = 'Vendor Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VendorList_LP: Page "Vendor List";
                    begin
                        // beterna BB GVO 13.11.17...
                        VendorList_LP.LookupMode(true);
                        if VendorList_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Vendor Filter" := CopyStr(VendorList_LP.GetSelectionFilter(), 1, MaxStrLen(InSeasonControllingMatrix_GT."Vendor Filter"));
                            GOnAfterValidate(VarType_G::Vendor);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Vendor);
                    end;
                }
                field(LocationFilter; InSeasonControllingMatrix_GT."Location Filter")
                {
                    ToolTip = 'Specifies the Location Filter.';
                    Caption = 'Location / Branch Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList_LP: Page "Location List";
                    begin
                        // beterna FD 04.09.18
                        LocationList_LP.LookupMode(true);
                        if LocationList_LP.RunModal() = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Location Filter" := CopyStr(LocationList_LP.GetSelectionFilter(), 1, MaxStrLen(InSeasonControllingMatrix_GT."Location Filter"));
                            GOnAfterValidate(VarType_G::Location);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Location);  // bbeterna FD 04.09.18
                    end;
                }
                field(PriceGroupFilter; InSeasonControllingMatrix_GT."Price Group Filter")
                {
                    ToolTip = 'Specifies the Customer Price Group Filter.';
                    Caption = 'Price Group Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        // beterna BB GVO 13.11.17...
                        if Page.RunModal(0, CustomerPriceGroup_GT) = Action::LookupOK then begin
                            InSeasonControllingMatrix_GT."Price Group Filter" := CustomerPriceGroup_GT.Code;
                            GOnAfterValidate(VarType_G::PriceGroup);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::PriceGroup);  // beterna FD 04.09.18
                    end;
                }
                field(DateFilter; InSeasonControllingMatrix_GT."Date Filter")
                {
                    ToolTip = 'Specifies the Date Filter.';
                    Caption = 'Start Date Filter';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::StartDate);  // beterna FD 04.09.18
                    end;
                }
                field(SeasonTypeFilter; InSeasonControllingMatrix_GT."Season Type Filter")
                {
                    ToolTip = 'Specifies the Season Type Filter.';
                    Caption = 'Season Type';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::SeasonType);
                    end;
                }
                field(ReducedFilter; InSeasonControllingMatrix_GT."Reduced Filter")
                {
                    ToolTip = 'Specifies the Reduced Filter.';
                    Caption = 'Reduced Filter';
                    OptionCaption = 'All Items,Reduced,Not Reduced';

                    trigger OnValidate()
                    begin
                        UpdateReductionAmount();

                        CurrPage.Update(false);
                    end;
                }
                field(SalesRateTo; InSeasonControllingMatrix_GT."Sales Rate To Filter")
                {
                    ToolTip = 'Specifies "Sales Rate to".';
                    BlankZero = true;
                    Caption = 'Sales Rate to';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::ItemNo);  // beterna BB FD 17.10.17
                    end;
                }
                field(ReductionSum; ReductionSum_G)
                {
                    ToolTip = 'Specifies "Open Reduction Amount".';
                    BlankZero = true;
                    Caption = 'Open Reduction Amount';
                    Editable = false;
                    Style = AttentionAccent;
                    StyleExpr = true;
                }
            }
            group(Settings)
            {
                Caption = 'Settings';
                field("InSeasonControllingMatrix_GT.Summary"; InSeasonControllingMatrix_GT.Summary)
                {
                    ToolTip = 'Specifies the Summary.';
                    Caption = 'Summary';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarType_G::Summary);
                    end;
                }
                field(OnlyWithInventory; InSeasonControllingMatrix_GT."Only With Inventory")
                {
                    ToolTip = 'Specifies if "Only Items with Inventory" is enabled.';
                    Caption = 'Only Items with Inventory';
                }
                field("Show Ignored Items"; InSeasonControllingMatrix_GT."Show Ignored Items")
                {
                    ToolTip = 'Specifies if "Ignored Items (Yes/No)" is enabled.';
                    Caption = 'Ignored Items (Yes/No)';
                }
                field("Calc. No. Of Branches"; CalcNoOfBranches_G)
                {
                    ToolTip = 'Specifies if the number of branches with inventory will be calculated.';
                    Caption = 'Calc. No. of Branches with Inventory';
                }
                field("Calc. With Swimming Loc."; CalcWithSwimmingLoc_G)
                {
                    ToolTip = 'Specifies if "advice locations" are used for calculation.';
                    Caption = 'Calc. with Advice Location';
                }
            }
            part(Subpage; "BET FN In Seas Ctrlg Mtx Sub")
            {
                Caption = 'Matrix Lines';
            }
        }
        area(FactBoxes)
        {
            part(Control1117300004; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Provider = Subpage;
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = Subpage;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
            }
            part(InSeasonSubpage; "BET FN In Season Subpage")
            {
                Provider = Subpage;
                SubPageLink = "Entry No." = field("Entry No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Visible = false;
            }
            action(Calculate)
            {
                Caption = 'Calculate';
                ToolTip = 'Calculate';
                Image = CalculateLines;
                ShortcutKey = 'F7';

                trigger OnAction()
                begin
                    CallMatrixCreation();
                    CurrPage.Subpage.Page.ActivateFirstLine();
                end;
            }
            action("Propose Reduction")
            {
                Caption = 'Propose Reduction';
                ToolTip = 'Propose Reduction';
                Enabled = false;
                Image = SalesLineDisc;
                Visible = false;

                trigger OnAction()
                begin
                    Clear(ControllingMatrixMgt_GC);
                    ControllingMatrixMgt_GC.CallCreateReduction(Rec, InSeasonControllingMatrix_GT."Compression Type", true);
                end;
            }
            action("Create Reductions")
            {
                Caption = 'Create New Reductions';
                Image = Discount;
                ToolTip = 'Create price management documents for collected reductions.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#27681 - Pending removal - Action has been moved to the subpage.';
                ObsoleteTag = '23.0';

                trigger OnAction()
                var
                    TempControllingMatrix2_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                    TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                    GrossSalesPriceRedLine_LT: Record "BET FN Price Mgt Line";
                    DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
                    ControllingMatrixMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateReduction_L: Boolean;
                    UpdateReduction_L: Boolean;
                    ProposeGrossSalesPriceValue_L: Decimal;
                    CalculateLbl: Label 'Calculate';
                    ContinueErr: Label 'There are %1 with value 0. Continue?', Comment = '%1';
                    UpdateReductionQst: Label 'There is already a reduction for item %1 in colour %2 with reduction value %3 Euro. Do you want to update them up to/down to %4 Euro?', Comment = '%1 %2 %3 %4';
                begin
                    // beterna FD 04.09.18
                    Clear(DialogMgt_LC);
                    Clear(ControllingMatrixMgt_LC);
                    TempControllingMatrix_LTT.Copy(Rec, true);
                    TempControllingMatrix2_LTT.Copy(Rec, true);

                    if ControllingMatrixMgt_LC.CheckIfNewPriceIsZero(TempControllingMatrix2_LTT) then
                        Error(ContinueErr, TempControllingMatrix_LTT.FieldCaption("New Gr. Sales Price"));

                    TempControllingMatrix_LTT.SetFilter("New Gr. Sales Price", '>%1', 0);

                    DialogMgt_LC.OpenDialog(TempControllingMatrix_LTT.Count(), CalculateLbl);
                    if TempControllingMatrix_LTT.Find('-') then
                        repeat
                            TempControllingMatrix2_LTT.Reset();
                            TempControllingMatrix2_LTT.Get(TempControllingMatrix_LTT."Entry No.");
                            if ControllingMatrixMgt_LC.CheckIfRedExist(TempControllingMatrix2_LTT, TempControllingMatrix2_LTT."Gr. Sales Price Red Doc. No.",
                                                                       TempControllingMatrix2_LTT."Gr. Sales Price Red Line No.", ProposeGrossSalesPriceValue_L)
                            then begin

                                if ProposeGrossSalesPriceValue_L <> TempControllingMatrix2_LTT."New Gr. Sales Price" then begin
                                    if ConfirmManagement.GetResponse(StrSubstNo(UpdateReductionQst, TempControllingMatrix2_LTT."Item No.", TempControllingMatrix2_LTT."Colour Code",
                                               TempControllingMatrix2_LTT."New Gr. Sales Price", ProposeGrossSalesPriceValue_L), false)
                                    then begin
                                        UpdateReduction_L := true;
                                        CreateReduction_L := false;
                                    end else begin
                                        UpdateReduction_L := false;
                                        CreateReduction_L := false;
                                        TempControllingMatrix2_LTT."New Gr. Sales Price" := ProposeGrossSalesPriceValue_L;
                                    end;
                                end else begin
                                    UpdateReduction_L := false;
                                    CreateReduction_L := false;
                                end;
                                TempControllingMatrix2_LTT.Modify();

                            end else begin
                                UpdateReduction_L := false;
                                CreateReduction_L := true;
                            end;

                            if CreateReduction_L then begin
                                TempControllingMatrix2_LTT."Price Group Filter" := InSeasonControllingMatrix_GT."Price Group Filter";
                                TempControllingMatrix2_LTT.SetFilter("Price Group Filter", InSeasonControllingMatrix_GT."Price Group Filter");
                                ControllingMatrixMgt_LC.CallCreateReduction(TempControllingMatrix2_LTT, InSeasonControllingMatrix_GT."Compression Type", true);
                            end else
                                if UpdateReduction_L then begin
                                    ControllingMatrixMgt_LC.UpdateGrSalesPriceRedLine(TempControllingMatrix2_LTT, GrossSalesPriceRedLine_LT, true);
                                    TempControllingMatrix2_LTT."New Gr. Sales Price" := GrossSalesPriceRedLine_LT.Value;
                                    TempControllingMatrix2_LTT.Modify();
                                end;
                            DialogMgt_LC.UpdateDialog(0);
                        until TempControllingMatrix_LTT.Next() = 0;
                    DialogMgt_LC.CloseDialog();

                    EntriesModified_G := false;
                end;
            }

            // action("Create Restack")
            // {
            //    ApplicationArea = All;
            //     Caption = 'Propose Restacking';
            //     ToolTip = 'Propose Restacking';
            //     Image = NewWarehouseShipment;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     ShortCutKey = 'Ctrl+U';
            //     Visible = false;

            //     trigger OnAction()
            //     var
            //         // ControllingMatrix_LTT: Record "In-Season Controlling Matrix" temporary;
            //         // ControllingMatrixFilter_LTT: Record "In-Season Controlling Matrix" temporary;
            //         // Text001_L: Label 'There is unposted gross sales price reduction for item %1.';
            //         // Text002_L: Label 'Do you want to open the item restacking?';
            //         // ProposeGrossSalesPrice_L: Decimal;
            //     begin
            //         // beterna FD 04.09.18
            //         /*ToDo
            //         Clear(ControllingMatrixMgt_GC);
            //         if ControllingMatrixMgt_GC.CheckIfRedExist(Rec,
            //                            "Gr. Sales Price Red Doc. No.","Gr. Sales Price Red Line No.",ProposeGrossSalesPrice_L)
            //         then begin
            //           Message(Text001_L,"Item No.");
            //           exit;
            //         end;

            //         Clear(ControllingMatrixMgt_GC);
            //         ControllingMatrixFilter_LTT.Reset();
            //         ControllingMatrixFilter_LTT.CopyFilters(Rec);
            //         ControllingMatrix_LTT.Copy(Rec,true);
            //         ControllingMatrix_LTT.Get("Entry No.");
            //         ControllingMatrixMgt_GC.CallCreateRestacking(Rec,InSeasonControllingMatrix_GT."Compression Type");

            //         if Confirm(Text002_L,true) then begin
            //           ItemRestackSelLine_LT.Reset();
            //           ItemRestackSelLine_LT.SetRange("Item No.","Item No.");
            //           ItemRestackSelLine_LT.SetRange("Colour Code","Colour Code");
            //           if ItemRestackSelLine_LT.FindLast() then begin
            //             ItemRestackSelection_LT.Reset();
            //             ItemRestackSelection_LT.SetRange("No.",ItemRestackSelLine_LT."Item Transfer Sel. No.");
            //             if ItemRestackSelection_LT.FindLast() then
            //               Page.Run(Page::"Item Restack Selection",ItemRestackSelection_LT);
            //           end;
            //         end;

            //         Rec.Reset();
            //         Rec.COPYFILTERS(ControllingMatrixFilter_LTT);
            //         */

            //     end;
            // }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate_Promoted; Calculate)
                {
                }
                actionref("Propose Reduction_Promoted"; "Propose Reduction")
                {
                }
#pragma warning disable AL0432
                actionref("Create Reductions_Promoted"; "Create Reductions")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27681 - Pending removal - Action has been moved to the subpage.';
                    ObsoleteTag = '23.0';
                }
#pragma warning restore AL0432
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        InitPageParameters();
        CurrPage.Subpage.Page.SetCompressionType(InSeasonControllingMatrix_GT."Compression Type");

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        exit(SaveRecords());  // beterna FD 04.09.18
    end;

    protected var
        InSeasonControllingMatrix_GT: Record "BET FN In Season Ctrlg Mtx";

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Season_GT: Record "BET FN Season";
        Company_GT: Record Company;
        CustomerPriceGroup_GT: Record "Customer Price Group";
        Item_GT: Record Item;
        ControllingMatrixMgt_GC: Codeunit "BET FN In Season Ctrlg Mgt";
        CalcNoOfBranches_G: Boolean;
        CalcWithSwimmingLoc_G: Boolean;
        Created_G: Boolean;
        EntriesModified_G: Boolean;
        ExternalCall_G: Boolean;
        UseAssignedColours: Boolean;
        ReductionSum_G: Decimal;
        VarType_G: Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,,,,,Location,,Company,StartDate,PriceGroup;

    /// <summary>
    /// CallMatrixCreation.
    /// </summary>
    procedure CallMatrixCreation()
    begin
        // beterna FD 04.09.18...
        if Created_G then
            SaveRecords();
        // ...beterna FD 04.09.18

        CurrPage.Subpage.Page.DeleteAll();

        Clear(ControllingMatrixMgt_GC);
        CopyFiltersFromPage();
        CopyValuesToRec();
        ControllingMatrixMgt_GC.SetSwimmingLocation(CalcWithSwimmingLoc_G);  // beterna FD 04.09.18
        ControllingMatrixMgt_GC.SetCalcNoOfBranches(CalcNoOfBranches_G);  // beterna FD 04.09.18
        ControllingMatrixMgt_GC.SetCalcMode(0);  // beterna FD 04.09.18
        ControllingMatrixMgt_GC.SetSalesRateToFilter(InSeasonControllingMatrix_GT."Sales Rate To Filter");  // beterna FD 04.09.18
        Created_G := ControllingMatrixMgt_GC.CreateMatrix(Rec);

        if Rec.FindSet() then
            repeat
                CurrPage.Subpage.Page.SetTemporaryRecord(Rec);
                CurrPage.Subpage.Page.UpdateColumnsVisible();
                CurrPage.Subpage.Page.SetCalcNoOfBranches(CalcNoOfBranches_G);
                CurrPage.InSeasonSubpage.Page.SetTemporaryRecord(Rec);
            until Rec.Next() = 0;

        EntriesModified_G := false;
        Rec.Reset();
        if Rec.FindFirst() then;  // beterna FD 04.09.18
        UpdateReductionAmount();

        Rec.DeleteAll();

        CurrPage.Update(false);
    end;

    /// <summary>
    /// DrillDownMovement.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="FieldNo_P">Integer.</param>
    procedure DrillDownMovement(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx"; FieldNo_P: Integer)
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        if ControllingMatrix_PT."Line Type" in [ControllingMatrix_PT."Line Type"::Spaceline,
                                                ControllingMatrix_PT."Line Type"::Size]
        then
            exit;

        case InSeasonControllingMatrix_GT."Compression Type" of
            InSeasonControllingMatrix_GT."Compression Type"::"Item Category":
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Item Category Code", "Entry Type");
                    ItemLedgerEntry_LT.SetRange("Item Category Code", ControllingMatrix_PT."Item Category Code");
                    if FieldNo_P <> ControllingMatrix_PT.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry_LT.SetFilter("Posting Date", '..%1', ControllingMatrix_PT."To Date")
                    else
                        ItemLedgerEntry_LT.SetRange("Posting Date", ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
                    if (FieldNo_P = ControllingMatrix_PT.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo_P = ControllingMatrix_PT.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                end;
            InSeasonControllingMatrix_GT."Compression Type"::Item:
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Posting Date");
                    ItemLedgerEntry_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
                    if FieldNo_P <> ControllingMatrix_PT.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry_LT.SetFilter("Posting Date", '..%1', ControllingMatrix_PT."To Date")
                    else
                        ItemLedgerEntry_LT.SetRange("Posting Date", ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
                    if (FieldNo_P = ControllingMatrix_PT.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo_P = ControllingMatrix_PT.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                end;
            InSeasonControllingMatrix_GT."Compression Type"::"Item Colour":
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Posting Date");
                    ItemLedgerEntry_LT.SetRange("Item No.", ControllingMatrix_PT."Item No.");
                    ItemLedgerEntry_LT.SetRange("BET FN Colour", ControllingMatrix_PT."Colour Code");
                    if FieldNo_P <> ControllingMatrix_PT.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry_LT.SetFilter("Posting Date", '..%1', ControllingMatrix_PT."To Date")
                    else
                        ItemLedgerEntry_LT.SetRange("Posting Date", ControllingMatrix_PT."From Date", ControllingMatrix_PT."To Date");
                    if (FieldNo_P = ControllingMatrix_PT.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo_P = ControllingMatrix_PT.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                end;
        end;

        Page.RunModal(0, ItemLedgerEntry_LT);
    end;

    /// <summary>
    /// GOnAfterValidate.
    /// </summary>
    /// <param name="VarType_L">Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,,,,,Location,,Company,StartDate,PriceGroup.</param>
    procedure GOnAfterValidate(VarType_L: Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,,,,,Location,,Company,StartDate,PriceGroup)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmBoolean_L: Boolean;
        RecalculateDataQst: Label 'The filter criterias have changed. The data has to be recalculated.\\Continue and recalculate data?';
    begin

        Clear(ConfirmBoolean_L);
        case VarType_L of
            VarType_L::CompressionType:
                ConfirmBoolean_L := Created_G;
            else
                ConfirmBoolean_L := Created_G;
        end;

        if ConfirmBoolean_L then
            if ConfirmManagement.GetResponse(RecalculateDataQst, false) then
                CallMatrixCreation();
    end;

    /// <summary>
    /// UpdateReductionAmount.
    /// </summary>
    procedure UpdateReductionAmount()
    begin
        if not Rec.IsEmpty() then
            Rec.CalcSums("Total Reduction Amount");
        ReductionSum_G := Rec."Total Reduction Amount";
    end;

    /// <summary>
    /// SaveRecords.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure SaveRecords(): Boolean
    var
        InSeasonControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx";
        InSeasonControllingMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        OvertakeChangedValuesQst: Label 'There exist records with changed values for %1. Do you want to take over the changed values to price depreciations?', Comment = '%1';
    begin
        if EntriesModified_G then begin
            Rec.Reset();
            Rec.SetRange("Record Modified", true);
            Rec.SetFilter("New Gr. Sales Price", '>%1', 0);
            if Rec.Find('-') then begin
                if ConfirmManagement.GetResponse(StrSubstNo(OvertakeChangedValuesQst, Rec.FieldCaption("New Gr. Sales Price")), false) then
                    repeat
                        Clear(InSeasonControllingMgt_LC);
                        Clear(InSeasonControllingMatrix_LTT);
                        InSeasonControllingMatrix_LTT.Reset();
                        InSeasonControllingMatrix_LTT.DeleteAll();
                        InSeasonControllingMatrix_LTT.Init();
                        InSeasonControllingMatrix_LTT.TransferFields(Rec);
                        InSeasonControllingMatrix_LTT.Insert();
                        InSeasonControllingMatrix_LTT.SetFilter("Price Group Filter", InSeasonControllingMatrix_GT."Price Group Filter");  // beterna FD 04.09.18
                        InSeasonControllingMgt_LC.CallCreateReduction(InSeasonControllingMatrix_LTT, InSeasonControllingMatrix_GT."Compression Type", true);
                    until Rec.Next() = 0;
                EntriesModified_G := false;
            end;
            exit(true);
        end else
            exit(true);
    end;

    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(Rec.FieldNo("Item No. Filter"), InSeasonControllingMatrix_GT."Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Item Category Filter"), InSeasonControllingMatrix_GT."Item Category Filter");
        SetFlowFilters(Rec.FieldNo("Colour Filter"), InSeasonControllingMatrix_GT."Colour Filter");
        SetFlowFilters(Rec.FieldNo("Season Filter"), InSeasonControllingMatrix_GT."Season Filter");
        SetFlowFilters(Rec.FieldNo("Vendor Filter"), InSeasonControllingMatrix_GT."Vendor Filter");
        SetFlowFilters(Rec.FieldNo("Location Filter"), InSeasonControllingMatrix_GT."Location Filter");
        SetFlowFilters(Rec.FieldNo("Company Filter"), InSeasonControllingMatrix_GT."Company Filter");
        if InSeasonControllingMatrix_GT."Date Filter" <> 0D then  // beterna FD 04.09.18
            SetFlowFilters(Rec.FieldNo("Date Filter"), StrSubstNo('>=%1', Format(InSeasonControllingMatrix_GT."Date Filter")));  // beterna FD 04.09.18
        SetFlowFilters(Rec.FieldNo("Location Filter"), InSeasonControllingMatrix_GT."Location Filter");  // beterna FD 04.09.18
    end;

    local procedure CopyValuesToRec()
    begin
        Rec."Compression Type" := InSeasonControllingMatrix_GT."Compression Type";
        Rec."Show Ignored Items" := InSeasonControllingMatrix_GT."Show Ignored Items";
        Rec."Season Type Filter" := InSeasonControllingMatrix_GT."Season Type Filter";
        Rec."Reduced Filter" := InSeasonControllingMatrix_GT."Reduced Filter";
        Rec."Only With Inventory" := InSeasonControllingMatrix_GT."Only With Inventory";
        Rec."Reduction Sum" := InSeasonControllingMatrix_GT."Reduction Sum";
        Rec."Gross Sales Profit Cumulative" := InSeasonControllingMatrix_GT."Gross Sales Profit Cumulative";
        Rec.Summary := InSeasonControllingMatrix_GT.Summary;
        Rec."Company Filter" := InSeasonControllingMatrix_GT."Company Filter";  // beterna FD 04.09.18
        Rec."Date Filter" := InSeasonControllingMatrix_GT."Date Filter";  // beterna FD 04.09.18
        Rec."Location Filter" := InSeasonControllingMatrix_GT."Location Filter";  // beterna FD 04.09.18
        Rec."Price Group Filter" := InSeasonControllingMatrix_GT."Price Group Filter";  // beterna FD 04.09.18
        Rec."Sales Rate To Filter" := InSeasonControllingMatrix_GT."Sales Rate To Filter";  // beterna FD 04.09.18
    end;

    local procedure SetFlowFilters(FieldNo_P: Integer; FilterText_P: Text)
    var
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        RecRef_LRR.GetTable(Rec);
        FieldRef_LFR := RecRef_LRR.Field(FieldNo_P);
        FieldRef_LFR.SetFilter(FilterText_P);
        RecRef_LRR.SetTable(Rec);
    end;

    local procedure InitPageParameters()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // beterna FD 04.09.18
        FashionSetup_LT.Get();
        Clear(ControllingMatrixMgt_GC);
        if not ExternalCall_G then begin
            InSeasonControllingMatrix_GT."Compression Type" := InSeasonControllingMatrix_GT."Compression Type"::"Item Colour";
            InSeasonControllingMatrix_GT."Company Filter" := CopyStr(CompanyName(), 1, MaxStrLen(InSeasonControllingMatrix_GT."Company Filter"));
            InSeasonControllingMatrix_GT."Season Filter" := ControllingMatrixMgt_GC.GetCurrentSeason();
            InSeasonControllingMatrix_GT."Price Group Filter" := FashionSetup_LT."Retail Price Group";
        end;

        EntriesModified_G := false;
    end;

    /// <summary>
    /// SetFiltersFromExternal.
    /// </summary>
    /// <param name="InSeasonControllingMatrixFilter_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    procedure SetFiltersFromExternal(var InSeasonControllingMatrixFilter_PT: Record "BET FN In Season Ctrlg Mtx")
    begin
        // beterna FD 04.09.18
        ExternalCall_G := true;
        InSeasonControllingMatrix_GT := InSeasonControllingMatrixFilter_PT;
    end;

    /// <summary>
    /// OpenInSeasonContLocationMatrix.
    /// </summary>
    procedure OpenInSeasonContLocationMatrix()
    var
        InSeasonControllingMatrix_LT: Record "BET FN In Season Ctrlg Mtx";
        TempInSeasonLocContMatrix_LTT: Record "BET FN In Season Loc Cont Mtx" temporary;
        InSeasonControllingMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
    begin
        // beterna FD 04.09.18
        TempInSeasonLocContMatrix_LTT.Reset();
        InSeasonControllingMatrix_LT := Rec;
        InSeasonControllingMatrix_LT.SetFilter("Location Filter", InSeasonControllingMatrix_GT."Location Filter");
        InSeasonControllingMatrix_LT.SetFilter("Price Group Filter", InSeasonControllingMatrix_GT."Price Group Filter");
        InSeasonControllingMatrix_LT.SetFilter("Company Filter", InSeasonControllingMatrix_GT."Company Filter");

        InSeasonControllingMgt_LC.FillInSeasonLocationContMatrix(TempInSeasonLocContMatrix_LTT, InSeasonControllingMatrix_LT);
        Page.RunModal(Page::"BET FN In Season Loc Ctrlg Mtx", TempInSeasonLocContMatrix_LTT);
    end;
}

