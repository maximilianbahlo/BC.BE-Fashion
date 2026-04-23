page 5594068 "BET FN Whse. Cockpit Bin Conts"
{
    Caption = 'Bin Contents';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Bin Content";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field(Control5079233; Rec.GetFilters())
            {
                CaptionClass = Format(Rec.GetFilters());
                Editable = false;
                ShowCaption = false;
                Style = Unfavorable;
                StyleExpr = true;
                ToolTip = 'Specifies the Filters.';
            }
            repeater(Control5079232)
            {
                FreezeColumn = ItemNo;
                field(ZoneCode; Rec."Zone Code")
                {
                    ToolTip = 'Specifies the Zone Code.';
                    Visible = false;
                }
                field(BinCode; Rec."Bin Code")
                {
                    ToolTip = 'Specifies the Bin Code.';
                }
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field(ItemNo2; Rec."BET FN Item No 2")
                {
                }
                field(ItemDescription; Rec."BET FN Item Description")
                {
                }
                field(VariantCode; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(ColourDescription; Rec."BET FN Colour Description")
                {
                }
                field(SizeRun; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the Size Run Code.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the Size Code.';
                }
                field(FirstEAN; Rec."BET FN First EAN")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by BET FN First GTIN, switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("BET FN First GTIN"; Rec."BET FN First GTIN")
                {
                }
                field(BinTypeCode; Rec."Bin Type Code")
                {
                    ToolTip = 'Specifies the Bin Type Code.';
                }
                field(WarehouseClassCode; Rec."Warehouse Class Code")
                {
                    ToolTip = 'Specifies the Warehouse Class Code.';
                }
                field(QuantityBase; Rec."Quantity (Base)")
                {
                    ToolTip = 'Specifies the Quantity (Base).';
                }
                field(PutAwayQuantityBase; Rec."Put-away Quantity (Base)")
                {
                    ToolTip = 'Specifies the Put-away Quantity (Base).';
                }
                field(PickQuantityBase; Rec."Pick Quantity (Base)")
                {
                    ToolTip = 'Specifies the Pick Quantity (Base).';
                }
                field(PositiveAdjmtQtyBase; Rec."Positive Adjmt. Qty. (Base)")
                {
                    ToolTip = 'Specifies the Positive Adjmt. Qty. (Base).';
                }
                field(NegativeAdjmtQtyBase; Rec."Negative Adjmt. Qty. (Base)")
                {
                    ToolTip = 'Specifies the Negative Adjmt. Qty. (Base).';
                }
                field(LastPhysInvDate; Rec."BET FN Last Physical Invt Date")
                {
                    ToolTip = 'Specifies the Last Phys. Inv. Date.';
                }
                field(LastPhysInvUser; Rec."BET FN Last Physical Invt User")
                {
                    ToolTip = 'Specifies the Last Phys. Inv. User.';
                }
                field(LastPhysInvTime; Rec."BET FN Last Physical Invt Time")
                {
                    ToolTip = 'Specifies the Last Phys. Inv. Time.';
                }
                field(Default; Rec.Default)
                {
                    ToolTip = 'Specifies the Default.';
                }
                field(Dedicated; Rec.Dedicated)
                {
                    ToolTip = 'Specifies the Dedicated.';
                }
                field(Fixed; Rec.Fixed)
                {
                    ToolTip = 'Specifies the Fixed.';
                }
                field(RegisteringDate; Rec."BET FN Registering Date")
                {
                }
            }
        }
    }

    actions
    {
    }

    procedure UpdateFilters(LocationCode_P: Code[10])
    begin
        Rec.FilterGroup(2);
        if LocationCode_P <> Rec.GetFilter("Location Code") then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetFilter("Location Code", LocationCode_P);
        end;
        Rec.FilterGroup(0);

        if Rec.FindFirst() then;
        CurrPage.Update(false);
    end;
}

