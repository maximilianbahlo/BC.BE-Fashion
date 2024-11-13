/// <summary>
/// [item-search]
/// Modules: [store-manager]
/// </summary>
page 5407558 "BET FN Item Search Mob. Vrnts."
{
    // BEDAV USC 14.02.13 aus ML übernommen
    // BEDAV USC 02.12.14 Variable ItemNo_G entfernt
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Item Variants';
    PageType = List;
    UsageCategory = None;
    SourceTable = "Item Variant";
    SourceTableView = sorting("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size")
                      order(ascending);
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control5079210)
            {
                IndentationColumn = TempItemVariantStatsBuf.Indentation;
                IndentationControls = ColourText_Ctrl;
                ShowAsTree = true;
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = false;
                }
                field(ColourText_Ctrl; ColourText_G)
                {
                    ToolTip = 'Specifies the Colour Description.';
                    Caption = 'Colour Description';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = false;
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the Colour.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field("Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = false;
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the Size.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field(UnitPriceLCY_Ctrl; UnitPrice_G)
                {
                    ToolTip = 'Specifies the Unit Price (LCY).';
                    Caption = 'Unit Price (LCY)';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field(Avail_Ctrl; Availability_G)
                {
                    ToolTip = 'Specifies the Availability.';
                    Caption = 'Availability';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = AvailCtrlVisible_G;
                }
                field("Inventory on Store"; InventoryOnStore)
                {
                    Caption = 'Inventory on Store';
                    ToolTip = 'Specifies the quantity of the Inventory on your Store.';
                    DecimalPlaces = 0 : 5;
                }
                field(Inventory; Rec."BET FN Inventory")
                {
                    Caption = 'Total Inventory';
                    ToolTip = 'Specifies the Inventory.';
                    DecimalPlaces = 0 : 5;
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Create New Print Job")
            {
                Caption = 'Print Label Print Job';
                ToolTip = 'Create print a new label print job that lets you print price labels.';
                Image = PrintForm;

                trigger OnAction()
                var
                    BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
                begin
                    BETFNLabelPrintJobMgt.CreatePrintJobFromItemVariant(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Label Print Job Promoted"; "Create New Print Job")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcPrice(Rec);
        CalcInventoryForStore(Rec);

        if CalcAvailability_G then
            CalcAvail();

        Clear(ColourText_G);
        if IsFirstColourVariant() then begin
            ExprEmphasize_G := true;
            if ColoursAssigned_GT.Get(Rec."Item No.", Rec."BET FN Colour") then
                ColourText_G := ColoursAssigned_GT."Colour Description";
            SetCurrIndentation(true);
        end else begin
            ExprEmphasize_G := false;
            SetCurrIndentation(false);
        end;
    end;

    trigger OnOpenPage()
    begin
        // SetCalcInventory();
    end;

    var
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        TempItemVariantStatsBuf: Record "BET FN Item Variant Stats Buf" temporary;
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        AvailCtrlVisible_G: Boolean;
        CalcAvailability_G: Boolean;
        ExprEmphasize_G: Boolean;
        Availability_G: Decimal;
        InventoryOnStore: Decimal;
        UnitPrice_G: Decimal;
        ColourText_G: Text[60];

    /// <summary>
    /// UpdateFilters.
    /// </summary>
    /// <param name="BETFNItemSearch">VAR Record "BET FN Item Search".</param>
    procedure UpdateFilters(var BETFNItemSearch: Record "BET FN Item Search")
    var
        SeasonColour: Record "BET FN Season Colour";
        First_L: Boolean;
        SeasonColourFilter: Text[1024];
    begin
        Rec.Reset();
        Rec.SetCurrentKey("Item No.", "BET FN Colour");
        if not BETFNItemSearch.IsEmpty() then begin
            Rec.SetRange("Item No.", BETFNItemSearch."Item No.");
            if BETFNItemSearch.GetFilter("Colour Filter") <> '' then
                Rec.SetFilter("BET FN Colour", BETFNItemSearch.GetFilter("Colour Filter"));
            if BETFNItemSearch.GetFilter("Size Run Filter") <> '' then
                Rec.SetFilter("BET FN Size Run", BETFNItemSearch.GetFilter("Size Run Filter"));
            if BETFNItemSearch.GetFilter("Size Filter") <> '' then
                Rec.SetFilter("BET FN Size", BETFNItemSearch.GetFilter("Size Filter"));
            if BETFNItemSearch.GetFilter("Colour Season Filter") <> '' then begin
                SeasonColour.Reset();
                SeasonColour.SetRange("Item No.", BETFNItemSearch."Item No.");
                if BETFNItemSearch.GetFilter("Colour Filter") <> '' then
                    SeasonColour.SetFilter("Colour Code", BETFNItemSearch.GetFilter("Colour Filter"));
                SeasonColour.SetFilter("Season Code", BETFNItemSearch.GetFilter("Colour Season Filter"));
                SeasonColourFilter := '';
                First_L := true;
                if SeasonColour.FindSet() then
                    repeat
                        if First_L then begin
                            SeasonColourFilter := SeasonColour."Colour Code";
                            First_L := false;
                        end else
                            SeasonColourFilter := CopyStr(SeasonColourFilter + '|' + SeasonColour."Colour Code", 1, 1024);
                    until SeasonColour.Next() = 0;
                Rec.SetFilter("BET FN Colour", SeasonColourFilter);
            end;
        end else
            Rec.SetRange("Item No.", '');
        CurrPage.Update(false);
    end;

    [Obsolete('# Pending removal - procedure will be removed in future updates', '22.2')] //TODO ticket no.

    /// <summary>
    /// SetCalcInventory.
    /// </summary>
    procedure SetCalcInventory()
    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
    begin

        BETFNMobStoremanagerSetup.Get();
        CurrPage.Update(false);
    end;

    /// <summary>
    /// SetCalcAvail.
    /// </summary>
    /// <param name="CalcAvail_P">Boolean.</param>
    procedure SetCalcAvail(CalcAvail_P: Boolean)
    begin
        CalcAvailability_G := CalcAvail_P;
        AvailCtrlVisible_G := CalcAvail_P;
    end;

    /// <summary>
    /// CalcPrice.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    procedure CalcPrice(var ItemVariant: Record "Item Variant")
    var
        FashionSetup: Record "BET FN Fashion Setup";
        TempSalesLine: Record "Sales Line" temporary;
    begin
        Clear(TempSalesLine);
        Clear(BETFNSalesPriceCalcFuncs);

        FashionSetup.Get();

        BETFNSalesPriceCalcFuncs.GetSalesPrice_FN(TempSalesLine, '', ItemVariant."Item No.", ItemVariant, '', '', '',
                                              FashionSetup."Retail Price Group",
                                              WorkDate());
        UnitPrice_G := TempSalesLine."Unit Price";
    end;

    local procedure CalcInventoryForStore(ItemVariant: Record "Item Variant")
    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
    begin
        InventoryOnStore := BETFNMobileStoremanagerMgt.GetInventoryForLocation(ItemVariant."Item No.", BETFNMobileStoremanagerMgt.GetStore(false), ItemVariant.Code, '', '', '');
    end;

    local procedure CalcAvail() // TODO ausprogrammieren 
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    // SearchMgt_LC: Codeunit "Search Mgt.";
    begin
        Clear(Availability_G);
        FashionSetup_LT.Get();
        // Availability_G := SearchMgt_LC.CalcImmediateAvailability(ItemSearch_LT,ItemVariant_PT."Item No.",ItemVariant_PT.Code);
    end;

    local procedure IsFirstColourVariant(): Boolean
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        ItemVariant.SetRange("Item No.", Rec."Item No.");
        ItemVariant.SetRange("BET FN Colour", Rec."BET FN Colour");
        // ItemVariant.SetRange("BET FN Size Run", Rec."BET FN Size Run");
        if ItemVariant.FindFirst() and (ItemVariant.Code = Rec.Code) then
            exit(true);
        exit(false);
    end;

    /// <summary>
    /// SetCurrIndentation.
    /// </summary>
    /// <param name="CurrIndentation">Boolean.</param>
    procedure SetCurrIndentation(CurrIndentation: Boolean)
    begin
        TempItemVariantStatsBuf.Reset();
        TempItemVariantStatsBuf.SetRange("Item No.", Rec."Item No.");
        TempItemVariantStatsBuf.SetRange("Variant Code", Rec.Code);
        if not TempItemVariantStatsBuf.Find('-') then begin
            TempItemVariantStatsBuf.Init();
            TempItemVariantStatsBuf."Item No." := Rec."Item No.";
            TempItemVariantStatsBuf."Variant Code" := Rec.Code;
            if CurrIndentation = true then
                TempItemVariantStatsBuf.Indentation := 0
            else
                TempItemVariantStatsBuf.Indentation := 1;
            TempItemVariantStatsBuf.Insert();
        end;
    end;
}

