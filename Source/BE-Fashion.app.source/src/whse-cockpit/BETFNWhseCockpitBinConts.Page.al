page 5594068 "BET FN Whse. Cockpit Bin Conts"
{
    Caption = 'Bin Contents';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Bin Content";

    layout
    {
        area(content)
        {
            field(Control5079233; Rec.GetFilters)
            {
                ApplicationArea = All;
                CaptionClass = Format(Rec.GetFilters);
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Zone Code.';
                    Visible = false;
                }
                field(BinCode; Rec."Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Bin Code.';
                }
                field(ItemNo; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No.';
                }
                field(ItemNo2; Rec."BET FN Item No 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(ItemDescription; Rec."BET FN Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Description.';
                }
                field(VariantCode; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Variant Code.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(ColourDescription; Rec."BET FN Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Description.';
                }
                field(SizeRun; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size Run Code.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size Code.';
                }
                field(FirstEAN; Rec."BET FN First EAN")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the First EAN.';
                }
                field(BinTypeCode; Rec."Bin Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Bin Type Code.';
                }
                field(WarehouseClassCode; Rec."Warehouse Class Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Warehouse Class Code.';
                }
                field(QuantityBase; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity (Base).';
                }
                field(PutAwayQuantityBase; Rec."Put-away Quantity (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Put-away Quantity (Base).';
                }
                field(PickQuantityBase; Rec."Pick Quantity (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Pick Quantity (Base).';
                }
                field(PositiveAdjmtQtyBase; Rec."Positive Adjmt. Qty. (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Positive Adjmt. Qty. (Base).';
                }
                field(NegativeAdjmtQtyBase; Rec."Negative Adjmt. Qty. (Base)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Negative Adjmt. Qty. (Base).';
                }
                field(LastPhysInvDate; Rec."BET FN Last Physical Invt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Phys. Inv. Date.';
                }
                field(LastPhysInvUser; Rec."BET FN Last Physical Invt User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Phys. Inv. User.';
                }
                field(LastPhysInvTime; Rec."BET FN Last Physical Invt Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Phys. Inv. Time.';
                }
                field(Default; Rec.Default)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Default.';
                }
                field(Dedicated; Rec.Dedicated)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Dedicated.';
                }
                field("Fixed"; Rec.Fixed)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Fixed.';
                }
                field(RegisteringDate; Rec."BET FN Registering Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Registering Date.';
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

