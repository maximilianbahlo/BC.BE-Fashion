/// <summary>
/// 
/// 
/// Modules: [in-season-controlling]
/// </summary>
page 5407583 "BET FN In Seas Ctrlg Mtx Sub"
{
    Caption = 'Matrix';
    PageType = ListPart;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    SourceTable = "BET FN In Season Ctrlg Mtx";
    SourceTableTemporary = true;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                ShowCaption = false;
                repeater(Control1117300000)
                {
                    FreezeColumn = "Calendar Week";
                    ShowCaption = false;
                    field("Ignore Item"; Rec."Ignore Item")
                    {
                        ToolTip = 'Specifies if the item will be ignored.';
                        Editable = false;
                        Visible = false;

                        trigger OnValidate()
                        begin
                            IgnoreItemOnPush();
                            IgnoreItemOnAfterValidate();
                        end;
                    }
                    field("In Gross Sales Price Reduction"; Rec."In Gross Sales Price Reduction")
                    {
                        ToolTip = 'Specifies if the item is in a Price Management.';
                    }
                    field("In Inventory Restacking"; Rec."In Inventory Restacking")
                    {
                        ToolTip = 'Specifies if the item is in an Inventory Restacking.';
                        Visible = false;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ToolTip = 'Specifies the Item No.';
                        Visible = ItemNoVisible_G;
                    }
                    field("No. 2"; Rec."No. 2")
                    {
                        ToolTip = 'Specifies the No. 2.';
                        Visible = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                    }
                    field("Colour Code"; Rec."Colour Code")
                    {
                        ToolTip = 'Specifies the Colour Code.';
                        Visible = ColourCodeVisible_G;
                    }
                    field("Colour Text"; Rec."Colour Text")
                    {
                        ToolTip = 'Specifies the Colour Text.';
                        Visible = ColourTextVisible_G;
                    }
                    field(Year; Rec.Year)
                    {
                        ToolTip = 'Specifies the Year.';
                    }
                    field("Calendar Week"; Rec."Calendar Week")
                    {
                        ToolTip = 'Specifies the Calendar Week.';
                    }
                    field("Week No."; Rec."Week No.")
                    {
                        ToolTip = 'Specifies the Week No.';
                        Visible = false;
                    }
                    field("From Date"; Rec."From Date")
                    {
                        ToolTip = 'Specifies the Starting Date.';
                    }
                    field("To Date"; Rec."To Date")
                    {
                        ToolTip = 'Specifies the Ending Date.';
                    }
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ToolTip = 'Specifies the Vendor No.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Vendor Name"; Rec."Vendor Name")
                    {
                        ToolTip = 'Specifies the Vendor Name.';
                        Visible = false;
                    }
                    field("Vendor Country/Region Code"; Rec."Vendor Country/Region Code")
                    {
                        ToolTip = 'Specifies the Country/Region Code of the vendor.';
                        Visible = false;
                    }
                    field("Vendor Item No."; Rec."Vendor Item No.")
                    {
                        ToolTip = 'Specifies the Vendor Item No.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#31313 Pending removal - field will be replaced with field Vendor Item No. 50';
                        ObsoleteTag = '23.5';
                    }
                    field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                    {
                        ToolTip = 'Specifies the Vendor Item No.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Vendor Item Description"; Rec."Vendor Item Description")
                    {
                        ToolTip = 'Specifies the Vendor Item Description.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Main Waregroup"; Rec."Main Waregroup")
                    {
                        ToolTip = 'Specifies the Main Waregroup.';
                        Visible = false;
                    }
                    field("Item Category Code"; Rec."Item Category Code")
                    {
                        ToolTip = 'Specifies the Item Category Code.';
                        Editable = false;
                        Visible = false;
                    }
                    field(Brand; Rec.Brand)
                    {
                        ToolTip = 'Specifies the Brand.';
                        Visible = false;
                    }
                    field("Season Code"; Rec."Season Code")
                    {
                        ToolTip = 'Specifies the Season Code.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Season Type"; Rec."Season Type")
                    {
                        ToolTip = 'Specifies the Season Type.';
                        Visible = false;
                    }
                    field("Campaign No."; Rec."Campaign No.")
                    {
                        ToolTip = 'Specifies the Campaign No.';
                        Visible = false;
                    }
                    field("Campaign Description"; Rec."Campaign Description")
                    {
                        ToolTip = 'Specifies the Campaign Description.';
                    }
                    field("Weekly Stock Turnover"; Rec."Weekly Stock Turnover")
                    {
                        ToolTip = 'Specifies the Weekly Stock Turnover.';
                    }
                    field("Total Stock Turnover"; Rec."Total Stock Turnover")
                    {
                        ToolTip = 'Specifies the Total Stock Turnover.';
                    }
                    field("Weekly Sales Rate"; Rec."Weekly Sales Rate")
                    {
                        ToolTip = 'Specifies the Weekly Sales Rate.';
                    }
                    field("Total Sales Rate"; Rec."Total Sales Rate")
                    {
                        ToolTip = 'Specifies the Total Sales Rate.';
                        BlankZero = true;
                        DrillDown = true;
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            OpenInSeasonContLocationMatrix();
                        end;
                    }
                    field("Total Sales Quantity"; Rec."Total Sales Quantity")
                    {
                        ToolTip = 'Specifies the Total Sales Quantity.';

                        trigger OnDrillDown()
                        begin
                            DrillDownMovement(Rec, Rec.FieldNo("Total Sales Quantity"));
                        end;
                    }
                    field("Cumulated Sales Qty."; Rec."Cumulated Sales Qty.")
                    {
                        ToolTip = 'Specifies the Cumulated Sales Quantity.';

                        trigger OnDrillDown()
                        begin
                            DrillDownMovement(Rec, Rec.FieldNo("Cumulated Sales Qty."));
                        end;
                    }
                    field("Total Sales Quantity (IC)"; Rec."Total Sales Quantity (IC)")
                    {
                        ToolTip = 'Specifies the Total Sales Quantity (Intercompany).';
                    }
                    field("Total Starting Inventory"; Rec."Total Starting Inventory")
                    {
                        ToolTip = 'Specifies the Total Starting Inventory.';
                    }
                    field("Total Ending Inventory"; Rec."Total Ending Inventory")
                    {
                        ToolTip = 'Specifies the Total Ending Inventory.';

                        trigger OnDrillDown()
                        begin
                            DrillDownMovement(Rec, 0);
                        end;
                    }
                    field("Transfer Receipt Qty. Whse."; Rec."Transfer Receipt Qty. Whse.")
                    {
                        ToolTip = 'Specifies the total quantity in transfer receipts for the warehouse"';
                        Editable = false;
                    }
                    field("Transfer Receipt Qty. Branch"; Rec."Transfer Receipt Qty. Branch")
                    {
                        ToolTip = 'Specifies the total quantity in transfer receipts for shops.';
                        Editable = false;
                    }
                    field("No. of Branches with Inventory"; Rec."No. of Branches with Inventory")
                    {
                        ToolTip = 'Specifies the number of Branches with Inventory.';
                        Visible = CalcNoOfBranches_G;
                    }
                    field("Warehouse Ending Iventory"; Rec."Warehouse Ending Iventory")
                    {
                        ToolTip = 'Specifies the ending inventory of the warehouse.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Branch Ending Inventory"; Rec."Branch Ending Inventory")
                    {
                        ToolTip = 'Specifies the ending inventory of the shop.';
                    }
                    field("Item Runtime Since"; Rec."Item Runtime Since")
                    {
                        ToolTip = 'Specifies the runtime of the item in weeks.';
                        Visible = false;
                    }
                    field("Realized Calculation"; Rec."Realized Calculation")
                    {
                        ToolTip = 'Specifies the Realized Calculation.';
                    }
                    field("Cumul. Realized Calculation"; Rec."Cumul. Realized Calculation")
                    {
                        ToolTip = 'Specifies the Cumulated Realized Calculation.';
                        BlankZero = true;
                    }
                    field("Current Rest Range in Weeks"; Rec."Current Rest Range in Weeks")
                    {
                        ToolTip = 'Specifies the Current Rest Range in Weeks.';
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("Current Gr. Sales Price"; Rec."Current Gr. Sales Price")
                    {
                        ToolTip = 'Specifies the Current Gross Sales Price.';
                    }
                    field("Av. Gr. SalesPr. (all colours)"; Rec."Av. Gr. SalesPr. (all colours)")
                    {
                        ToolTip = 'Specifies the average Gross Sales Price for all colours.';
                        Visible = false;
                    }
                    field("New Gr. Sales Price"; Rec."New Gr. Sales Price")
                    {
                        ToolTip = 'Specifies the New Gross Sales Price.';
                        Editable = Rec."Is Current Line";
                        Style = Attention;
                        StyleExpr = true;

                        trigger OnValidate()
                        var
                            TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                            PriceManagementLine_LT: Record "BET FN Price Mgt Line";
                            SetRecModified_L: Boolean;
                        begin
                            // beterna FD 04.09.18
                            if Rec."New Gr. Sales Price" <> xRec."New Gr. Sales Price" then begin
                                if (Rec."Gr. Sales Price Red Doc. No." <> '') and (Rec."Gr. Sales Price Red Line No." <> 0) then begin
                                    Clear(TempControllingMatrix_LTT);
                                    TempControllingMatrix_LTT.Init();
                                    TempControllingMatrix_LTT.TransferFields(Rec);
                                    Clear(ControllingMatrixMgt_GC);
                                    ControllingMatrixMgt_GC.UpdateGrSalesPriceRedLine(TempControllingMatrix_LTT, PriceManagementLine_LT, false);
                                    Rec."New Gr. Sales Price" := TempControllingMatrix_LTT."New Gr. Sales Price";
                                    SetRecModified_L := false;
                                end else
                                    SetRecModified_L := true;

                                Rec."Record Modified" := SetRecModified_L;
                                if not EntriesModified_G then
                                    EntriesModified_G := true;

                                ReductionSum_G := ReductionSum_G - Rec."Total Reduction Amount";
                                if Rec."New Gr. Sales Price" <> 0 then
                                    Rec."Total Reduction Amount" := Rec."Total Ending Inventory" * (Rec."Current Gr. Sales Price" - Rec."New Gr. Sales Price")
                                else
                                    if Rec."New Gr. Sales Price" = 0 then
                                        Rec."Total Reduction Amount" := 0;
                                ReductionSum_G := ReductionSum_G + Rec."Total Reduction Amount";
                            end;
                        end;
                    }
                    field("Total Reduction Amount"; Rec."Total Reduction Amount")
                    {
                        ToolTip = 'Specifies the Total Reduction Amount.';
                        BlankZero = true;
                        Editable = false;
                        Style = AttentionAccent;
                        StyleExpr = true;
                    }
                    field(Restacked; Rec.Restacked)
                    {
                        ToolTip = 'Specifies if the item is Restacked.';
                    }
                    field(Reduced; Rec.Reduced)
                    {
                        ToolTip = 'Specifies if the item is Reduced.';
                    }
                    field(Ordered; Rec.Ordered)
                    {
                        ToolTip = 'Specifies if the item is Ordered.';
                    }
                    field("Average Inventory"; AverageInventory_G)
                    {
                        ToolTip = 'Specifies the Average Inventory per Location.';
                        BlankZero = true;
                        Caption = 'Ø-Inventory per Location';
                        Editable = false;
                    }
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Create Reductions")
            {
                Caption = 'Create New Reductions';
                ToolTip = 'Create New Reductions';
                Image = Discount;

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
                    ContinueQst: Label 'There are %1 with value 0. Continue?', Comment = '%1';
                    UpdateItemReductionQst: Label 'There is already a reduction for item %1 in colour %2 with reduction value %3 Euro. Do you want to update them up to/down to %4 Euro?', Comment = '%1 %2 %3 %4';
                begin
                    Clear(DialogMgt_LC);
                    Clear(ControllingMatrixMgt_LC);
                    TempControllingMatrix_LTT.Copy(Rec, true);
                    TempControllingMatrix2_LTT.Copy(Rec, true);

                    if ControllingMatrixMgt_LC.CheckIfNewPriceIsZero(TempControllingMatrix2_LTT) then
                        Error(ContinueQst, TempControllingMatrix_LTT.FieldCaption("New Gr. Sales Price"));

                    TempControllingMatrix_LTT.SetFilter("New Gr. Sales Price", '>%1', 0);

                    //ML CZ 28.12.12 ...
                    DialogMgt_LC.OpenDialog(TempControllingMatrix_LTT.Count(), CalculateLbl);
                    if TempControllingMatrix_LTT.Find('-') then
                        repeat
                            TempControllingMatrix2_LTT.Reset();
                            TempControllingMatrix2_LTT.Get(TempControllingMatrix_LTT."Entry No.");
                            if ControllingMatrixMgt_LC.CheckIfRedExist(TempControllingMatrix2_LTT, TempControllingMatrix2_LTT."Gr. Sales Price Red Doc. No.",
                                                                       TempControllingMatrix2_LTT."Gr. Sales Price Red Line No.", ProposeGrossSalesPriceValue_L)
                            then begin

                                if ProposeGrossSalesPriceValue_L <> TempControllingMatrix2_LTT."New Gr. Sales Price" then begin
                                    if ConfirmManagement.GetResponse(StrSubstNo(UpdateItemReductionQst, TempControllingMatrix2_LTT."Item No.", TempControllingMatrix2_LTT."Colour Code",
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
                                TempControllingMatrix2_LTT.SetFilter("Price Group Filter", Rec."Price Group Filter");  // beterna FD 04.09.18
                                ControllingMatrixMgt_LC.CallCreateReduction(TempControllingMatrix2_LTT, BETFNInSeasonCtrlgMtx_GT."Compression Type", true);
                            end else
                                if UpdateReduction_L then begin
                                    ControllingMatrixMgt_LC.UpdateGrSalesPriceRedLine(TempControllingMatrix2_LTT, GrossSalesPriceRedLine_LT, true);
                                    TempControllingMatrix2_LTT."New Gr. Sales Price" := GrossSalesPriceRedLine_LT.Value;
                                    TempControllingMatrix2_LTT.Modify();
                                end;
                            DialogMgt_LC.UpdateDialog(0);
                        until TempControllingMatrix_LTT.Next() = 0;
                    //... ML CZ 28.12.12
                    DialogMgt_LC.CloseDialog();

                    EntriesModified_G := false;
                end;
            }
            action("Price Managements")
            {
                Caption = 'Price Managements';
                ToolTip = 'Price Managements';
                Image = SalesPrices;
                RunObject = page "BET FN Price Mgt List";
                RunPageLink = "From In-Season Controlling" = const(true);
            }
        }
    }

    trigger OnOpenPage()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();
        Clear(ControllingMatrixMgt_GC);
        BETFNInSeasonCtrlgMtx_GT."Compression Type" := FashionSetup_LT."Default Reduction Level" + 1;   // CAUTION: both options have different values
        BETFNInSeasonCtrlgMtx_GT."Company Filter" := CopyStr(CompanyName(), 1, MaxStrLen(BETFNInSeasonCtrlgMtx_GT."Company Filter"));
        BETFNInSeasonCtrlgMtx_GT."Season Filter" := ControllingMatrixMgt_GC.GetCurrentSeason();
        BETFNInSeasonCtrlgMtx_GT."Price Group Filter" := FashionSetup_LT."Retail Price Group";
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec."No. of Branches with Inventory" <> 0 then
            AverageInventory_G := Rec."Total Ending Inventory" / Rec."No. of Branches with Inventory"
        else
            Clear(AverageInventory_G);

        if Rec."New Gr. Sales Price" <> 0 then
            Rec."Total Reduction Amount" := Rec."Total Ending Inventory" * (Rec."Current Gr. Sales Price" - Rec."New Gr. Sales Price")
        else
            Rec."Total Reduction Amount" := 0;
    end;

    var
        BETFNInSeasonCtrlgMtx_GT: Record "BET FN In Season Ctrlg Mtx";
        ControllingMatrixMgt_GC: Codeunit "BET FN In Season Ctrlg Mgt";
        CalcNoOfBranches_G: Boolean;
        ColourCodeVisible_G: Boolean;
        ColourTextVisible_G: Boolean;
        EntriesModified_G: Boolean;
        ItemNoVisible_G: Boolean;
        AverageInventory_G: Decimal;
        ReductionSum_G: Decimal;
        CompressionType_G: Option "Item Category",Item,"Item Colour";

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

        case CompressionType_G of
            CompressionType_G::"Item Category":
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
            CompressionType_G::Item:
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
            CompressionType_G::"Item Colour":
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

    local procedure IgnoreItemOnAfterValidate()
    begin
        CurrPage.Update(false);
    end;

    local procedure IgnoreItemOnPush()
    begin
        Rec.Validate("Ignore Item", not Rec."Ignore Item");
        Rec.Modify();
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
        InSeasonControllingMatrix_LT.SetFilter("Location Filter", Rec."Location Filter");
        InSeasonControllingMatrix_LT.SetFilter("Price Group Filter", Rec."Price Group Filter");
        InSeasonControllingMatrix_LT.SetFilter("Company Filter", Rec."Company Filter");

        InSeasonControllingMgt_LC.FillInSeasonLocationContMatrix(TempInSeasonLocContMatrix_LTT, InSeasonControllingMatrix_LT);
        Page.RunModal(Page::"BET FN In Season Loc Ctrlg Mtx", TempInSeasonLocContMatrix_LTT);
    end;

    /// <summary>
    /// SetTemporaryRecord.
    /// </summary>
    /// <param name="BETFNInSeasonCtrlgMtx">Temporary VAR Record "BET FN In Season Ctrlg Mtx".</param>
    procedure SetTemporaryRecord(var BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx" temporary)
    begin
        if not Rec.Get(BETFNInSeasonCtrlgMtx."Entry No.") then begin
            Rec.Init();
            Rec := BETFNInSeasonCtrlgMtx;
            Rec.Insert();
        end;
    end;

    /// <summary>
    /// SetCalcNoOfBranches.
    /// </summary>
    /// <param name="CalcNoOfBranches">Boolean.</param>
    procedure SetCalcNoOfBranches(CalcNoOfBranches: Boolean)
    begin
        CalcNoOfBranches_G := CalcNoOfBranches;
    end;

    /// <summary>
    /// SetCompressionType.
    /// </summary>
    /// <param name="CompressionType">Option "Item Category",Item,"Item Colour".</param>
    procedure SetCompressionType(CompressionType: Option "Item Category",Item,"Item Colour")
    begin
        CompressionType_G := CompressionType;
        UpdateColumnsVisible();
    end;

    /// <summary>
    /// ActivateFirstLine.
    /// </summary>
    procedure ActivateFirstLine()
    begin
        if Rec.FindFirst() then
            CurrPage.Activate();
    end;

    /// <summary>
    /// DeleteAll.
    /// </summary>
    procedure DeleteAll()
    begin
        Rec.DeleteAll();
    end;

    /// <summary>
    /// UpdateColumnsVisible.
    /// </summary>
    procedure UpdateColumnsVisible()
    begin
        case CompressionType_G of
            CompressionType_G::"Item Category":
                begin
                    ItemNoVisible_G := false;
                    ColourCodeVisible_G := false;
                    ColourTextVisible_G := false;
                end;
            CompressionType_G::Item:
                begin
                    ItemNoVisible_G := true;
                    ColourCodeVisible_G := false;
                    ColourTextVisible_G := false;
                end;
            CompressionType_G::"Item Colour":
                begin
                    ItemNoVisible_G := true;
                    ColourCodeVisible_G := true;
                    ColourTextVisible_G := true;
                end;
        end;
    end;
}

