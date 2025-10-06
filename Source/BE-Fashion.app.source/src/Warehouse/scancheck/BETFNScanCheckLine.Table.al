/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
table 5407679 "BET FN Scan Check Line"
{
    Caption = 'Scan Check Line';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN MDE Whse Rec Scan Stat";
    DrillDownPageId = "BET FN MDE Whse Rec Scan Stat";
    Access = Public;
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Scan Check Line" = rm,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(11; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(12; "Source ID"; Code[20])
        {
            Caption = 'Source ID';
        }
        field(13; "Source Batch Name"; Code[10])
        {
            Caption = 'Source Batch Name';
        }
        field(14; "Source Prod. Order Line"; Integer)
        {
            Caption = 'Source Prod. Order Line';
        }
        field(15; "Source Ref. No."; Integer)
        {
            Caption = 'Source Ref. No.';
        }
        field(20; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the value of the Location Code field.';
        }
        field(21; "New Location Code"; Code[10])
        {
            Caption = 'New Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the value of the New Location Code field.';
        }
        field(22; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No..';
            trigger OnValidate()
            begin
                SetMedia();
            end;
        }
        field(23; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Variant Code field.';
            trigger OnValidate()
            begin
                AddFNFields();
                SetMedia();

            end;
        }
        field(24; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the value of the Serial No. field.';
        }
        field(25; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the value of the Lot No. field.';
        }
        field(26; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
        }
        field(30; "Qty. Expected"; Decimal)
        {
            Caption = 'Qty. Expected';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the expected quantity for this item.';
            trigger OnValidate()
            begin

                "Qty. Difference" := "Qty. Recorded" - "Qty. Expected";
                "Has Difference" := "Qty. Difference" <> 0;
            end;
        }
        field(31; "Qty. Recorded"; Decimal)
        {
            Caption = 'Qty. Recorded';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the current recorded quantity for this item.';
            trigger OnValidate()
            var
                DiffQty_L: Decimal;
            begin
                if "Qty. Recorded" < 0 then
                    FieldError("Qty. Recorded");

                DiffQty_L := "Qty. Recorded" - xRec."Qty. Recorded";

                "Qty. Difference" := "Qty. Recorded" - "Qty. Expected";
                "Has Difference" := "Qty. Difference" <> 0;

                //Behandle Summenzeilen
                if ("Scan Line Type" in ["Scan Line Type"::SKU, "Scan Line Type"::Ident]) and (DiffQty_L <> 0) then
                    UpdateSumLines(Rec, DiffQty_L);
            end;
        }
        field(32; "Qty. Difference"; Decimal)
        {
            Caption = 'Qty. Difference';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the difference quantity for this item.';
        }
        field(33; "Has Difference"; Boolean)
        {
            Caption = 'Has Difference';
            ToolTip = 'Specifies the value of the Has Difference field.';
        }
        field(34; "Manually created"; Boolean)
        {
            Caption = 'Manually created';
        }
        field(40; Comment; Text[50])
        {
            Caption = 'Comment';
            ToolTip = 'Specifies the value of the Comment field.';
        }

        field(50; "Line Type"; Option)
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'Option -> Enum; New Field "Scan Line Type"';
            ObsoleteTag = '24.3';
            Caption = 'Line Type';
            OptionCaption = ' ,Item,Colour,Variant,SKU';
            OptionMembers = " ",Item,Colour,Variant,SKU;

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::" ":
                        Indentation := 0;
                    "Line Type"::Item:
                        Indentation := 0;
                    "Line Type"::Colour:
                        Indentation := 1;
                    "Line Type"::Variant:
                        Indentation := 2;
                    "Line Type"::SKU:
                        Indentation := 3;
                end;
            end;
        }
        field(51; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(52; "Item Line No."; Integer)
        {
            Caption = 'Item Line No.';
        }
        field(53; "Item Colour Line No."; Integer)
        {
            Caption = 'Colour Line No.';
        }
        field(54; "Item Variant Line No."; Integer)
        {
            Caption = 'Variant Line No.';
        }
        field(55; "SKU Line No."; Integer)
        {
            Caption = 'SKU Line No.';
        }
        field(60; "Line processed"; Boolean)
        {
            Caption = 'Line processed';
        }
        field(70; "Scan Line Type"; Enum "BET FN Scan Check Line Type")
        {
            Caption = 'Line Type';
            ToolTip = 'Specifies the value of the Line Type field.';
        }
        field(100; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Item Description field.';
        }
        field(101; "Colour Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Farbtext';
            FieldClass = FlowField;
            Editable = false;
        }
        field(102; Picture; MediaSet)
        {
            Caption = 'Picture';
            ToolTip = 'Specifies the value of the Picture field.';
        }
        field(103; "Variant Text"; Text[50])
        {
            Caption = 'Variant Text';
            ToolTip = 'Specifies the current Variant (colour, size run, size) for this item.';
        }
        field(5079205; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the value of the Size Run field.';
        }
        field(5079207; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the value of the Size field.';
        }
        field(5079208; "Sequence Size"; Integer)
        {
            Caption = 'Sequence Size';
        }
        field(5079215; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the value of the Colour field.';
            trigger OnValidate()
            var
            begin
                SetMedia();
                if (xRec.Colour <> '') and (xRec.Colour <> Colour) then
                    AddFNFields();

            end;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the current EAN for this item.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code, switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079221; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the current GTIN for this item.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Item No.", Colour, "Size Run", "Sequence Size")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; "Item No.", "Item Description", "Qty. Recorded", "Variant Text", "Qty. Expected", Picture)
        {
        }
    }

    procedure UpdateSumLines(ScanCheckLine_PT: Record "BET FN Scan Check Line"; DiffQty_P: Decimal)
    var
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
    begin
        if ScanCheckLine_PT."Scan Line Type" = ScanCheckLine_PT."Scan Line Type"::SKU then begin


            if ScanCheckLine_PT."Item Line No." <> 0 then begin
                ScanCheckLine_LT.Get(ScanCheckLine_PT."Document No.", ScanCheckLine_PT."Item Line No.");
                ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" + DiffQty_P);
                ScanCheckLine_LT.Modify();
            end;
            if ScanCheckLine_PT."Item Colour Line No." <> 0 then begin
                ScanCheckLine_LT.Get(ScanCheckLine_PT."Document No.", ScanCheckLine_PT."Item Colour Line No.");
                ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" + DiffQty_P);
                ScanCheckLine_LT.Modify();
            end;
            if ScanCheckLine_PT."Item Variant Line No." <> 0 then begin
                ScanCheckLine_LT.Get(ScanCheckLine_PT."Document No.", ScanCheckLine_PT."Item Variant Line No.");
                ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" + DiffQty_P);
                ScanCheckLine_LT.Modify();
            end;
        end else
            if ScanCheckLine_PT."Scan Line Type" = ScanCheckLine_PT."Scan Line Type"::Ident then
                if ScanCheckLine_PT."SKU Line No." <> 0 then begin
                    ScanCheckLine_LT.Get(ScanCheckLine_PT."Document No.", ScanCheckLine_PT."SKU Line No.");
                    ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" + DiffQty_P);
                    ScanCheckLine_LT.Modify();
                end;
    end;

    local procedure SetMedia()
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Colour_L: Code[35];
        i_L: Integer;
    begin
        //Mediaset vom Artikel kopieren - Insert damit MEDIA nach Löschen der Suchergebnisse nicht mit gelöscht wird
        if not Item_LT.Get("Item No.") then
            exit;

        if Picture.Count > 0 then
            Clear(Picture);

        if ItemVariant_LT.Get("Item No.", "Variant Code") then
            Colour_L := ItemVariant_LT."BET FN Colour"
        else
            Colour_L := Colour;

        if ColoursAssigned_LT.Get("Item No.", Colour_L) and (ColoursAssigned_LT."Picture (Media)".Count > 0) then
            for i_L := 1 to ColoursAssigned_LT."Picture (Media)".Count do
                Picture.Insert(ColoursAssigned_LT."Picture (Media)".Item(i_L))
        else
            if Item_LT.Picture.Count > 0 then
                for i_L := 1 to Item_LT.Picture.Count do
                    Picture.Insert(Item_LT.Picture.Item(i_L));
    end;

    /// <summary>
    /// Init FN Default Fields related to ItemVariant
    /// </summary>
    procedure AddFNFields()
    var
        ItemVariant: Record "Item Variant";
        ItemReference: Record "Item Reference";
    begin
        if (Rec."Variant Code" <> '') and (ItemVariant.Get(Rec."Item No.", Rec."Variant Code")) then begin
            Rec."Size Run" := ItemVariant."BET FN Size Run";
            Rec.Size := ItemVariant."BET FN Size";
            Rec.Colour := ItemVariant."BET FN Colour";
            Rec."Sequence Size" := ItemVariant."BET FN Sequence Size";
            Rec.CalcFields("Colour Description");
            Rec."Variant Text" := CopyStr(Rec.Colour + ' - ' + Rec."Colour Description" + ', ' + Rec."Size Run" + ' ' + Rec.Size, 1, 50);
            ItemReference.Reset();
            ItemReference.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure");
            ItemReference.SetRange("Item No.", Rec."Item No.");
            ItemReference.SetRange("Variant Code", Rec."Variant Code");
            ItemReference.BETFNSetGTINReferenceTypeFilter();

            if ItemReference.FindLast() then
                Rec."GTIN Code" := ItemReference."Reference No.";
        end else begin
            Rec."Size Run" := '';
            Rec.Size := '';
            Rec."GTIN Code" := '';
            Rec."Sequence Size" := 0;
            Rec."Variant Text" := '';

            if Rec."Scan Line Type" = Rec."Scan Line Type"::Colour then begin
                Rec.CalcFields("Colour Description");
                Rec."Variant Text" := CopyStr(Rec.Colour + ' - ' + Rec."Colour Description", 1, 50);
            end;
        end;
    end;
}

