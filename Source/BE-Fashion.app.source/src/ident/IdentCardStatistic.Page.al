page 5079279 "Ident Card Statistic"
{
    // FN CLI 16.12.15 Länge Variable LocationName_G geändert 30 -> 50

    Caption = 'Ident Card Statistic';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Ident Card";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Vendor No."; "Vendor No.")
                {
                    Editable = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field("Location Filter"; LocationFilter_G)
                {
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
                            CurrPage.Update();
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
                    field("Sum Inventory"; "Sum Inventory")
                    {
                        Caption = 'Inventory';
                    }
                    field("Sum Purchases (Qty.)"; "Sum Purchases (Qty.)")
                    {
                        Caption = 'Purchase (Qty)';
                        DecimalPlaces = 0 : 3;
                    }
                    field("Sum Sales (Qty.)"; "Sum Sales (Qty.)")
                    {
                        Caption = 'Sale (Qty)';
                        DecimalPlaces = 0 : 3;
                    }
                    field("Sum Pos Adjmt. (Qty.)"; "Sum Pos Adjmt. (Qty.)")
                    {
                        Caption = 'Pos. Adjmt. (Qty)';
                    }
                    field("Sum Neg Adjmt. (Qty.)"; "Sum Neg Adjmt. (Qty.)")
                    {
                        Caption = 'Neg. Adjmt. (Qty)';
                    }
                    field("Sum Transfer (Qty.)"; "Sum Transfer (Qty.)")
                    {
                        Caption = 'Transfer (Qty)';
                    }
                }
                group(SerialFrame)
                {
                    Caption = 'Single Ident:';
                    Visible = SerialFrameVisible;
                    field(SerialInv; "Serial No. Inventory")
                    {
                        Caption = 'Inventory';
                    }
                    field(SerialPurch; "Serial No. Purchases (Qty.)")
                    {
                        Caption = 'Purchase (Qty)';
                        DecimalPlaces = 0 : 3;
                    }
                    field(SerialSale; "Serial No. Sales (Qty.)")
                    {
                        Caption = 'Sale (Qty)';
                        DecimalPlaces = 0 : 3;
                    }
                    field(SerZug; "Serial No. Pos Adjmt. (Qty)")
                    {
                        Caption = 'Pos. Adjmt. (Qty)';
                    }
                    field(SerAbg; "Serial No. Neg Adjmt. (Qty)")
                    {
                        Caption = 'Neg. Adjmt. (Qty)';
                    }
                    field(SerialTransfer; "Serial No. Transfer (Qty.)")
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
                        BlankZero = true;
                        CaptionClass = Format(Location_G[1] + LocationName_G[1]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[2]"; InvQty_G[2])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[2] + LocationName_G[2]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[3]"; InvQty_G[3])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[3] + LocationName_G[3]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[4]"; InvQty_G[4])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[4] + LocationName_G[4]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[5]"; InvQty_G[5])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[5] + LocationName_G[5]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[6]"; InvQty_G[6])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[6] + LocationName_G[6]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[7]"; InvQty_G[7])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[7] + LocationName_G[7]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[8]"; InvQty_G[8])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[8] + LocationName_G[8]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[9]"; InvQty_G[9])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[9] + LocationName_G[9]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[10]"; InvQty_G[10])
                    {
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
                        BlankZero = true;
                        CaptionClass = Format(Location_G[11] + LocationName_G[11]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[12]"; InvQty_G[12])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[12] + LocationName_G[12]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[13]"; InvQty_G[13])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[13] + LocationName_G[13]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[14]"; InvQty_G[14])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[14] + LocationName_G[14]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[15]"; InvQty_G[15])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[15] + LocationName_G[15]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[16]"; InvQty_G[16])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[16] + LocationName_G[16]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[17]"; InvQty_G[17])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[17] + LocationName_G[17]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[18]"; InvQty_G[18])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[18] + LocationName_G[18]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[19]"; InvQty_G[19])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[19] + LocationName_G[19]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                    field("InvQty_G[20]"; InvQty_G[20])
                    {
                        BlankZero = true;
                        CaptionClass = Format(Location_G[20] + LocationName_G[20]);
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                    }
                }
            }
        }
        area(factboxes)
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
        CalcInventoryPerLocation("No.", '', Location_G, InvQty_G);

        for i_L := 1 to 20 do
            if Location_LT.Get(Location_G[i_L]) then
                LocationName_G[i_L] := ' ' + Location_LT.Name;

        if "Ident Numbers Type" <> "Ident Numbers Type"::"Single Ident" then begin
            SerialFrameVisible := false;
            LotFrameVisible := true;
        end else begin
            SerialFrameVisible := true;
            LotFrameVisible := "Main Ident No." <> '';
        end;
    end;

    trigger OnInit()
    begin
        SerialFrameVisible := true;
        LotFrameVisible := true;
    end;

    var
        Location_G: array[20] of Code[10];
        InvQty_G: array[20] of Decimal;
        LocationName_G: array[20] of Text[50];
        LocationFilter_G: Code[10];
        [InDataSet]
        SerialFrameVisible: Boolean;
        [InDataSet]
        LotFrameVisible: Boolean;

    local procedure LocationFilterGOnAfterValidate()
    begin
        SetFilter("Location Filter", LocationFilter_G);
        CurrPage.Update();
    end;
}

