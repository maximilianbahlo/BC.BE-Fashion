/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
page 5407558 "BET FN Item Search Mob. Vrnts."
{
    // BEDAV USC 14.02.13 aus ML übernommen
    // BEDAV USC 02.12.14 Variable ItemNo_G entfernt
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Item Variants';
    PageType = List;
    SourceTable = "Item Variant";
    SourceTableView = SORTING("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size")
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            repeater(Control5079210)
            {
                IndentationColumn = TempItemVariant_GTT.Indentation;
                IndentationControls = ColourText_Ctrl;
                ShowAsTree = true;
                ShowCaption = false;
                field(ColourText_Ctrl; ColourText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Caption = 'Colour Description';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = false;
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field("Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = false;
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = false;
                }
                field(UnitPriceLCY_Ctrl; UnitPrice_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price (LCY).';
                    Caption = 'Unit Price (LCY)';
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                }
                field(Avail_Ctrl; Availability_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Availability.';
                    Caption = 'Availability';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = ExprEmphasize_G;
                    Visible = AvailCtrlVisible_G;
                }
                field(Inventory; Rec."BET FN Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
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
            action("Create New Print Job")
            {
                ApplicationArea = All;
                Caption = 'Print Label Print Job';
                ToolTip = 'Create & print a new label print job that lets you print price labels.';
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

        if CalcAvailability_G then
            CalcAvail(Rec);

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
        ColourCode_G := '';
        SetCalcInventory();
    end;

    var
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        TempItemVariant_GTT: Record "BET FN Item Variant Stats Buf" temporary;
        SalesPriceCalcFunctions_GC: Codeunit "BET FN Sales Price Calc Funcs";
        UnitPrice_G: Decimal;
        SuggestedRetailPrice_G: Decimal;
        Availability_G: Decimal;
        ColourCode_G: Code[35];
        ColourText_G: Text[60];
        CalcAvailability_G: Boolean;
        [InDataSet]
        InventoryVisible_G: Boolean;
        [InDataSet]
        AvailCtrlVisible_G: Boolean;
        ExprEmphasize_G: Boolean;

    procedure UpdateFilters(var SearchTable_PT: Record "BET FN Item Search")
    var
        SeasonColour_LT: Record "BET FN Season Colour";
        SeasonColourFilter_L: Text[1024];
        First_L: Boolean;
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
                            SeasonColourFilter_L := SeasonColourFilter_L + '|' + SeasonColour_LT."Colour Code";
                    until SeasonColour_LT.Next() = 0;
                Rec.SetFilter("BET FN Colour", SeasonColourFilter_L);
            end;
        end else
            Rec.SetRange("Item No.", '');
        CurrPage.Update();
    end;

    procedure SetCalcInventory()
    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
    begin

        BETFNMobStoremanagerSetup.Get();
        if BETFNMobStoremanagerSetup."Show Inventory" then
            InventoryVisible_G := true
        else
            InventoryVisible_G := false;
        CurrPage.Update(false);
    end;

    procedure SetCalcAvail(CalcAvail_P: Boolean)
    begin
        CalcAvailability_G := CalcAvail_P;
        AvailCtrlVisible_G := CalcAvail_P;
    end;

    procedure CalcPrice(var ItemVariant_PT: Record "Item Variant")
    var
        TempSalesLine_LTT: Record "Sales Line" temporary;
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        Clear(TempSalesLine_LTT);
        Clear(SalesPriceCalcFunctions_GC);

        FashionSetup_LT.Get();

        SalesPriceCalcFunctions_GC.GetSalesPrice_FN(TempSalesLine_LTT, '', ItemVariant_PT."Item No.", ItemVariant_PT, '', '', '',
                                              FashionSetup_LT."Retail Price Group",
                                              WorkDate());
        UnitPrice_G := TempSalesLine_LTT."Unit Price";
        SuggestedRetailPrice_G := TempSalesLine_LTT."BET FN Suggested Retail Price";
    end;

    local procedure CalcAvail(ItemVariant_PT: Record "Item Variant")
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

