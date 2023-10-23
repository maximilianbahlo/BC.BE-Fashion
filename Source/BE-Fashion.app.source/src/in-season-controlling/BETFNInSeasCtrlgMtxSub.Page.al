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

    layout
    {
        area(content)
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the item will be ignored.';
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the item is in a Price Management.';
                    }
                    field("In Inventory Restacking"; Rec."In Inventory Restacking")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the item is in an Inventory Restacking.';
                        Visible = false;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Visible = ItemNoVisible_G;
                    }
                    field("No. 2"; Rec."No. 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No. 2.';
                        Visible = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Colour Code"; Rec."Colour Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Code.';
                        Visible = ColourCodeVisible_G;
                    }
                    field("Colour Text"; Rec."Colour Text")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Text.';
                        Visible = ColourTextVisible_G;
                    }
                    field(Year; Rec.Year)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Year.';
                    }
                    field("Calendar Week"; Rec."Calendar Week")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Calendar Week.';
                    }
                    field("Week No."; Rec."Week No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Week No.';
                        Visible = false;
                    }
                    field("From Date"; Rec."From Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Starting Date.';
                    }
                    field("To Date"; Rec."To Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ending Date.';
                    }
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor No.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Vendor Name"; Rec."Vendor Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Name.';
                        Visible = false;
                    }
                    field("Vendor Country/Region Code"; Rec."Vendor Country/Region Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Country/Region Code of the vendor.';
                        Visible = false;
                    }
                    field("Vendor Item No."; Rec."Vendor Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Item No.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Vendor Item Description"; Rec."Vendor Item Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Item Description.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Main Waregroup"; Rec."Main Waregroup")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Main Waregroup.';
                        Visible = false;
                    }
                    field("Item Category Code"; Rec."Item Category Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Code.';
                        Editable = false;
                        Visible = false;
                    }
                    field(Brand; Rec.Brand)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Brand.';
                        Visible = false;
                    }
                    field("Season Code"; Rec."Season Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Season Code.';
                        Editable = false;
                        Visible = false;
                    }
                    field("Season Type"; Rec."Season Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Season Type.';
                        Visible = false;
                    }
                    field("Campaign No."; Rec."Campaign No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Campaign No.';
                        Visible = false;
                    }
                    field("Campaign Description"; Rec."Campaign Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Campaign Description.';
                    }
                    field("Weekly Stock Turnover"; Rec."Weekly Stock Turnover")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Weekly Stock Turnover.';
                    }
                    field("Total Stock Turnover"; Rec."Total Stock Turnover")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Stock Turnover.';
                    }
                    field("Weekly Sales Rate"; Rec."Weekly Sales Rate")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Weekly Sales Rate.';
                    }
                    field("Total Sales Rate"; Rec."Total Sales Rate")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Sales Rate.';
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Sales Quantity.';

                        trigger OnDrillDown()
                        begin
                            DrillDownMovement(Rec, Rec.FieldNo("Total Sales Quantity"));
                        end;
                    }
                    field("Cumulated Sales Qty."; Rec."Cumulated Sales Qty.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Cumulated Sales Quantity.';

                        trigger OnDrillDown()
                        begin
                            DrillDownMovement(Rec, Rec.FieldNo("Cumulated Sales Qty."));
                        end;
                    }
                    field("Total Sales Quantity (IC)"; Rec."Total Sales Quantity (IC)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Sales Quantity (Intercompany).';
                    }
                    field("Total Starting Inventory"; Rec."Total Starting Inventory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Starting Inventory.';
                    }
                    field("Total Ending Inventory"; Rec."Total Ending Inventory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Ending Inventory.';

                        trigger OnDrillDown()
                        begin
                            DrillDownMovement(Rec, 0);
                        end;
                    }
                    field("Transfer Receipt Qty. Whse."; Rec."Transfer Receipt Qty. Whse.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the total quantity in transfer receipts for the warehouse"';
                        Editable = false;
                    }
                    field("Transfer Receipt Qty. Branch"; Rec."Transfer Receipt Qty. Branch")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the total quantity in transfer receipts for shops.';
                        Editable = false;
                    }
                    field("No. of Branches with Inventory"; Rec."No. of Branches with Inventory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Branches with Inventory.';
                        Visible = CalcNoOfBranches_G;
                    }
                    field("Warehouse Ending Iventory"; Rec."Warehouse Ending Iventory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ending inventory of the warehouse.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Branch Ending Inventory"; Rec."Branch Ending Inventory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the ending inventory of the shop.';
                    }
                    field("Item Runtime Since"; Rec."Item Runtime Since")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the runtime of the item in weeks.';
                        Visible = false;
                    }
                    field("Realized Calculation"; Rec."Realized Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Realized Calculation.';
                    }
                    field("Cumul. Realized Calculation"; Rec."Cumul. Realized Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Cumulated Realized Calculation.';
                        BlankZero = true;
                    }
                    field("Current Rest Range in Weeks"; Rec."Current Rest Range in Weeks")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Current Rest Range in Weeks.';
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("Current Gr. Sales Price"; Rec."Current Gr. Sales Price")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Current Gross Sales Price.';
                    }
                    field("Av. Gr. SalesPr. (all colours)"; Rec."Av. Gr. SalesPr. (all colours)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the average Gross Sales Price for all colours.';
                        Visible = false;
                    }
                    field("New Gr. Sales Price"; Rec."New Gr. Sales Price")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the New Gross Sales Price.';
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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Reduction Amount.';
                        BlankZero = true;
                        Editable = false;
                        Style = AttentionAccent;
                        StyleExpr = true;
                    }
                    field(Restacked; Rec.Restacked)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the item is Restacked.';
                    }
                    field(Reduced; Rec.Reduced)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the item is Reduced.';
                    }
                    field(Ordered; Rec.Ordered)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the item is Ordered.';
                    }
                    field("Average Inventory"; AverageInventory_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Average Inventory per Location.';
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
                ApplicationArea = All;
                Caption = 'Create New Reductions';
                Tooltip = 'Create New Reductions';
                Image = Discount;

                trigger OnAction()
                var
                    TempControllingMatrix_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                    TempControllingMatrix2_LTT: Record "BET FN In Season Ctrlg Mtx" temporary;
                    GrossSalesPriceRedLine_LT: Record "BET FN Price Mgt Line";
                    DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
                    ControllingMatrixMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
                    ProposeGrossSalesPriceValue_L: Decimal;
                    CreateReduction_L: Boolean;
                    UpdateReduction_L: Boolean;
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
                                    if Confirm(StrSubstNo(UpdateItemReductionQst, TempControllingMatrix2_LTT."Item No.", TempControllingMatrix2_LTT."Colour Code",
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
                                ControllingMatrixMgt_LC.CallCreateReduction(TempControllingMatrix2_LTT, Rec."Compression Type", true);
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
                ApplicationArea = All;
                Caption = 'Price Managements';
                Tooltip = 'Price Managements';
                Image = SalesPrices;
                RunObject = Page "BET FN Price Mgt List";
                RunPageLink = "From In-Season Controlling" = CONST(true);
            }
        }
    }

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
        ControllingMatrixMgt_GC: Codeunit "BET FN In Season Ctrlg Mgt";
        AverageInventory_G: Decimal;
        ItemNoVisible_G: Boolean;
        ColourCodeVisible_G: Boolean;
        ColourTextVisible_G: Boolean;
        EntriesModified_G: Boolean;
        ReductionSum_G: Decimal;
        CalcNoOfBranches_G: Boolean;
        CompressionType_G: Option "Item Category","Item","Item Colour";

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

    procedure OpenInSeasonContLocationMatrix()
    var
        TempInSeasonLocContMatrix_LTT: Record "BET FN In Season Loc Cont Mtx" temporary;
        InSeasonControllingMatrix_LT: Record "BET FN In Season Ctrlg Mtx";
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

    procedure SetTemporaryRecord(var BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx" temporary)
    begin
        if not Rec.Get(BETFNInSeasonCtrlgMtx."Entry No.") then begin
            Rec.Init();
            Rec := BETFNInSeasonCtrlgMtx;
            Rec.Insert();
        end;
    end;

    procedure SetCalcNoOfBranches(CalcNoOfBranches: Boolean)
    begin
        CalcNoOfBranches_G := CalcNoOfBranches;
    end;

    procedure SetCompressionType(CompressionType: Option "Item Category","Item","Item Colour")
    begin
        CompressionType_G := CompressionType;
        UpdateColumnsVisible();
    end;

    procedure ActivateFirstLine()
    begin
        if Rec.FindFirst() then
            CurrPage.Activate();
    end;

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

