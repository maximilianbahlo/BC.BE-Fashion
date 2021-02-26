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

    layout
    {
        area(content)
        {
            repeater(Control5079210)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                    Visible = false;
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Avail_Ctrl; Availability_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Availability.';
                    Caption = 'Availability';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Visible = Avail_CtrlVisible;
                }
                field(TotalInv_Ctrl; TotalInv_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Inventory.';
                    BlankZero = true;
                    Caption = 'Total Inventory';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Visible = TotalInv_CtrlVisible;
                }
                field(CentralWhseInv_Ctrl; CentralWhseInv_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Central Warehouse Inventory.';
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
        area(processing)
        {
            action("EAN Card")
            {
                ApplicationArea = All;
                Caption = 'EAN Card';
                Tooltip = 'EAN Card';
                Image = Card;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Category5;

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
            CalcAvail(Rec);
    end;

    var
        CentralWhseInv_G: Decimal;
        Availability_G: Decimal;
        TotalInv_G: Decimal;
        CalcInventory_G: Boolean;
        CalcAvailability_G: Boolean;
        [InDataSet]
        TotalInv_CtrlVisible: Boolean;
        [InDataSet]
        CentralWhseInv_CtrlVisible: Boolean;
        [InDataSet]
        Avail_CtrlVisible: Boolean;

    [Scope('OnPrem')]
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
        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure SetCalcInv(CalcInv_P: Boolean)
    begin
        CalcInventory_G := CalcInv_P;
        TotalInv_CtrlVisible := CalcInv_P;
        CentralWhseInv_CtrlVisible := CalcInv_P;
    end;

    [Scope('OnPrem')]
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

    local procedure CalcAvail(EAN_PT: Record "BET FN EAN")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    // ItemVariant_LT: Record "Item Variant";
    // AvailCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
    begin
        Clear(Availability_G);
        FashionSetup_LT.Get();

        /*
        IF ItemVariant_LT.Get(EAN_PT."Item No.",EAN_PT."Variant Code") then begin
          AvailCalcMgt_LC.SetIsLot(ItemVariant_LT."Lot Is Variant",ItemVariant_LT.Colour);
            Availability_G :=
              AvailCalcMgt_LC.GetVariantAvailability(ItemVariant_LT,WORKDATE,FashionSetup_LT."Central Warehouse Whole Sale");
        end;
        */

    end;
}

