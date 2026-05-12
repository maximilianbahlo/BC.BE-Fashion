/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
page 5407522 "BET FN Item Search Vrnts FactB"
{

    Caption = 'Item Variants';
    PageType = ListPart;
    DeleteAllowed = false;
    SourceTable = "Item Variant";
    SourceTableView = sorting("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size")
                      order(ascending);
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Item Variant Stats Buf" = ri,
                      tabledata "BET FN Item Search" = r,
                      tabledata "BET FN Season Colour" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Sales Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079210)
            {
                IndentationColumn = TempItemVariant_GTT.Indentation;
                IndentationControls = ColourText_Ctrl;
                ShowAsTree = true;
                ShowCaption = false;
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
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = false;
                }
                field("Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
                {
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field(Size; Rec."BET FN Size")
                {
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = false;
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
                field(Inventory; Rec."BET FN Inventory")
                {
                    DecimalPlaces = 0 : 5;
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = InventoryVisible_G;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("BET FN Create &Variants")
            {
                ApplicationArea = All;
                Caption = 'Create Variants';
                ToolTip = 'Create Variants';
                Image = Add;

                trigger OnAction()
                var
                    BETFNItemFunctions: Codeunit "BET FN Item Functions";
                    ItemNo: Code[20];
                begin
                    ItemNo := GetCurrentItemNo();
                    BETFNItemFunctions.OpenCreateVariants(ItemNo);
                end;
            }

            action("BET FN Show Assigned Variants")
            {
                ApplicationArea = All;
                Caption = 'Assigned Variants';
                ToolTip = 'Open the overview of variants assigned to this item.';
                Image = EditList;
                RunObject = page "Item Variants";
                RunPageLink = "Item No." = field("Item No.");
            }
        }

    }

    trigger OnAfterGetRecord()
    begin
        CalcPrice(Rec);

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

    var
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        TempItemVariant_GTT: Record "BET FN Item Variant Stats Buf" temporary;
        SalesPriceCalcFunctions_GC: Codeunit "BET FN Sales Price Calc Funcs";
        AvailCtrlVisible_G: Boolean;
        CalcAvailability_G: Boolean;
        ExprEmphasize_G: Boolean;
        InventoryVisible_G: Boolean;
        Availability_G: Decimal;
        UnitPrice_G: Decimal;
        ColourText_G: Text[60];

    /// <summary>
    /// UpdateFilters.
    /// </summary>
    /// <param name="SearchTable_PT">VAR Record "BET FN Item Search".</param>
    procedure UpdateFilters(var SearchTable_PT: Record "BET FN Item Search")
    var
        SeasonColour_LT: Record "BET FN Season Colour";
        First_L: Boolean;
        SeasonColourFilter_L: Text[1024];
    begin
        Rec.Reset();
        Rec.SetCurrentKey("Item No.", "BET FN Colour");
        if not SearchTable_PT.IsEmpty() then begin
            Rec.SetRange("Item No.", SearchTable_PT."Item No.");
            if SearchTable_PT.GetFilter("Colour Filter") <> '' then
                Rec.SetFilter("BET FN Colour", SearchTable_PT.GetFilter("Colour Filter"));
            if SearchTable_PT.GetFilter("Size Run Filter") <> '' then
                Rec.SetFilter("BET FN Size Run", SearchTable_PT.GetFilter("Size Run Filter"));
            if SearchTable_PT.GetFilter("Size Filter") <> '' then
                Rec.SetFilter("BET FN Size", SearchTable_PT.GetFilter("Size Filter"));
            if SearchTable_PT.GetFilter("Colour Season Filter") <> '' then begin
                SeasonColour_LT.Reset();
                SeasonColour_LT.SetRange("Item No.", SearchTable_PT."Item No.");
                if SearchTable_PT.GetFilter("Colour Filter") <> '' then
                    SeasonColour_LT.SetFilter("Colour Code", SearchTable_PT.GetFilter("Colour Filter"));
                SeasonColour_LT.SetFilter("Season Code", SearchTable_PT.GetFilter("Colour Season Filter"));
                SeasonColourFilter_L := '';
                First_L := true;
                if SeasonColour_LT.FindSet() then
                    repeat
                        if First_L then begin
                            SeasonColourFilter_L := SeasonColour_LT."Colour Code";
                            First_L := false;
                        end else
                            SeasonColourFilter_L := CopyStr(SeasonColourFilter_L + '|' + SeasonColour_LT."Colour Code", 1, MaxStrLen(SeasonColourFilter_L));
                    until SeasonColour_LT.Next() = 0;
                Rec.SetFilter("BET FN Colour", SeasonColourFilter_L);
            end;
        end else
            Rec.SetRange("Item No.", '');
        CurrPage.Update(false);
    end;

    /// <summary>
    /// SetCalcInventory.
    /// </summary>
    /// <param name="SetCalc_P">Boolean.</param>
    procedure SetCalcInventory(SetCalc_P: Boolean)
    begin
        InventoryVisible_G := SetCalc_P;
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

    local procedure GetCurrentItemNo(): Code[20]
    begin
        if Rec."Item No." <> '' then
            exit(Rec."Item No.");

        if Rec.GetFilter("Item No.") <> '' then
            exit(Rec.GetRangeMin("Item No."));

        exit('');
    end;

    /// <summary>
    /// CalcPrice.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    procedure CalcPrice(var ItemVariant_PT: Record "Item Variant")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        TempSalesLine_LTT: Record "Sales Line" temporary;
    begin
        Clear(TempSalesLine_LTT);
        Clear(SalesPriceCalcFunctions_GC);

        FashionSetup_LT.Get();

        SalesPriceCalcFunctions_GC.GetSalesPrice_FN(TempSalesLine_LTT, '', ItemVariant_PT."Item No.", ItemVariant_PT, '', '', '',
                                              FashionSetup_LT."Retail Price Group",
                                              WorkDate());
        UnitPrice_G := TempSalesLine_LTT."Unit Price";
    end;

    local procedure CalcAvail()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    // ItemSearch_LT: Record "Item Search";
    // SearchMgt_LC: Codeunit "Search Mgt.";
    begin
        Clear(Availability_G);
        FashionSetup_LT.Get();
        // Availability_G := SearchMgt_LC.CalcImmediateAvailability(ItemSearch_LT,ItemVariant_PT."Item No.",ItemVariant_PT.Code);
    end;

    local procedure IsFirstColourVariant(): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        ItemVariant_LT.SetRange("Item No.", Rec."Item No.");
        ItemVariant_LT.SetRange("BET FN Colour", Rec."BET FN Colour");
        ItemVariant_LT.SetRange("BET FN Size Run", Rec."BET FN Size Run");
        if ItemVariant_LT.FindFirst() and (ItemVariant_LT.Code = Rec.Code) then
            exit(true);
        exit(false);
    end;

    /// <summary>
    /// SetCurrIndentation.
    /// </summary>
    /// <param name="CurrIndentation">Boolean.</param>
    procedure SetCurrIndentation(CurrIndentation: Boolean)
    begin
        TempItemVariant_GTT.Reset();
        TempItemVariant_GTT.SetRange("Item No.", Rec."Item No.");
        TempItemVariant_GTT.SetRange("Variant Code", Rec.Code);
        if not TempItemVariant_GTT.Find('-') then begin
            TempItemVariant_GTT.Init();
            TempItemVariant_GTT."Item No." := Rec."Item No.";
            TempItemVariant_GTT."Variant Code" := Rec.Code;
            if CurrIndentation = true then
                TempItemVariant_GTT.Indentation := 0
            else
                TempItemVariant_GTT.Indentation := 1;
            TempItemVariant_GTT.Insert();
        end;
    end;
}

