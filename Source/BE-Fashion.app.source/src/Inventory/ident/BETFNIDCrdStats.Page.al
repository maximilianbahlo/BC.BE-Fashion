/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079279 "BET FN ID Crd Stats"
{
    Caption = 'Ident Card Statistic';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Identification Card";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Location" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = false;
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field("Location Filter"; LocationFilter_G)
                {
                    ToolTip = 'Specifies the Location Filter.';
                    Caption = 'Location Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList_LP: Page "Location List";
                    begin
                        LocationList_LP.LookupMode(true);
                        if not (LocationList_LP.RunModal() = Action::LookupOK) then
                            exit(false)
                        else begin
                            Text := LocationList_LP.GetSelectionFilter();
                            CurrPage.Update(false);
                        end;
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        LocationFilterGOnAfterValidate();
                    end;
                }
            }
            group("Statistic Data")
            {
                Caption = 'Statistic Data';
                group(LotFrame)
                {
                    Caption = 'Lot (total):';
                    Visible = LotFrameVisible;
                    field("Sum Inventory"; Rec."Sum Inventory")
                    {
                        Caption = 'Inventory';
                    }
                    field("Sum Purchases (Qty.)"; Rec."Sum Purchases (Qty.)")
                    {
                        Caption = 'Purchase (Qty)';
                        DecimalPlaces = 0 : 3;
                    }
                    field("Sum Sales (Qty.)"; Rec."Sum Sales (Qty.)")
                    {
                        Caption = 'Sale (Qty)';
                        DecimalPlaces = 0 : 3;
                    }
                    field("Sum Pos Adjmt. (Qty.)"; Rec."Sum Pos Adjmt. (Qty.)")
                    {
                        Caption = 'Pos. Adjmt. (Qty)';
                    }
                    field("Sum Neg Adjmt. (Qty.)"; Rec."Sum Neg Adjmt. (Qty.)")
                    {
                        Caption = 'Neg. Adjmt. (Qty)';
                    }
                    field("Sum Transfer (Qty.)"; Rec."Sum Transfer (Qty.)")
                    {
                        Caption = 'Transfer (Qty)';
                    }
                }
                group(SerialFrame)
                {
                    Caption = 'Single Ident:';
                    Visible = SerialFrameVisible;
                    field(SerialInv; Rec."Serial No. Inventory")
                    {
                        Caption = 'Inventory';
                    }
                    field(SerialPurch; Rec."Serial No. Purchases (Qty.)")
                    {
                        Caption = 'Purchase (Qty)';
                        DecimalPlaces = 0 : 3;
                    }
                    field(SerialSale; Rec."Serial No. Sales (Qty.)")
                    {
                        Caption = 'Sale (Qty)';
                        DecimalPlaces = 0 : 3;
                    }
                    field(SerZug; Rec."Serial No. Pos Adjmt. (Qty)")
                    {
                        Caption = 'Pos. Adjmt. (Qty)';
                    }
                    field(SerAbg; Rec."Serial No. Neg Adjmt. (Qty)")
                    {
                        Caption = 'Neg. Adjmt. (Qty)';
                    }
                    field(SerialTransfer; Rec."Serial No. Transfer (Qty.)")
                    {
                        Caption = 'Transfer (Qty)';
                    }
                }
            }
            group(Inventory)
            {
                Caption = 'Inventory';
                group(Control1117300017)
                {
                    ShowCaption = false;
                    field("InvQty_G[1]"; InvQty_G[1])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[1] + LocationName_G[1]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[2]"; InvQty_G[2])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[2] + LocationName_G[2]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[3]"; InvQty_G[3])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[3] + LocationName_G[3]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[4]"; InvQty_G[4])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[4] + LocationName_G[4]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[5]"; InvQty_G[5])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[5] + LocationName_G[5]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[6]"; InvQty_G[6])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[6] + LocationName_G[6]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[7]"; InvQty_G[7])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[7] + LocationName_G[7]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[8]"; InvQty_G[8])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[8] + LocationName_G[8]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[9]"; InvQty_G[9])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[9] + LocationName_G[9]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[10]"; InvQty_G[10])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[10] + LocationName_G[10]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                }
                group(Control1117300019)
                {
                    ShowCaption = false;
                    field("InvQty_G[11]"; InvQty_G[11])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[11] + LocationName_G[11]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[12]"; InvQty_G[12])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[12] + LocationName_G[12]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[13]"; InvQty_G[13])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[13] + LocationName_G[13]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[14]"; InvQty_G[14])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[14] + LocationName_G[14]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[15]"; InvQty_G[15])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[15] + LocationName_G[15]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[16]"; InvQty_G[16])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[16] + LocationName_G[16]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[17]"; InvQty_G[17])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[17] + LocationName_G[17]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[18]"; InvQty_G[18])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[18] + LocationName_G[18]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[19]"; InvQty_G[19])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[19] + LocationName_G[19]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[20]"; InvQty_G[20])
                    {
                        ToolTip = 'Specifies the Inventory.';
                        BlankZero = true;
                        CaptionClass = Format(Location_G[20] + LocationName_G[20]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        Location_LT: Record Location;
        i_L: Integer;
    begin
        Rec.CalcInventoryPerLocation(Rec."No.", '', Location_G, InvQty_G);

        for i_L := 1 to 20 do
            if Location_LT.Get(Location_G[i_L]) then
                LocationName_G[i_L] := CopyStr(' ' + Location_LT.Name, 1, 50);

        if Rec."Ident Numbers Type Enum" <> Rec."Ident Numbers Type Enum"::"Single Ident" then begin
            SerialFrameVisible := false;
            LotFrameVisible := true;
        end else begin
            SerialFrameVisible := true;
            LotFrameVisible := Rec."Main Ident No." <> '';
        end;
    end;

    trigger OnInit()
    begin
        SerialFrameVisible := true;
        LotFrameVisible := true;
    end;

    var
        LotFrameVisible: Boolean;
        SerialFrameVisible: Boolean;
        Location_G: array[20] of Code[10];
        LocationFilter_G: Code[10];
        InvQty_G: array[20] of Decimal;
        LocationName_G: array[20] of Text[50];

    local procedure LocationFilterGOnAfterValidate()
    begin
        Rec.SetFilter("Location Filter", LocationFilter_G);
        CurrPage.Update(false);
    end;
}

