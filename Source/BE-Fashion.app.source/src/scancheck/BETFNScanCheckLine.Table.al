/// <summary>
/// [scancheck]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [scancheck]
/// </summary>
table 5407679 "BET FN Scan Check Line"
{
    Caption = 'Scan Check Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(10; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
        }
        field(11; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
            DataClassification = CustomerContent;
        }
        field(12; "Source ID"; Code[20])
        {
            Caption = 'Source ID';
            DataClassification = CustomerContent;
        }
        field(13; "Source Batch Name"; Code[10])
        {
            Caption = 'Source Batch Name';
            DataClassification = CustomerContent;
        }
        field(14; "Source Prod. Order Line"; Integer)
        {
            Caption = 'Source Prod. Order Line';
            DataClassification = CustomerContent;
        }
        field(15; "Source Ref. No."; Integer)
        {
            Caption = 'Source Ref. No.';
            DataClassification = CustomerContent;
        }
        field(20; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(21; "New Location Code"; Code[10])
        {
            Caption = 'New Location Code';
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(22; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                SetMedia();
            end;
        }
        field(23; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
                EAN_LT: Record "BET FN EAN";
            begin
                if ItemVariant_LT.Get("Item No.", "Variant Code") then begin
                    Colour := ItemVariant_LT."BET FN Colour";
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                    "Sequence Size" := ItemVariant_LT."BET FN Sequence Size";
                    EAN_LT.Reset();
                    EAN_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
                    EAN_LT.SetRange("Item No.", "Item No.");
                    EAN_LT.SetRange("Variant Code", "Variant Code");
                    if EAN_LT.FindLast() then
                        "EAN-Code" := EAN_LT.Code;
                end;

                SetMedia();
                SetVariantText();
            end;
        }
        field(24; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
            DataClassification = CustomerContent;
        }
        field(25; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            DataClassification = CustomerContent;
        }
        field(26; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            TableRelation = "Item Ledger Entry";
            DataClassification = CustomerContent;
        }
        field(30; "Qty. Expected"; Decimal)
        {
            Caption = 'Qty. Expected';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;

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
                if ("Line Type" = "Line Type"::SKU) and (DiffQty_L <> 0) then
                    UpdateSumLines(Rec, DiffQty_L);
            end;
        }
        field(32; "Qty. Difference"; Decimal)
        {
            Caption = 'Qty. Difference';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
        field(33; "Has Difference"; Boolean)
        {
            Caption = 'Has Difference';
            DataClassification = CustomerContent;
        }
        field(34; "Manually created"; Boolean)
        {
            Caption = 'Manually created';
            DataClassification = CustomerContent;
        }
        field(40; Comment; Text[50])
        {
            Caption = 'Comment';
            DataClassification = CustomerContent;
        }
        field(50; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = ' ,Item,Colour,Variant,SKU';
            OptionMembers = " ",Item,Colour,Variant,SKU;
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
        }
        field(52; "Item Line No."; Integer)
        {
            Caption = 'Item Line No.';
            DataClassification = CustomerContent;
        }
        field(53; "Item Colour Line No."; Integer)
        {
            Caption = 'Colour Line No.';
            DataClassification = CustomerContent;
        }
        field(54; "Item Variant Line No."; Integer)
        {
            Caption = 'Variant Line No.';
            DataClassification = CustomerContent;
        }
        field(60; "Line processed"; Boolean)
        {
            Caption = 'Line processed';
            DataClassification = CustomerContent;
        }
        field(100; "Item Description"; Text[100])
        {
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Farbtext';
            FieldClass = FlowField;
        }
        field(102; Picture; MediaSet)
        {
            Caption = 'Picture';
            Description = 'beterna DAN 28.02.18';
            DataClassification = CustomerContent;
        }
        field(103; "Variant Text"; Text[50])
        {
            Caption = 'Variant Text';
            Description = 'beterna DAN 28.02.18';
            DataClassification = CustomerContent;
        }
        field(5079205; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Total";
            DataClassification = CustomerContent;
        }
        field(5079207; Size; Code[10])
        {
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
            DataClassification = CustomerContent;
        }
        field(5079208; "Sequence Size"; Integer)
        {
            Caption = 'Sequence Size';
            Description = 'FN';
            DataClassification = CustomerContent;
        }
        field(5079215; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'FN';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
            begin
                SetMedia();

                if (xRec.Colour <> '') and (xRec.Colour <> Colour) then begin
                    //Finde neue Variante
                    if "Variant Code" <> '' then begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetRange("Item No.", "Item No.");
                        ItemVariant_LT.SetRange("BET FN Colour", Colour);
                        ItemVariant_LT.SetRange("BET FN Size Run", "Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", Size);
                        if ItemVariant_LT.FindFirst() then
                            Validate("Variant Code", ItemVariant_LT.Code)
                        else begin
                            "Size Run" := '';
                            Size := '';
                            "Variant Code" := '';
                            "EAN-Code" := '';
                        end;
                    end;
                end;
                SetVariantText();
            end;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            DataClassification = CustomerContent;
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
        if ScanCheckLine_PT."Line Type" <> ScanCheckLine_PT."Line Type"::SKU then
            exit;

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
    end;

    local procedure SetMedia()
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        i_L: Integer;
        Colour_L: Code[10];
    begin
        //Mediaset vom Artikel kopieren - Insert damit MEDIA nach Löschen der Suchergebnisse nicht mit gelöscht wird
        if not Item_LT.Get("Item No.") then
            exit;

        if Picture.Count > 0 then begin
            Clear(Picture);
        end;

        if ItemVariant_LT.Get("Item No.", "Variant Code") then
            Colour_L := ItemVariant_LT."BET FN Colour"
        else
            Colour_L := Colour;

        if ColoursAssigned_LT.Get("Item No.", Colour_L) and (ColoursAssigned_LT."Picture (Media)".Count > 0) then begin
            for i_L := 1 to ColoursAssigned_LT."Picture (Media)".Count do
                Picture.Insert(ColoursAssigned_LT."Picture (Media)".Item(i_L));
        end else begin
            if Item_LT.Picture.Count > 0 then begin
                for i_L := 1 to Item_LT.Picture.Count do
                    Picture.Insert(Item_LT.Picture.Item(i_L));
            end;
        end;
    end;

    local procedure SetVariantText()
    begin
        if "Variant Code" <> '' then begin
            CalcFields("Colour Description");
            "Variant Text" := Colour + ' - ' + "Colour Description" + ', ' + "Size Run" + ' ' + Size;
        end else begin
            if Colour <> '' then begin
                CalcFields("Colour Description");
                "Variant Text" := Colour + ' - ' + "Colour Description";
            end else
                "Variant Text" := '';
        end;
    end;
}

