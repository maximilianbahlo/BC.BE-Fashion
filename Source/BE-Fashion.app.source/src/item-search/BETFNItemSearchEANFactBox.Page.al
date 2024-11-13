/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
page 5407521 "BET FN Item Search EAN FactBox"
{
    // BEDAV USC 17.07.14
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'EAN';
    PageType = ListPart;
    SourceTable = "BET FN EAN";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control5079210)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ToolTip = 'Specifies the Lot Code.';
                    Visible = false;
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Avail_Ctrl; Availability_G)
                {
                    ToolTip = 'Specifies the Availability.';
                    Caption = 'Availability';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Visible = Avail_CtrlVisible;
                }
                field(TotalInv_Ctrl; TotalInv_G)
                {
                    ToolTip = 'Specifies the Total Inventory.';
                    BlankZero = true;
                    Caption = 'Total Inventory';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Visible = TotalInv_CtrlVisible;
                }
                field(CentralWhseInv_Ctrl; CentralWhseInv_G)
                {
                    ToolTip = 'Specifies the Central Warehouse Inventory.';
                    BlankZero = true;
                    Caption = 'Central Warehouse Inventory';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Visible = CentralWhseInv_CtrlVisible;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("EAN Card")
            {
                Caption = 'EAN Card';
                ToolTip = 'EAN Card';
                Image = Card;

                trigger OnAction()
                var
                    EAN_LT: Record "BET FN EAN";
                begin
                    EAN_LT.Reset();
                    CurrPage.GetRecord(EAN_LT);
                    Page.Run(Page::"BET FN EAN Card", EAN_LT);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if CalcInventory_G then
            CalcInv(Rec);

        if CalcAvailability_G then
            CalcAvail();
    end;

    var
        Avail_CtrlVisible: Boolean;
        CalcAvailability_G: Boolean;
        CalcInventory_G: Boolean;
        CentralWhseInv_CtrlVisible: Boolean;
        TotalInv_CtrlVisible: Boolean;
        Availability_G: Decimal;
        CentralWhseInv_G: Decimal;
        TotalInv_G: Decimal;

    /// <summary>
    /// UpdateFilters.
    /// </summary>
    /// <param name="SearchTable_PT">VAR Record "BET FN Item Search".</param>
    procedure UpdateFilters(var SearchTable_PT: Record "BET FN Item Search")
    begin
        Rec.Reset();
        if not SearchTable_PT.IsEmpty() then begin
            Rec.SetRange("Item No.", SearchTable_PT."Item No.");
            if SearchTable_PT.GetFilter("Colour Filter") <> '' then
                Rec.SetFilter("Colour Code", SearchTable_PT.GetFilter("Colour Filter"));  // BEDAV USC 16.10.15
            if SearchTable_PT.GetFilter("Size Run Filter") <> '' then
                Rec.SetFilter("Size Run", SearchTable_PT.GetFilter("Size Run Filter"));
            if SearchTable_PT.GetFilter("Size Filter") <> '' then
                Rec.SetFilter(Size, SearchTable_PT.GetFilter("Size Filter"));
        end else
            Rec.SetRange("Item No.", '');
        CurrPage.Update(false);
    end;

    /// <summary>
    /// SetCalcInv.
    /// </summary>
    /// <param name="CalcInv_P">Boolean.</param>
    procedure SetCalcInv(CalcInv_P: Boolean)
    begin
        CalcInventory_G := CalcInv_P;
        TotalInv_CtrlVisible := CalcInv_P;
        CentralWhseInv_CtrlVisible := CalcInv_P;
    end;

    /// <summary>
    /// SetCalcAvail.
    /// </summary>
    /// <param name="CalcAvail_P">Boolean.</param>
    procedure SetCalcAvail(CalcAvail_P: Boolean)
    begin
        CalcAvailability_G := CalcAvail_P;
        Avail_CtrlVisible := CalcAvail_P;
    end;

    local procedure CalcInv(EAN_PT: Record "BET FN EAN")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        FashionSetup_LT.Get();

        CentralWhseInv_G := 0;
        TotalInv_G := 0;

        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code");
        ItemLedgerEntry_LT.SetRange("Item No.", EAN_PT."Item No.");
        ItemLedgerEntry_LT.SetRange("Variant Code", EAN_PT."Variant Code");
        if not ItemLedgerEntry_LT.IsEmpty() then begin
            ItemLedgerEntry_LT.CalcSums(Quantity);
            TotalInv_G := ItemLedgerEntry_LT.Quantity;
        end;

        ItemLedgerEntry_LT.SetRange("Location Code", FashionSetup_LT."Central Warehouse Whole Sale");
        if not ItemLedgerEntry_LT.IsEmpty() then begin
            ItemLedgerEntry_LT.CalcSums(Quantity);
            CentralWhseInv_G := ItemLedgerEntry_LT.Quantity;
        end;
    end;

    local procedure CalcAvail()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    // ItemVariant_LT: Record "Item Variant";
    // AvailCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
    begin
        Clear(Availability_G);
        FashionSetup_LT.Get();

        /*
        if ItemVariant_LT.Get(EAN_PT."Item No.",EAN_PT."Variant Code") then begin
          AvailCalcMgt_LC.SetIsLot(ItemVariant_LT."Lot Is Variant",ItemVariant_LT.Colour);
            Availability_G :=
              AvailCalcMgt_LC.GetVariantAvailability(ItemVariant_LT,WORKDATE,FashionSetup_LT."Central Warehouse Whole Sale");
        end;
        */

    end;
}

