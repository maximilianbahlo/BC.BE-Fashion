/// <summary>
/// 
/// 
/// Modules: [in-season-controlling]
/// </summary>
page 5232687 "BET FN Item View Matrix"
{
    ApplicationArea = All;
    Caption = 'Item View Matrix';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    ShowFilter = true;
    SourceTable = "BET FN In Season Ctrlg Mtx";
    SourceTableTemporary = true;
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(CompressionType; BETFNInSeasonCtrlgMtxGlobal."Compression Type")
                {
                    Caption = 'Compression Type';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::CompressionType);
                        UpdateColumnsVisible();
                    end;
                }
                field(CompanyFilter; BETFNInSeasonCtrlgMtxGlobal."Company Filter")
                {
                    Caption = 'Company Filter';
                    Enabled = false;
                    Importance = Additional;
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        if Page.RunModal(0, CompanyGlobal) = Action::LookupOK then begin
                            BETFNInSeasonCtrlgMtxGlobal.Setrange("Company Filter", CompanyGlobal.Name);
                            GOnAfterValidate(VarTypeGlobal::Company);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::Company);
                    end;
                }
                field(ItemCategoryFilter; BETFNInSeasonCtrlgMtxGlobal."Item Category Filter")
                {
                    Caption = 'Item Category Filter';
                    Importance = Additional;
                    Visible = ItemCategoryCodeVisible;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCategories: Page "Item Categories";
                    begin
                        ItemCategories.LookupMode(true);
                        if ItemCategories.RunModal() = Action::LookupOK then begin
                            BETFNInSeasonCtrlgMtxGlobal.SetFilter("Item Category Filter", CopyStr(ItemCategories.GetSelectionFilter(), 1, MaxStrLen(BETFNInSeasonCtrlgMtxGlobal."Item Category Filter")));
                            GOnAfterValidate(VarTypeGlobal::ItemCategory);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::ItemCategory);
                    end;
                }
                field(ItemFilter; BETFNInSeasonCtrlgMtxGlobal."Item No. Filter")
                {
                    Caption = 'Item Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList: Page "Item List";
                    begin
                        if BETFNInSeasonCtrlgMtxGlobal."Item Category Filter" <> '' then begin
                            ItemGlobal.Reset();
                            ItemGlobal.SetFilter("Item Category Code", BETFNInSeasonCtrlgMtxGlobal."Item Category Filter");
                        end else
                            ItemGlobal.Reset();

                        ItemList.LookupMode(true);
                        ItemList.SetTableView(ItemGlobal);
                        if ItemList.RunModal() = Action::LookupOK then begin
                            BETFNInSeasonCtrlgMtxGlobal.SetFilter("Item No. Filter", CopyStr(ItemList.GetSelectionFilter(), 1, MaxStrLen(BETFNInSeasonCtrlgMtxGlobal."Item No. Filter")));
                            GOnAfterValidate(VarTypeGlobal::ItemNo);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::ItemNo);
                    end;
                }
                field(ColourFilter; BETFNInSeasonCtrlgMtxGlobal."Colour Filter")
                {
                    ToolTip = 'Specifies the Colour Filter.';
                    Caption = 'Colour Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNColours: Page "BET FN Colours";
                    begin
                        BETFNColours.LookupMode(true);
                        if BETFNColours.RunModal() = Action::LookupOK then begin
                            BETFNInSeasonCtrlgMtxGlobal.SetFilter("Colour Filter", CopyStr(BETFNColours.GetSelectionFilter(), 1, MaxStrLen(BETFNInSeasonCtrlgMtxGlobal."Colour Filter")));
                            GOnAfterValidate(VarTypeGlobal::Colour);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::Colour);
                    end;
                }
                field(SeasonFilter; BETFNInSeasonCtrlgMtxGlobal."Season Filter")
                {
                    Caption = 'Season Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNSeason: Page "BET FN Season";
                    begin
                        BETFNSeason.LookupMode(true);
                        if BETFNSeason.RunModal() = Action::LookupOK then begin
                            BETFNInSeasonCtrlgMtxGlobal.SetFilter("Season Filter", CopyStr(BETFNSeason.GetSelectionFilter_FN(), 1, MaxStrLen(BETFNInSeasonCtrlgMtxGlobal."Season Filter")));
                            GOnAfterValidate(VarTypeGlobal::Season);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::Season);
                    end;
                }
                field(VendorFilter; BETFNInSeasonCtrlgMtxGlobal."Vendor Filter")
                {
                    Caption = 'Vendor Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VendorList: Page "Vendor List";
                    begin
                        VendorList.LookupMode(true);
                        if VendorList.RunModal() = Action::LookupOK then begin
                            BETFNInSeasonCtrlgMtxGlobal.SetFilter("Vendor Filter", CopyStr(VendorList.GetSelectionFilter(), 1, MaxStrLen(BETFNInSeasonCtrlgMtxGlobal."Vendor Filter")));
                            GOnAfterValidate(VarTypeGlobal::Vendor);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::Vendor);
                    end;
                }
                field(LocationFilter; BETFNInSeasonCtrlgMtxGlobal."Location Filter")
                {
                    Caption = 'Location Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList: Page "Location List";
                    begin
                        LocationList.LookupMode(true);
                        if LocationList.RunModal() = Action::LookupOK then begin
                            BETFNInSeasonCtrlgMtxGlobal.SetFilter("Location Filter", CopyStr(LocationList.GetSelectionFilter(), 1, MaxStrLen(BETFNInSeasonCtrlgMtxGlobal."Location Filter")));
                            GOnAfterValidate(VarTypeGlobal::Location);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::Location);
                    end;
                }
                field(PriceGroupFilter; BETFNInSeasonCtrlgMtxGlobal."Price Group Filter")
                {
                    ToolTip = 'Specifies the Price Group Filter.';
                    Caption = 'Price Group Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        if Page.RunModal(0, CustomerPriceGroupGlobal) = Action::LookupOK then begin
                            BETFNInSeasonCtrlgMtxGlobal."Price Group Filter" := CustomerPriceGroupGlobal.Code;
                            GOnAfterValidate(VarTypeGlobal::PriceGroup);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::PriceGroup);
                    end;
                }
                field(DateFilter; BETFNInSeasonCtrlgMtxGlobal."Date Filter")
                {
                    Caption = 'Start Date Filter';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::StartDate);
                    end;
                }
                field(SeasonTypeFilter; BETFNInSeasonCtrlgMtxGlobal."Season Type Filter")
                {
                    Caption = 'Saison Type';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::SeasonType);
                    end;
                }
                field(ReducedFilter; BETFNInSeasonCtrlgMtxGlobal."Reduced Filter")
                {
                    Caption = 'Reduced Filter';
                    OptionCaption = 'All Items,Reduced,Not Reduced';

                    trigger OnValidate()
                    begin
                        Rec.SetRange(Reduced);
                        case BETFNInSeasonCtrlgMtxGlobal."Reduced Filter" of
                            BETFNInSeasonCtrlgMtxGlobal."Reduced Filter"::Reduced:
                                Rec.SetRange(Reduced, true);
                            BETFNInSeasonCtrlgMtxGlobal."Reduced Filter"::"Not Reduced":
                                Rec.SetRange(Reduced, false);
                        end;

                        UpdateReductionAmount();

                        CurrPage.Update(false);
                    end;
                }
                field(SalesRateTo; BETFNInSeasonCtrlgMtxGlobal."Sales Rate To Filter")
                {
                    ToolTip = 'Specifies the Sales Rate To.';
                    BlankZero = true;
                    Caption = 'Sales Rate to';

                    trigger OnValidate()
                    begin
                        GOnAfterValidate(VarTypeGlobal::ItemNo);
                    end;
                }
                field("Reduction Sum"; ReductionSum)
                {
                    ToolTip = 'Specifies the Open Reduction Amount.';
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
                field("Show Ignored Items"; BETFNInSeasonCtrlgMtxGlobal."Show Ignored Items")
                {
                    ToolTip = 'Specifies if Ignored Items are used.';
                    Caption = 'Ignored Items (Yes/No)';
                }
                field(OnlyWithInventory; BETFNInSeasonCtrlgMtxGlobal."Only With Inventory")
                {
                    ToolTip = 'Specifies if only Items with Inventory are used.';
                    Caption = 'Only Items with Inventory';
                }
                field("Gross Sales Profit Cumulative"; BETFNInSeasonCtrlgMtxGlobal."Gross Sales Profit Cumulative")
                {
                    Caption = 'Gross Margin Cumulated';
                    Visible = false;
                }
                field("Calc. No. Of Branches"; CalcNoOfBranches)
                {
                    ToolTip = 'Specifies the number of branches with inventory.';
                    Caption = 'Calc. No. of Branches with Inventory';
                }
                field("Calc. With Swimming Loc."; CalcWithAdviceLocation)
                {
                    ToolTip = 'Specifies if the advice location will be included in the calculation.';
                    Caption = 'Calc. with Advice Location';
                }
            }
            repeater(Zeilen)
            {
                Caption = 'Zeilen';
                FreezeColumn = Description;
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Editable = false;
                    Visible = ItemCategoryCodeVisible;
                }
                field("Last Order No."; Rec."Last Order No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                    Visible = ItemNoVisible;
                }
                field("No. 2"; Rec."No. 2")
                {
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    Visible = false;
                }
                field("Vendor Country/Region Code"; Rec."Vendor Country/Region Code")
                {
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#31313 Pending removal - field will be replaced with field Vendor Item No. 50';
                    ObsoleteTag = '23.5';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Item Description"; Rec."Vendor Item Description")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Visible = ColourCodeVisible;
                }
                field("Colour Text"; Rec."Colour Text")
                {
                    Visible = ColourTextVisible;
                }
                field(Brand; Rec.Brand)
                {
                    Visible = false;
                }
                field("Season Code"; Rec."Season Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Season Type"; Rec."Season Type")
                {
                    Visible = false;
                }
                field("From Date"; Rec."From Date")
                {
                }
                field("To Date"; Rec."To Date")
                {
                }
                field("Total Stock Turnover"; Rec."Total Stock Turnover")
                {
                }
                field("Total Sales Rate"; Rec."Total Sales Rate")
                {
                    BlankZero = true;
                    DrillDown = true;
                    DrillDownPageId = "BET FN In Season Loc Ctrlg Mtx";
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        OpenInSeasonContLocationMatrix();
                    end;
                }
                field("Total Sales Quantity"; Rec."Total Sales Quantity")
                {
                    trigger OnDrillDown()
                    begin
                        DrillDownMovement(Rec, Rec.FieldNo("Total Sales Quantity"));
                    end;
                }
                field("Purchase Amount Sales (LCY)"; Rec."Purchase Amount Sales (LCY)")
                {
                    Visible = false;
                }
                field("Sales Amount (LCY)"; Rec."Sales Amount (LCY)")
                {
                    Visible = false;
                }
                field("Sales Qty. Curr. Calendar Week"; Rec."Sales Qty. Curr. Calendar Week")
                {
                    CaptionClass = WeekCaption[100];
                }
                field("Sales Qty. Last Calendar Week"; Rec."Sales Qty. Last Calendar Week")
                {
                    CaptionClass = WeekCaption[1];
                }
                field("2Sales Qty. Last Calendar Week"; Rec."2Sales Qty. Last Calendar Week")
                {
                    CaptionClass = WeekCaption[2];
                }
                field("3Sales Qty. Last Calendar Week"; Rec."3Sales Qty. Last Calendar Week")
                {
                    CaptionClass = WeekCaption[3];
                }
                field("4Sales Qty. Last Calendar Week"; Rec."4Sales Qty. Last Calendar Week")
                {
                    CaptionClass = WeekCaption[4];
                }
                field("Warehouse Ending Iventory"; Rec."Warehouse Ending Iventory")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Total Ending Inventory"; Rec."Total Ending Inventory")
                {
                    ToolTip = 'Specifies the total closing inventory.';
                }
                field("Transfer Receipt Qty. Branch"; Rec."Transfer Receipt Qty. Branch")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Branch Ending Inventory"; Rec."Branch Ending Inventory")
                {
                }
                field("Item Runtime Since"; Rec."Item Runtime Since")
                {
                    ToolTip = 'Specifies the runtime of the item in weeks".';
                }
                field("First Gross Sales Price"; Rec."First Gross Sales Price")
                {
                    Editable = false;
                }
                field("Current Gr. Sales Price"; Rec."Current Gr. Sales Price")
                {
                    ToolTip = 'Specifies the current Gross Sales Price.';
                }
                field("Av. Gr. SalesPr. (all colours)"; Rec."Av. Gr. SalesPr. (all colours)")
                {
                }
                field("New Gr. Sales Price"; Rec."New Gr. Sales Price")
                {
                    BlankZero = true;
                    Editable = not NewGrSalesPriceEdit;
                    Style = Attention;
                    StyleExpr = true;

                    trigger OnValidate()
                    var
                        TempBETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx" temporary;
                        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
                        SetRecModified: Boolean;
                    begin
                        if (not CollectGrossSalesPrices) and (Rec."New Gr. Sales Price" <> xRec."New Gr. Sales Price") then begin
                            if (Rec."Gr. Sales Price Red Doc. No." <> '') and (Rec."Gr. Sales Price Red Line No." <> 0) then begin
                                Clear(TempBETFNInSeasonCtrlgMtx);
                                TempBETFNInSeasonCtrlgMtx.Init();
                                TempBETFNInSeasonCtrlgMtx.TransferFields(Rec);
                                Clear(BETFNInSeasonCtrlgMgtGlobal);
                                BETFNInSeasonCtrlgMgtGlobal.UpdateGrSalesPriceRedLine(TempBETFNInSeasonCtrlgMtx, BETFNPriceMgtLine, false);
                                Rec."New Gr. Sales Price" := TempBETFNInSeasonCtrlgMtx."New Gr. Sales Price";
                                SetRecModified := false;
                            end else
                                SetRecModified := true;

                            Rec."Record Modified" := SetRecModified;
                            if not EntriesModified then
                                EntriesModified := true;

                            ReductionSum := ReductionSum - Rec."Total Reduction Amount";
                            if Rec."New Gr. Sales Price" <> 0 then
                                Rec."Total Reduction Amount" := Rec."Total Ending Inventory" * (Rec."Current Gr. Sales Price" - Rec."New Gr. Sales Price")
                            else
                                if Rec."New Gr. Sales Price" = 0 then
                                    Rec."Total Reduction Amount" := 0;
                            ReductionSum := ReductionSum + Rec."Total Reduction Amount";
                        end;
                    end;
                }
                field("Total Reduction Amount"; Rec."Total Reduction Amount")
                {
                    BlankZero = true;
                    Editable = false;
                    Style = AttentionAccent;
                    StyleExpr = true;

                    trigger OnValidate()
                    begin
                        if xRec."Total Reduction Amount" <> Rec."Total Reduction Amount" then
                            ReductionSum := ReductionSum - xRec."Total Reduction Amount" + Rec."Total Reduction Amount";
                    end;
                }
                field("Current Rest Range in Weeks"; Rec."Current Rest Range in Weeks")
                {
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                }
                field("Last Receipt Date"; Rec."Last Receipt Date")
                {
                }
                field("Last Receipt Quantity"; Rec."Last Receipt Quantity")
                {
                    DecimalPlaces = 0 : 5;
                }
                field("Exp. Shipment Cur. Month"; Rec."Exp. Shipment Cur. Month")
                {
                    CaptionClass = MonthCaption[1];
                    DecimalPlaces = 0 : 5;
                }
                field("Exp. Shipment Next Month"; Rec."Exp. Shipment Next Month")
                {
                    CaptionClass = MonthCaption[2];
                    DecimalPlaces = 0 : 5;
                }
                field("Exp. Shipment o.t.n. Month"; Rec."Exp. Shipment o.t.n. Month")
                {
                    CaptionClass = MonthCaption[3];
                    DecimalPlaces = 0 : 5;
                }
                field("Exp. Shipment Foll. Month"; Rec."Exp. Shipment Foll. Month")
                {
                    CaptionClass = MonthCaption[4];
                    DecimalPlaces = 0 : 5;
                }
                field("Reference Price"; Rec."Reference Price")
                {
                    Visible = false;
                }
                field("Last Reduction Date"; Rec."Last Reduction Date")
                {
                }
                field("Gross Sales Profit %"; Rec."Gross Sales Profit %")
                {
                }
                field("Average Inventory"; AverageInventory)
                {
                    ToolTip = 'Specifies the Average Inventory.';
                    BlankZero = true;
                    Caption = 'Ø-Inventory per Location';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1117300004; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
            }
            part(InSeasonSubpage; "BET FN In Season Subpage")
            {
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
                action(Calculate)
                {
                    Caption = 'Calculate';
                    ToolTip = 'Calculate';
                    Image = CalculateLines;
                    ShortcutKey = 'F7';

                    trigger OnAction()
                    begin
                        CallMatrixCreation();
                    end;
                }
                action("Create Reductions")
                {
                    Caption = 'Create New Reductions';
                    ToolTip = 'Create New Reductions';
                    Image = Discount;

                    trigger OnAction()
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
                        Clear(BETFNDialogMgt);
                        Clear(BETFNInSeasonCtrlgMgt);
                        TempBETFNInSeasonCtrlgMtx.Copy(Rec, true);
                        TempBETFNInSeasonCtrlgMtx2.Copy(Rec, true);

                        if BETFNInSeasonCtrlgMgt.CheckIfNewPriceIsZero(TempBETFNInSeasonCtrlgMtx2) then
                            Error(ContinueQst, TempBETFNInSeasonCtrlgMtx.FieldCaption("New Gr. Sales Price"));

                        TempBETFNInSeasonCtrlgMtx.SetFilter("New Gr. Sales Price", '>%1', 0);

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
                                    TempBETFNInSeasonCtrlgMtx2.SetFilter("Price Group Filter", BETFNInSeasonCtrlgMtxGlobal."Price Group Filter");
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
                }
            }
        }
        area(Navigation)
        {
            action("Gr. Sales Price Reduction List")
            {
                Caption = 'Price Managements';
                ToolTip = 'Price Managements';
                Image = SalesPrices;
                RunObject = page "BET FN Price Mgt List";
                RunPageLink = "From In-Season Controlling" = const(true);
            }

        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate_Promoted; Calculate)
                {
                }
                actionref("Create Reductions_Promoted"; "Create Reductions")
                {
                }
                actionref("Sales Price Reduction List"; "Gr. Sales Price Reduction List")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        EntryNo := Rec."Entry No.";
        CurrPage.InSeasonSubpage.Page.GetCurrRec(Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec."No. of Branches with Inventory" <> 0 then
            AverageInventory := Rec."Total Ending Inventory" / Rec."No. of Branches with Inventory"
        else
            Clear(AverageInventory);

        ShowWeekNosAndMonthCaption();
        Clear(TotalReduction);
        if Rec."New Gr. Sales Price" <> 0 then
            Rec."Total Reduction Amount" := Rec."Total Ending Inventory" * (Rec."Current Gr. Sales Price" - Rec."New Gr. Sales Price")
        else
            Rec."Total Reduction Amount" := 0;
    end;

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        InitPageParameters();
        UpdateColumnsVisible();
        ShowWeekNosAndMonthCaption();
        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN Item View Matrix");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Item View Matrix");

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetupGlobal);
        if BETFNFashionSetupGlobal."Item Picture Level" = BETFNFashionSetupGlobal."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        exit(SaveRecords());
    end;

    var
        BETFNFashionSetupGlobal: Record "BET FN Fashion Setup";
        BETFNInSeasonCtrlgMtxGlobal: Record "BET FN In Season Ctrlg Mtx";
        CompanyGlobal: Record Company;
        CustomerPriceGroupGlobal: Record "Customer Price Group";
        ItemGlobal: Record Item;
        BETFNInSeasonCtrlgMgtGlobal: Codeunit "BET FN In Season Ctrlg Mgt";
        CalcNoOfBranches: Boolean;
        CalcWithAdviceLocation: Boolean;
        CollectGrossSalesPrices: Boolean;
        ColourCodeVisible: Boolean;
        ColourTextVisible: Boolean;
        Created: Boolean;
        EntriesModified: Boolean;
        ItemNoVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;
        NewGrSalesPriceEdit: Boolean;
        UseAssignedColours: Boolean;
        AverageInventory: Decimal;
        ReductionSum: Decimal;
        TotalReduction: Decimal;
        EntryNo: Integer;
        RecalculateDataQst: Label 'The filter criteria have changed. The data must be recalculated.\\Continue and recalculate data?';
        VarTypeGlobal: Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,Location,,,,,,Company,StartDate,PriceGroup;
        MonthCaption: array[4] of Text;
        WeekCaption: array[100] of Text;

    local procedure CallMatrixCreation()
    begin
        Clear(BETFNInSeasonCtrlgMgtGlobal);
        CopyFiltersFromPage();
        CopyValuesToRec();
        Rec.Summary := true;
        BETFNInSeasonCtrlgMgtGlobal.SetSwimmingLocation(CalcWithAdviceLocation);
        BETFNInSeasonCtrlgMgtGlobal.SetCalcNoOfBranches(CalcNoOfBranches);
        BETFNInSeasonCtrlgMgtGlobal.SetCalcMode(1);
        BETFNInSeasonCtrlgMgtGlobal.SetSalesRateToFilter(Rec."Sales Rate To Filter");
        Created := BETFNInSeasonCtrlgMgtGlobal.CreateMatrix(Rec);

        EntriesModified := false;
        Rec.Reset();
        UpdateReductionAmount();


        CurrPage.Update(false);
    end;

    local procedure UpdateColumnsVisible()
    begin
        case BETFNInSeasonCtrlgMtxGlobal."Compression Type" of
            BETFNInSeasonCtrlgMtxGlobal."Compression Type"::"Item Category":
                begin
                    ItemNoVisible := false;
                    ColourCodeVisible := false;
                    ColourTextVisible := false;
                end;
            BETFNInSeasonCtrlgMtxGlobal."Compression Type"::Item:
                begin
                    ItemNoVisible := true;
                    ColourCodeVisible := false;
                    ColourTextVisible := false;
                end;
            BETFNInSeasonCtrlgMtxGlobal."Compression Type"::"Item Colour":
                begin
                    ItemNoVisible := true;
                    ColourCodeVisible := true;
                    ColourTextVisible := true;
                end;
        end;
    end;

    /// <summary>
    /// DrillDownMovement.
    /// </summary>
    /// <param name="BETFNInSeasonCtrlgMtx">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    /// <param name="FieldNo">Integer.</param>
    procedure DrillDownMovement(var BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx"; FieldNo: Integer)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        if BETFNInSeasonCtrlgMtx."Line Type" in [BETFNInSeasonCtrlgMtx."Line Type"::Spaceline,
                                                BETFNInSeasonCtrlgMtx."Line Type"::Size]
        then
            exit;

        case BETFNInSeasonCtrlgMtx."Compression Type" of
            BETFNInSeasonCtrlgMtx."Compression Type"::"Item Category":
                begin
                    ItemLedgerEntry.SetCurrentKey("Item Category Code", "Entry Type");
                    ItemLedgerEntry.SetRange("Item Category Code", BETFNInSeasonCtrlgMtx."Item Category Code");
                    if FieldNo <> BETFNInSeasonCtrlgMtx.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry.SetFilter("Posting Date", '..%1', BETFNInSeasonCtrlgMtx."To Date")
                    else
                        ItemLedgerEntry.SetRange("Posting Date", BETFNInSeasonCtrlgMtx."From Date", BETFNInSeasonCtrlgMtx."To Date");
                    if (FieldNo = BETFNInSeasonCtrlgMtx.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo = BETFNInSeasonCtrlgMtx.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
                end;
            BETFNInSeasonCtrlgMtx."Compression Type"::Item:
                begin
                    ItemLedgerEntry.SetCurrentKey("Item No.", "Posting Date");
                    ItemLedgerEntry.SetRange("Item No.", BETFNInSeasonCtrlgMtx."Item No.");
                    if FieldNo <> BETFNInSeasonCtrlgMtx.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry.SetFilter("Posting Date", '..%1', BETFNInSeasonCtrlgMtx."To Date")
                    else
                        ItemLedgerEntry.SetRange("Posting Date", BETFNInSeasonCtrlgMtx."From Date", BETFNInSeasonCtrlgMtx."To Date");
                    if (FieldNo = BETFNInSeasonCtrlgMtx.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo = BETFNInSeasonCtrlgMtx.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
                end;
            BETFNInSeasonCtrlgMtx."Compression Type"::"Item Colour":
                begin
                    ItemLedgerEntry.SetCurrentKey("Item No.", "Posting Date");
                    ItemLedgerEntry.SetRange("Item No.", BETFNInSeasonCtrlgMtx."Item No.");
                    ItemLedgerEntry.SetRange("BET FN Colour", BETFNInSeasonCtrlgMtx."Colour Code");
                    if FieldNo <> BETFNInSeasonCtrlgMtx.FieldNo("Total Sales Quantity") then
                        ItemLedgerEntry.SetFilter("Posting Date", '..%1', BETFNInSeasonCtrlgMtx."To Date")
                    else
                        ItemLedgerEntry.SetRange("Posting Date", BETFNInSeasonCtrlgMtx."From Date", BETFNInSeasonCtrlgMtx."To Date");
                    if (FieldNo = BETFNInSeasonCtrlgMtx.FieldNo("Cumulated Sales Qty.")) or
                       (FieldNo = BETFNInSeasonCtrlgMtx.FieldNo("Total Sales Quantity"))
                    then
                        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
                end;
        end;

        Page.RunModal(0, ItemLedgerEntry);
    end;

    /// <summary>
    /// ShowWeekNosAndMonthCaption.
    /// </summary>
    procedure ShowWeekNosAndMonthCaption()
    var
        CurrentWeekLbl: Label 'CW';
        FollowingMonthsLbl: Label 'Following Months';
    begin
        Clear(WeekCaption);
        WeekCaption[100] := '11,' + '' + ',' + '0' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<0W>', WorkDate()), 2));
        WeekCaption[1] := '11,' + '' + ',' + '1' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<-1W>', WorkDate()), 2));
        WeekCaption[2] := '11,' + '' + ',' + '2' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<-2W>', WorkDate()), 2));
        WeekCaption[3] := '11,' + '' + ',' + '3' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<-3W>', WorkDate()), 2));
        WeekCaption[4] := '11,' + '' + ',' + '4' + ',' + CurrentWeekLbl + Format(Date2DWY(CalcDate('<-4W>', WorkDate()), 2));

        MonthCaption[1] := '11,' + '' + ',' + '1' + ',' + GetCurrMonthCaption(CalcDate('<CM>', WorkDate()));
        MonthCaption[2] := '11,' + '' + ',' + '2' + ',' + GetCurrMonthCaption(CalcDate('<+1M>', WorkDate()));
        MonthCaption[3] := '11,' + '' + ',' + '3' + ',' + GetCurrMonthCaption(CalcDate('<+2M>', WorkDate()));
        MonthCaption[4] := '11,' + '' + ',' + '3' + ',' + FollowingMonthsLbl;
    end;

    /// <summary>
    /// GetCurrMonthCaption.
    /// </summary>
    /// <param name="Date">Date.</param>
    /// <returns>Return value of type Text.</returns>
    procedure GetCurrMonthCaption(Date: Date): Text
    var
        AprilLbl: Label 'April';
        AugustLbl: Label 'August';
        DecemberLbl: Label 'December';
        FebruaryLbl: Label 'February';
        JanuaryLbl: Label 'January';
        JulyLbl: Label 'July';
        JuneLbl: Label 'June';
        MarchLbl: Label 'March';
        MayLbl: Label 'May';
        NovemberLbl: Label 'November';
        OctoberLbl: Label 'October';
        SeptemberLbl: Label 'September';
    begin
        case Date2DMY(Date, 2) of
            1:
                exit(JanuaryLbl);
            2:
                exit(FebruaryLbl);
            3:
                exit(MarchLbl);
            4:
                exit(AprilLbl);
            5:
                exit(MayLbl);
            6:
                exit(JuneLbl);
            7:
                exit(JulyLbl);
            8:
                exit(AugustLbl);
            9:
                exit(SeptemberLbl);
            10:
                exit(OctoberLbl);
            11:
                exit(NovemberLbl);
            12:
                exit(DecemberLbl);
        end;
    end;

    /// <summary>
    /// SetCurrRec.
    /// </summary>
    procedure SetCurrRec()
    begin
        Rec.Reset();
        Rec.SetFilter("Entry No.", '%1', EntryNo);
        if Rec.Find() then;
    end;

    /// <summary>
    /// GOnAfterValidate.
    /// </summary>
    /// <param name="VarType">Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,Location,,,,,,Company,StartDate,PriceGroup.</param>
    procedure GOnAfterValidate(VarType: Option ItemNo,Colour,CompressionType,Summary,Season,Vendor,ItemCategory,PurchaseArea,SeasonType,Location,,,,,,Company,StartDate,PriceGroup)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmBoolean: Boolean;
    begin
        Clear(ConfirmBoolean);
        case VarType of
            VarType::CompressionType:
                ConfirmBoolean := Created;
            else
                ConfirmBoolean := Created;
        end;

        if ConfirmBoolean then
            if ConfirmManagement.GetResponse(RecalculateDataQst, false) then begin
                Clear(BETFNInSeasonCtrlgMgtGlobal);

                CallMatrixCreation();
            end;

    end;

    /// <summary>
    /// UpdateReductionAmount.
    /// </summary>
    procedure UpdateReductionAmount()
    begin
        Clear(ReductionSum);
        if not Rec.IsEmpty() then
            Rec.CalcSums("Total Reduction Amount");
        ReductionSum := Rec."Total Reduction Amount";
    end;

    /// <summary>
    /// SaveRecords.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure SaveRecords(): Boolean
    var
        BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx";
        BETFNInSeasonCtrlgMgt: Codeunit "BET FN In Season Ctrlg Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        OvertakeChangedValuesQst: Label 'There exist records with changed values for %1. Do you want to take over the changed values to price depreciations?', Comment = '%1';
    begin
        if EntriesModified then begin
            Rec.Reset();
            Rec.SetRange("Record Modified", true);
            Rec.SetFilter("New Gr. Sales Price", '>%1', 0);
            if Rec.Find('-') then begin
                if ConfirmManagement.GetResponse(StrSubstNo(OvertakeChangedValuesQst, Rec.FieldCaption("New Gr. Sales Price")), false) then
                    repeat
                        Clear(BETFNInSeasonCtrlgMgt);
                        Clear(BETFNInSeasonCtrlgMtx);
                        BETFNInSeasonCtrlgMtx.Reset();
                        BETFNInSeasonCtrlgMtx.DeleteAll();
                        BETFNInSeasonCtrlgMtx.Init();
                        BETFNInSeasonCtrlgMtx.TransferFields(Rec);
                        BETFNInSeasonCtrlgMtx.Insert();
                        BETFNInSeasonCtrlgMtx.SetFilter("Price Group Filter", BETFNInSeasonCtrlgMtxGlobal."Price Group Filter");
                        BETFNInSeasonCtrlgMgt.CallCreateReduction(BETFNInSeasonCtrlgMtx, BETFNInSeasonCtrlgMtxGlobal."Compression Type", true);
                    until Rec.Next() = 0;

                EntriesModified := false;
            end;
            exit(true);
        end else
            exit(true);
    end;

    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(Rec.FieldNo("Item No. Filter"), BETFNInSeasonCtrlgMtxGlobal."Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Item Category Filter"), BETFNInSeasonCtrlgMtxGlobal."Item Category Filter");
        SetFlowFilters(Rec.FieldNo("Colour Filter"), BETFNInSeasonCtrlgMtxGlobal."Colour Filter");
        SetFlowFilters(Rec.FieldNo("Season Filter"), BETFNInSeasonCtrlgMtxGlobal."Season Filter");
        SetFlowFilters(Rec.FieldNo("Vendor Filter"), BETFNInSeasonCtrlgMtxGlobal."Vendor Filter");
        SetFlowFilters(Rec.FieldNo("Location Filter"), BETFNInSeasonCtrlgMtxGlobal."Location Filter");
        SetFlowFilters(Rec.FieldNo("Company Filter"), BETFNInSeasonCtrlgMtxGlobal."Company Filter");
        SetFlowFilters(Rec.FieldNo("Date Filter"), Format(BETFNInSeasonCtrlgMtxGlobal."Date Filter"));
        SetFlowFilters(Rec.FieldNo("Location Filter"), BETFNInSeasonCtrlgMtxGlobal."Location Filter");
    end;

    local procedure CopyValuesToRec()
    begin
        Rec."Compression Type" := BETFNInSeasonCtrlgMtxGlobal."Compression Type";
        Rec."Show Ignored Items" := BETFNInSeasonCtrlgMtxGlobal."Show Ignored Items";
        Rec."Season Type Filter" := BETFNInSeasonCtrlgMtxGlobal."Season Type Filter";
        Rec."Reduced Filter" := BETFNInSeasonCtrlgMtxGlobal."Reduced Filter";
        Rec."Only With Inventory" := BETFNInSeasonCtrlgMtxGlobal."Only With Inventory";
        Rec."Reduction Sum" := BETFNInSeasonCtrlgMtxGlobal."Reduction Sum";
        Rec."Gross Sales Profit Cumulative" := BETFNInSeasonCtrlgMtxGlobal."Gross Sales Profit Cumulative";
        Rec.Summary := BETFNInSeasonCtrlgMtxGlobal.Summary;
        Rec.SetFilter("Company Filter", BETFNInSeasonCtrlgMtxGlobal."Company Filter");
        Rec.SetFilter("Date Filter", Format(BETFNInSeasonCtrlgMtxGlobal."Date Filter"));
        Rec.SetFilter("Location Filter", BETFNInSeasonCtrlgMtxGlobal."Location Filter");
        Rec.SetFilter("Price Group Filter", BETFNInSeasonCtrlgMtxGlobal."Price Group Filter");
        Rec."Sales Rate To Filter" := BETFNInSeasonCtrlgMtxGlobal."Sales Rate To Filter";
    end;

    local procedure SetFlowFilters(FieldNo: Integer; FilterText: Text)
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
    begin
        RecordRef.GetTable(Rec);
        FieldRef := RecordRef.Field(FieldNo);
        FieldRef.SetFilter(FilterText);
        RecordRef.SetTable(Rec);
    end;

    local procedure InitPageParameters()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        Clear(BETFNInSeasonCtrlgMgtGlobal);
        BETFNInSeasonCtrlgMtxGlobal."Compression Type" := BETFNInSeasonCtrlgMtxGlobal."Compression Type"::"Item Colour";
        BETFNInSeasonCtrlgMtxGlobal.SetFilter("Company Filter", CopyStr(CompanyName(), 1, MaxStrLen(BETFNInSeasonCtrlgMtxGlobal."Company Filter")));
        BETFNInSeasonCtrlgMtxGlobal.SetRange("Season Filter", BETFNInSeasonCtrlgMgtGlobal.GetCurrentSeason());
        BETFNInSeasonCtrlgMtxGlobal.SetRange("Price Group Filter", BETFNFashionSetup."Retail Price Group");

        EntriesModified := false;
    end;

    /// <summary>
    /// OpenInSeasonContLocationMatrix.
    /// </summary>
    procedure OpenInSeasonContLocationMatrix()
    var
        BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx";
        TempBETFNInSeasonLocContMtx: Record "BET FN In Season Loc Cont Mtx" temporary;
        BETFNInSeasonCtrlgMgt: Codeunit "BET FN In Season Ctrlg Mgt";
    begin
        TempBETFNInSeasonLocContMtx.Reset();
        BETFNInSeasonCtrlgMtx := Rec;
        BETFNInSeasonCtrlgMtx.SetFilter("Location Filter", BETFNInSeasonCtrlgMtxGlobal."Location Filter");
        BETFNInSeasonCtrlgMtx."Price Group Filter" := BETFNInSeasonCtrlgMtxGlobal."Price Group Filter";
        BETFNInSeasonCtrlgMtx.SetRange("Company Filter", BETFNInSeasonCtrlgMtxGlobal."Company Filter");

        BETFNInSeasonCtrlgMgt.FillInSeasonLocationContMatrix(TempBETFNInSeasonLocContMtx, BETFNInSeasonCtrlgMtx);
        Page.RunModal(Page::"BET FN In Season Loc Ctrlg Mtx", TempBETFNInSeasonLocContMtx);
    end;
}

