/// <summary>
/// [purch-line-matrix]
/// Modules: 
/// </summary>
table 5079330 "BET FN Purchase Line Matrix"
{
    // BEDAV   MTH 25.04.13 Kein löschen von Einkaufszeilen, wenn Menge "0" eingegeben wurde
    // BEDAV   USC 13.05.14 Colour Text => Colour Description
    // BEDAV   SF  26.03.15 Preise 5 Stellig anzeigen!
    // BEDAV   CLI 07.08.15 Fkt. PickQuantity erweitert => Nicht vorhandene Varianten mit eingerichteter Zeichenfolge belegen
    // BEDAV   CLI 13.08.15 Fkt. PickPrice geändert
    // BEDAV   CLI 14.08.15 Colour - OnValidate und OnLookup erweitert => Prüfung auf Fashion Setup "Einkauf nur erlaubte Varianten"
    // BEDAV   CLI 21.09.15 Colour - OnLookup und Fkt. TestCell => Prüfung auf Kennzeichen "Use Vendor Colours"
    // BEDAV   CLI 22.09.15 Fkt. CreateColourLines erweitert
    //                      Fkt. WriteOrderLine erweitert
    //                      Fkt. SetVendorColours eingefügt
    // BEDAV   CLI 30.09.15 Colour - OnValidate angepasst
    // BEDAV   USC 15.10.15    + 05.11.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018  - #1074 Code10 => Code20 bei Item Category Code
    // beterna ROP 11.06.2018  - #1141 Fields 421..440, Anp. Fkt. AddUp, CreateColourLinesFromLot, PickPrice, CheckLotIncludesVariant, PriceToRightSide, CheckItemVariant, PickQuantity, DisbandMatrixlineOrder
    // beterna ROP 27.06.2018  - #1139 "Line Type" um Referenzgröße erweitert
    // beterna SFI 29.06.18 Anp. das auch alle Farben angezeigt werden, wenn keine Farbe in Bestellzeile vorhanden
    // beterna CLI 06.08.19 Funktionsaufruf angepasst
    // beterna CLI 08.08.19 Code-Isolierung: - setzen "Stop Create Variants" auf EK-Zeile in Fkt. PickPrice
    //                                       - setzen "No Price Actualization" auf EK-Zeile in Fkt. WriteOrderline
    //                                       - setzen "Whse. Allow Overship" auf EK-Zeile in Fkt. WriteOrderline
    //                                       - setzen "Whse. Allow Change Qty." auf EK-Zeile in Fkt. WriteOrderline

    Caption = 'Purchase Line Matrix';
    DataCaptionFields = "Document Type", "Document No.";
    DrillDownPageID = "BET FN Purchase Line Matrix";
    LookupPageID = "BET FN Purchase Line Matrix";

    fields
    {
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            Editable = false;
        }
        field(2; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Editable = false;
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
        }
        field(4; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Editable = false;
        }
        field(5; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Qty.,Size,Size Run,Unit Cost,Gross Sales Price,Label Price,Print Size,Total,Amount,----------,Source Qty.,Reference Size';
            OptionMembers = "Qty.",Size,"Size Run","Unit Cost","Gross Sales Price","Label Price","Print Size",Total,Amount,Space,"Source Qty.","Reference Size";
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'ValidateTableRelation=No, BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = IF ("Line Type" = CONST("Qty.")) "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                ColourAss_LT: Record "BET FN Colours Assigned";
                Colours_LT: Record "BET FN Colour";
            begin
                // BEDAV USC 06.11.15..
                if Colour = '' then begin
                    "Statistic Colour Code" := '';
                    "Colour Description" := '';
                end else  // Colour <> ''
                    if ColourAss_LT.Get("Item No.", Colour) then begin
                        "Statistic Colour Code" := ColourAss_LT."Statistic Colour Code";
                        "Colour Description" := ColourAss_LT."Colour Description";
                    end else begin
                        Colours_LT.Get(Colour);
                        "Statistic Colour Code" := Colours_LT."Statistic Colour Code";
                        "Colour Description" := Colours_LT.Description;
                    end;
                // neue zugeordnete Farbe eintragen
                if (not ColourAss_LT.Get("Item No.", Colour)) then begin
                    ColourAss_LT.Init();
                    ColourAss_LT."Item No." := "Item No.";
                    ColourAss_LT."Colour Code" := Colour;
                    ColourAss_LT."Colour Description" := "Colour Description";
                    ColourAss_LT."Statistic Colour Code" := "Statistic Colour Code";
                    ColourAss_LT.Insert();
                end;
                // ..BEDAV USC 06.11.15
            end;
        }
        field(7; Number; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Number';
            Editable = false;
        }
        field(8; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';

            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                // BEDAV USC 06.11.15..
                if "Colour Description" <> xRec."Colour Description" then
                    if ColoursAssigned_LT.Get("Item No.", Colour) then begin
                        ColoursAssigned_LT."Colour Description" := "Colour Description";
                        ColoursAssigned_LT.Modify();
                    end;
                // ..BEDAV USC 06.11.15
            end;
        }
        field(9; Transmitted; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transmitted';
            Editable = false;
        }
        field(10; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
            Editable = false;
        }
        field(11; "Direct Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Unit Cost';
            Editable = false;

            trigger OnValidate()
            begin
                AddUp(Rec);
            end;
        }
        field(12; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Amount (LCY)';
            Editable = false;
        }
        field(13; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
            Editable = false;
        }
        field(15; Calculation; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation';
            Editable = false;
        }
        field(16; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            Editable = false;
            TableRelation = Vendor;
        }
        field(18; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            Editable = false;
            TableRelation = "BET FN Lot Header"."Lot Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(19; "Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            InitValue = 1;
            MinValue = 1;
        }
        field(25; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            Editable = false;
            TableRelation = "Item Category";
        }
        field(27; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location;
        }
        field(40; "Total Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Qty.';
            DecimalPlaces = 0 : 3;
            Editable = false;
        }
        field(42; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Amount';
            Editable = false;
        }
        field(53; "Assigned Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
            Editable = false;
        }
        field(60; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'BEDAV USC 15.10.15';
            TableRelation = "BET FN Statistic Colour";
        }
        field(61; "Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour';
            Description = 'BEDAV USC 15.10.15';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code";

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
                VendorColour_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
            begin
                // BEDAV USC 08.11.15..
                if "Vendor Colour Code" = '' then
                    "Vendor Colour Description" := ''
                else  // "Vendor Colour Code" <> ''
                    if VendorColoursAssigned_LT.Get("Item No.", Colour, "Buy-from Vendor No.", "Vendor Colour Code") then
                        "Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description"
                    else begin
                        Vendor_LT.Get("Buy-from Vendor No.");
                        if Vendor_LT."BET FN Unified Vend Colour Lt" then
                            if VendorColour_LT.Get("Buy-from Vendor No.", "Vendor Colour Code") then begin
                                "Vendor Colour Description" := VendorColour_LT."Vendor Colour Description";
                                if Colour = '' then begin
                                    Colour := VendorColour_LT."Colour Code";
                                    "Statistic Colour Code" := VendorColour_LT."Statistic Colour Code";
                                end;
                            end;
                    end;
                // neue Vendor Colours Assigned und ggf. Vendor Colour eintragen
                if (not VendorColoursAssigned_LT.Get("Item No.", Colour, "Buy-from Vendor No.", "Vendor Colour Code")) then begin
                    VendorColoursAssigned_LT.Init();
                    VendorColoursAssigned_LT."Item No." := "Item No.";
                    VendorColoursAssigned_LT."Colour Code" := Colour;
                    VendorColoursAssigned_LT."Vendor No." := "Buy-from Vendor No.";
                    VendorColoursAssigned_LT."Vendor Colour Code" := "Vendor Colour Code";
                    VendorColoursAssigned_LT."Vendor Colour Description" := "Vendor Colour Description";
                    VendorColoursAssigned_LT."Colour Description" := "Colour Description";
                    VendorColoursAssigned_LT."Statistic Colour Code" := "Statistic Colour Code";
                    VendorColoursAssigned_LT.Insert();
                end;
                if Vendor_LT."BET FN Unified Vend Colour Lt" then
                    if not VendorColour_LT.Get("Buy-from Vendor No.", "Vendor Colour Code") then begin
                        VendorColour_LT.Init();
                        VendorColour_LT."Vendor No." := "Buy-from Vendor No.";
                        VendorColour_LT."Vendor Colour Code" := "Vendor Colour Code";
                        VendorColour_LT."Vendor Colour Description" := "Vendor Colour Description";
                        VendorColour_LT."Colour Code" := Colour;
                        VendorColour_LT."Statistic Colour Code" := "Statistic Colour Code";
                        VendorColour_LT.Insert();
                    end;
                // ..BEDAV USC 08.11.15
            end;
        }
        field(62; "Vendor Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            Description = 'BEDAV USC 15.10.15';

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
                VendorColour_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
            begin
                // BEDAV USC 06.11.15
                if "Vendor Colour Description" <> xRec."Vendor Colour Description" then begin
                    Vendor_LT.Get("Buy-from Vendor No.");
                    if Vendor_LT."BET FN Unified Vend Colour Lt" then
                        if VendorColour_LT.Get("Buy-from Vendor No.", "Vendor Colour Code") then begin
                            VendorColour_LT."Vendor Colour Description" := "Vendor Colour Description";
                            VendorColour_LT.Modify();
                        end;
                    if VendorColoursAssigned_LT.Get("Item No.", Colour, "Buy-from Vendor No.", "Vendor Colour Code") then begin
                        VendorColoursAssigned_LT."Vendor Colour Description" := "Vendor Colour Description";
                        VendorColoursAssigned_LT.Modify();
                    end;
                end;
            end;
        }
        field(92; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Total";
        }
        field(100; "Document Class"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Class';
            Editable = false;
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(101; "Size Line Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Line Line No.';
            Editable = false;
        }
        field(103; "Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
            Editable = false;
        }
        field(106; "Line Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Discount %';
            Editable = false;
        }
        field(108; Prefacing; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Prefacing';
            Editable = false;
        }
        field(401; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 401);
            end;
        }
        field(402; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 402);
            end;
        }
        field(403; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 403);
            end;
        }
        field(404; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 404);
            end;
        }
        field(405; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 405);
            end;
        }
        field(406; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 406);
            end;
        }
        field(407; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 407);
            end;
        }
        field(408; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 408);
            end;
        }
        field(409; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 409);
            end;
        }
        field(410; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 410);
            end;
        }
        field(411; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 411);
            end;
        }
        field(412; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 412);
            end;
        }
        field(413; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 413);
            end;
        }
        field(414; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 414);
            end;
        }
        field(415; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 415);
            end;
        }
        field(416; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 416);
            end;
        }
        field(417; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 417);
            end;
        }
        field(418; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 418);
            end;
        }
        field(419; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 419);
            end;
        }
        field(420; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, 420);
            end;
        }
        field(421; "Field 21"; Code[10])
        {

            Caption = 'Size 21';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 21"));//FN ROP 11.06.18
            end;
        }
        field(422; "Field 22"; Code[10])
        {

            Caption = 'Size 22';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 22"));//FN ROP 11.06.18
            end;
        }
        field(423; "Field 23"; Code[10])
        {

            Caption = 'Size 23';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 23"));//FN ROP 11.06.18
            end;
        }
        field(424; "Field 24"; Code[10])
        {

            Caption = 'Size 24';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 24"));//FN ROP 11.06.18
            end;
        }
        field(425; "Field 25"; Code[10])
        {

            Caption = 'Size 25';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 25"));//FN ROP 11.06.18
            end;
        }
        field(426; "Field 26"; Code[10])
        {

            Caption = 'Size 26';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 26"));//FN ROP 11.06.18
            end;
        }
        field(427; "Field 27"; Code[10])
        {

            Caption = 'Size 27';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 27"));//FN ROP 11.06.18
            end;
        }
        field(428; "Field 28"; Code[10])
        {

            Caption = 'Size 28';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 28"));//FN ROP 11.06.18
            end;
        }
        field(429; "Field 29"; Code[10])
        {

            Caption = 'Size 29';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 29"));//FN ROP 11.06.18
            end;
        }
        field(430; "Field 30"; Code[10])
        {

            Caption = 'Size 30';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 30"));//FN ROP 11.06.18
            end;
        }
        field(431; "Field 31"; Code[10])
        {

            Caption = 'Size 31';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 31"));//FN ROP 11.06.18
            end;
        }
        field(432; "Field 32"; Code[10])
        {

            Caption = 'Size 32';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 32"));//FN ROP 11.06.18
            end;
        }
        field(433; "Field 33"; Code[10])
        {

            Caption = 'Size 33';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 33"));//FN ROP 11.06.18
            end;
        }
        field(434; "Field 34"; Code[10])
        {

            Caption = 'Size 34';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 34"));//FN ROP 11.06.18
            end;
        }
        field(435; "Field 35"; Code[10])
        {

            Caption = 'Size 35';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 35"));//FN ROP 11.06.18
            end;
        }
        field(436; "Field 36"; Code[10])
        {

            Caption = 'Size 36';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 36"));//FN ROP 11.06.18
            end;
        }
        field(437; "Field 37"; Code[10])
        {

            Caption = 'Size 37';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 37"));//FN ROP 11.06.18
            end;
        }
        field(438; "Field 38"; Code[10])
        {

            Caption = 'Size 38';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 38"));//FN ROP 11.06.18
            end;
        }
        field(439; "Field 39"; Code[10])
        {

            Caption = 'Size 39';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 39"));//FN ROP 11.06.18
            end;
        }
        field(440; "Field 40"; Code[10])
        {

            Caption = 'Size 40';
            DataClassification = CustomerContent;
            TableRelation = IF ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            ELSE
            IF ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            begin
                TestCell(Rec, FieldNo("Field 40"));//FN ROP 11.06.18
            end;
        }
    }

    keys
    {
        key(Key1; "Document Class", "Document Type", "Document No.", "Item Category Code", "Item No.", "Assigned Order Line No.", "Entry No.")
        {
            Clustered = true;
            SumIndexFields = Number, "Total Qty.", Amount;
        }
        key(Key2; "Document Class", "Document Type", "Document No.", "Item No.", "Line Type", Colour)
        {
            SumIndexFields = Number, "Total Qty.", Amount;
        }
        key(Key3; "Entry No.")
        {
        }
        key(Key4; "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestField("Line Type", "Line Type"::"Qty.");
    end;

    trigger OnInsert()
    begin
        AddColourLine(xRec."Size Line Line No.", xRec);
    end;

    var
        TempOldPurchLine_GT: Record "Purchase Line" temporary;
        MatrixLineRef_GTR: RecordRef;
        MatrixLineRefSize_GTR: RecordRef;
        MatrixLineFieldRef_G: FieldRef;
        MatrixLineFieldRefSize_G: FieldRef;
        NewOrderLineNo_G: Integer;
        UseVendorColours_G: Boolean;
        Prefacing_G: Boolean;
        CurrentColour_G: Code[35];

    [Scope('OnPrem')]
    procedure UpdateLotQuantity(MatrixLine_PT: Record "BET FN Purchase Line Matrix")
    var
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
    begin
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Item Category Code", MatrixLine_PT."Item Category Code");
        MatrixLine_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
        MatrixLine_LT.SetRange("Lot Code", MatrixLine_PT."Lot Code");
        MatrixLine_LT.SetRange("Assigned Order Line No.", MatrixLine_PT."Assigned Order Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
        MatrixLine_LT.SetFilter(MatrixLine_LT."Entry No.", '<>%1', MatrixLine_PT."Entry No.");
        if MatrixLine_LT.Find('-') then
            repeat
                MatrixLine_LT."Lot Quantity" := MatrixLine_PT."Lot Quantity";
                MatrixLine_LT.Modify();
            until MatrixLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure AddColourLine(SizeLineNo_P: Integer; xLine_PT: Record "BET FN Purchase Line Matrix")
    var
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        LineNo_L: Integer;
    begin
        MatrixLineSize_LT.SetRange("Document Class", "Document Class");
        MatrixLineSize_LT.SetRange("Document Type", "Document Type");
        MatrixLineSize_LT.SetRange("Document No.", "Document No.");
        MatrixLineSize_LT.SetRange("Line Type", MatrixLineSize_LT."Line Type"::Size);
        MatrixLineSize_LT.SetRange("Entry No.", SizeLineNo_P);
        MatrixLineSize_LT.Find('-');

        if xLine_PT."Line Type" <> xLine_PT."Line Type"::"Qty." then begin
            MatrixLine_LT.Reset();
            MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
            MatrixLine_LT.SetRange("Document Type", MatrixLineSize_LT."Document Type");
            MatrixLine_LT.SetRange("Document No.", MatrixLineSize_LT."Document No.");
            MatrixLine_LT.SetRange("Item No.", MatrixLineSize_LT."Item No.");
            MatrixLine_LT.SetRange("Size Run", MatrixLineSize_LT."Size Run");
            MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
            if MatrixLine_LT.FindLast() then
                LineNo_L := MatrixLine_LT."Entry No." + 100
            else
                LineNo_L := MatrixLineSize_LT."Entry No." + 100;
        end else
            LineNo_L := "Entry No.";

        "Document Class" := "Document Class"::Purchase;
        "Document Type" := MatrixLineSize_LT."Document Type";
        "Document No." := MatrixLineSize_LT."Document No.";
        "Entry No." := LineNo_L;
        "Item Category Code" := MatrixLineSize_LT."Item Category Code";
        "Item No." := MatrixLineSize_LT."Item No.";
        "Assigned Order Line No." := MatrixLineSize_LT."Assigned Order Line No.";
        "Line Type" := MatrixLine_LT."Line Type"::"Qty.";
        "Size Run" := MatrixLineSize_LT."Size Run";
        "Size Line Line No." := MatrixLineSize_LT."Size Line Line No.";
        "Buy-from Vendor No." := MatrixLineSize_LT."Buy-from Vendor No.";
        "Vendor Item No." := MatrixLineSize_LT."Vendor Item No.";

        "Lot Quantity" := 1;
    end;

    [Scope('OnPrem')]
    procedure AddUp(MatrixLine_PT: Record "BET FN Purchase Line Matrix")
    var
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        SumMatrixLine_LT: Record "BET FN Purchase Line Matrix";
        EKMatrixLine_LT: Record "BET FN Purchase Line Matrix";
        EKMatrixLineRef_LTR: RecordRef;
        SumMatrixLineRef_LTR: RecordRef;
        EKMatrixLineFieldRef_L: FieldRef;
        SumMatrixLineFieldRef_L: FieldRef;
        FieldNo_L: Integer;
        xSizeLine_L: Integer;
        Quantity_L: Decimal;
        Total_L: Decimal;
        Amount_L: Decimal;
        FieldSum_L: Decimal;
        LineTotal_L: Decimal;
        LineAmount_L: Decimal;
        UnitCost_L: Decimal;
    begin
        // Column Sum
        SumMatrixLine_LT.Reset();
        SumMatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        SumMatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        SumMatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        SumMatrixLine_LT.SetRange("Line Type", SumMatrixLine_LT."Line Type"::Total);
        if SumMatrixLine_LT.Find('-') then
            repeat
                SumMatrixLineRef_LTR.GetTable(SumMatrixLine_LT);
                //FN ROP 11.06.18...
                for FieldNo_L := FieldNo("Field 1") to FieldNo("Field 40") do begin
                    //statt:FOR FieldNo_L := 401 TO 420 do begin
                    // ...FN ROP 11.06.18
                    SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(FieldNo_L);
                    SumMatrixLineFieldRef_L.Value('');
                end;
                SumMatrixLineRef_LTR.Modify();
            until SumMatrixLine_LT.Next() = 0;

        // Price Line
        EKMatrixLine_LT.Reset();
        EKMatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        EKMatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        EKMatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        EKMatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Unit Cost");

        // Calc Sums
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
        if MatrixLine_LT.Find('-') then
            repeat
                SumMatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
                SumMatrixLine_LT.Find('-');
                SumMatrixLineRef_LTR.GetTable(SumMatrixLine_LT);

                EKMatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
                EKMatrixLine_LT.Find('-');
                EKMatrixLineRef_LTR.GetTable(EKMatrixLine_LT);

                MatrixLineRef_GTR.GetTable(MatrixLine_LT);
                if xSizeLine_L <> MatrixLine_LT."Size Line Line No." then begin
                    Clear(Total_L);
                    Clear(Amount_L);
                end;
                Clear(LineTotal_L);
                Clear(LineAmount_L);

                xSizeLine_L := MatrixLine_LT."Size Line Line No.";

                //FN ROP 11.06.18...
                for FieldNo_L := FieldNo("Field 1") to FieldNo("Field 40") do begin
                    //statt:FOR FieldNo_L := 401 TO 420 do begin
                    // ...FN ROP 11.06.18
                    SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(FieldNo_L);
                    MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                    if not Evaluate(Quantity_L, Format(MatrixLineFieldRef_G.Value())) then
                        Quantity_L := 0;

                    if not Evaluate(FieldSum_L, Format(SumMatrixLineFieldRef_L.Value())) then
                        FieldSum_L := 0;

                    if (FieldSum_L + Quantity_L) <> 0 then
                        SumMatrixLineFieldRef_L.Value(Format(FieldSum_L + Quantity_L))
                    else
                        SumMatrixLineFieldRef_L.Value('');

                    EKMatrixLineFieldRef_L := EKMatrixLineRef_LTR.Field(FieldNo_L);
                    if not Evaluate(UnitCost_L, Format(EKMatrixLineFieldRef_L.Value())) then
                        UnitCost_L := 0;

                    Total_L := Total_L + Quantity_L * MatrixLine_LT."Lot Quantity";
                    Amount_L := Amount_L + (Quantity_L * UnitCost_L * MatrixLine_LT."Lot Quantity");
                    LineTotal_L := LineTotal_L + Quantity_L * MatrixLine_LT."Lot Quantity";
                    LineAmount_L := LineAmount_L + (Quantity_L * UnitCost_L * MatrixLine_LT."Lot Quantity");

                end;

                SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(SumMatrixLine_LT.FieldNo("Total Qty."));
                SumMatrixLineFieldRef_L.Value(Total_L);
                SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(SumMatrixLine_LT.FieldNo(Amount));
                SumMatrixLineFieldRef_L.Value(Amount_L);
                SumMatrixLineRef_LTR.Modify();

                MatrixLine_LT."Total Qty." := LineTotal_L;
                MatrixLine_LT.Amount := LineAmount_L;
                MatrixLine_LT.Modify();
            until MatrixLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateLines(PurchLine_PT: Record "Purchase Line"; Prefacing_P: Boolean)
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        PurchLine_LT: Record "Purchase Line";
        PurchHeader_LT: Record "Purchase Header";
        Item_LT: Record Item;
        Vendor_LT: Record Vendor;
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        RecordRef_LRR: RecordRef;
        SizeLineNo_L: Integer;
        LineNo_L: Integer;
        NoSizeRunFoundErr: Label 'No Size Run to Item %1 found.', Comment = '%1';
    begin
        PurchLine_PT.TestField(Type, PurchLine_PT.Type::Item);
        PurchLine_PT.TestField("No.");
        Clear(SizeLineNo_L);

        // Fashion beterna SFI 29.06.18 ...
        Prefacing_G := Prefacing_P;
        CurrentColour_G := PurchLine_PT."BET FN Colour";
        // ... Fashion beterna SFI 29.06.18

        PurchHeader_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.");
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
        MatrixLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        MatrixLine_LT.DeleteAll();

        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_PT.Type::Item);
        if not Prefacing_P then
            PurchLine_LT.SetFilter("No.", '<>%1', '')
        else
            PurchLine_LT.SetRange("No.", PurchLine_PT."No.");
        PurchLine_LT.SetRange("BET FN Lot Code", PurchLine_PT."BET FN Lot Code");
        if PurchLine_LT.Find('-') then
            repeat
                SizeRunsAssigned_LT.Reset();
                SizeRunsAssigned_LT.SetCurrentKey("Item No.");
                SizeRunsAssigned_LT.SetRange("Item No.", PurchLine_LT."No.");

                if PurchLine_LT."BET FN Size Run" <> '' then
                    SizeRunsAssigned_LT.SetRange("Size Run", PurchLine_LT."BET FN Size Run");

                if SizeRunsAssigned_LT.Find('-') then
                    repeat
                        // Size Line
                        MatrixLine_LT.Reset();
                        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
                        MatrixLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
                        MatrixLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
                        MatrixLine_LT.SetRange("Item No.", PurchLine_LT."No.");
                        MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::Size);
                        if PurchLine_LT."BET FN Lot Code" <> '' then
                            MatrixLine_LT.SetRange("Lot Code", PurchLine_LT."BET FN Lot Code");
                        if MatrixLine_LT.IsEmpty() then begin

                            SizeLineNo_L := SizeLineNo_L + 10000;
                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
                            MatrixLine_LT."Vendor Item No." := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Size;
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT."Lot Code" := PurchLine_LT."BET FN Lot Code";
                            MatrixLine_LT.Prefacing := Prefacing_P;
                            MatrixLine_LT.Insert();
                            GetSizes(MatrixLine_LT, SizeRunsAssigned_LT);

                            //FN ROP 27.06.18...
                            Clear(MatrixMgt_LC);
                            if MatrixMgt_LC.GetPurchLineMatrixValueForSizeTranslation(PurchLine_LT, RecordRef_LRR, Item_LT, SizeLineNo_L, Vendor_LT) then begin
                                LineNo_L := SizeLineNo_L;
                                MatrixMgt_LC.SetReferenceSizesPurch(RecordRef_LRR, MatrixLine_LT, Item_LT, LineNo_L, Vendor_LT."Country/Region Code");
                            end;
                            // ...FN ROP 27.06.18

                            if PurchLine_LT."BET FN Lot Code" = '' then
                                CreateColourLines(PurchLine_LT, SizeRunsAssigned_LT, SizeLineNo_L)
                            else
                                CreateColourLinesFromLot(PurchLine_LT, SizeRunsAssigned_LT, SizeLineNo_L);

                            // PreisZeilen
                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9995;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Vendor Item No." := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Unit Cost";
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9996;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
                            MatrixLine_LT."Vendor Item No." := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Gross Sales Price";
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9997;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
                            MatrixLine_LT."Vendor Item No." := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Label Price";
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9998;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
                            MatrixLine_LT."Vendor Item No." := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Total;
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            // USC ???
                            //BEDAV CLI 10.08.15 ..
                            //          MatrixLine_LT.Reset();
                            //          MatrixLine_LT.SetRange("Document Class",MatrixLine_LT."Document Class"::Purchase);
                            //          MatrixLine_LT.SetRange("Document Type",PurchLine_PT."Document Type");
                            //          MatrixLine_LT.SetRange("Document No.",PurchLine_PT."Document No.");
                            //          MatrixLine_LT.SetRange("Item No.",PurchLine_PT."No.");
                            //          MatrixLine_LT.SetRange("Line Type",MatrixLine_LT."Line Type"::"Qty.");
                            //          MatrixLine_LT.SetRange(Colour,PurchLine_PT.Colour);
                            //          MatrixLine_LT.Find('-');
                            //.. BEDAV CLI 10.08.15

                            PickPrice(MatrixLine_LT, PurchLine_PT);
                            MatrixLine_LT.AddUp(MatrixLine_LT);

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9999;
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Space;
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();
                        end;
                    until SizeRunsAssigned_LT.Next() = 0
                else
                    Error(NoSizeRunFoundErr, PurchLine_LT."No.");
            until PurchLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetSizes(var MatrixLine_PT: Record "BET FN Purchase Line Matrix"; SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned")
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        FieldNo_L: Integer;
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
        if SizesAssigned_LT.Find('-') then begin
            //FN ROP 11.06.18...
            FieldNo_L := MatrixLine_PT.FieldNo("Field 1");
            //statt:FieldNo_L := 401;
            // ...FN ROP 11.06.18

            MatrixLineRef_GTR.GetTable(MatrixLine_PT);
            repeat
                MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                MatrixLineFieldRef_G.Value(SizesAssigned_LT.Size);
                FieldNo_L := FieldNo_L + 1;
            until SizesAssigned_LT.Next() = 0;
        end;
        MatrixLineRef_GTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure CreateColourLinesFromLot(var PurchLine_PT: Record "Purchase Line"; var SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; LineNo_P: Integer)
    var
        LotLines_LT: Record "BET FN Lot Line";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeLineNo_L: Integer;
    begin
        SizeLineNo_L := LineNo_P;

        // Mengen/Farben Line
        LotLines_LT.Reset();
        LotLines_LT.SetRange("Item No.", PurchLine_PT."No.");
        LotLines_LT.SetRange("Lot Code", PurchLine_PT."BET FN Lot Code");
        LotLines_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
        LotLines_LT.SetRange("Line Type", LotLines_LT."Line Type"::Colour);
        if LotLines_LT.Find('-') then
            repeat
                ColoursAssigned_LT.Get(LotLines_LT."Item No.", LotLines_LT.Colour);

                MatrixLine_LT.Reset();
                MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
                MatrixLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
                MatrixLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
                MatrixLine_LT.SetRange("Item No.", PurchLine_PT."No.");
                MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
                MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
                MatrixLine_LT.SetRange(Colour, LotLines_LT.Colour);
                if not MatrixLine_LT.Find('-') then begin
                    LineNo_P := LineNo_P + 100;
                    MatrixLine_LT.Init();
                    MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                    MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                    MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                    MatrixLine_LT."Entry No." := LineNo_P;
                    MatrixLine_LT."Item Category Code" := PurchLine_PT."Item Category Code";
                    MatrixLine_LT."Item No." := PurchLine_PT."No.";
                    MatrixLine_LT."Lot Code" := PurchLine_PT."BET FN Lot Code";
                    MatrixLine_LT."Lot Quantity" := PurchLine_PT."BET FN Lot Quantity";
                    MatrixLine_LT."Buy-from Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                    MatrixLine_LT."Vendor Item No." := PurchLine_PT."Vendor Item No.";
                    MatrixLine_LT."Statistic Colour Code" := PurchLine_PT."BET FN Statistic Colour Code";  // BEDAV USC 05.11.15
                    MatrixLine_LT."Colour Description" := PurchLine_PT."BET FN Colour Description";  // BEDAV USC 05.11.15
                    MatrixLine_LT."Vendor Colour Code" := PurchLine_PT."BET FN Vendor Colour Code";  // BEDAV USC 05.11.15
                    MatrixLine_LT."Vendor Colour Description" := PurchLine_PT."BET FN Vendor Colour Desc";  // BEDAV USC 05.11.15
                    MatrixLine_LT."Assigned Order Line No." := PurchLine_PT."Line No.";
                    MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Qty.";
                    MatrixLine_LT.Colour := LotLines_LT.Colour;
                    MatrixLine_LT."Size Run" := SizeRunsAssigned_PT."Size Run";
                    MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                    MatrixLine_LT."Field 1" := LotLines_LT."Field 1";
                    MatrixLine_LT."Field 2" := LotLines_LT."Field 2";
                    MatrixLine_LT."Field 3" := LotLines_LT."Field 3";
                    MatrixLine_LT."Field 4" := LotLines_LT."Field 4";
                    MatrixLine_LT."Field 5" := LotLines_LT."Field 5";
                    MatrixLine_LT."Field 6" := LotLines_LT."Field 6";
                    MatrixLine_LT."Field 7" := LotLines_LT."Field 7";
                    MatrixLine_LT."Field 8" := LotLines_LT."Field 8";
                    MatrixLine_LT."Field 9" := LotLines_LT."Field 9";
                    MatrixLine_LT."Field 10" := LotLines_LT."Field 10";
                    MatrixLine_LT."Field 11" := LotLines_LT."Field 11";//FN ROP 11.06.18...LotLines_LT."Field 14";
                    MatrixLine_LT."Field 12" := LotLines_LT."Field 12";//FN ROP 11.06.18...LotLines_LT."Field 15";
                    MatrixLine_LT."Field 13" := LotLines_LT."Field 13";//FN ROP 11.06.18...LotLines_LT."Field 16";
                    MatrixLine_LT."Field 14" := LotLines_LT."Field 14";//FN ROP 11.06.18...LotLines_LT."Field 17";
                    MatrixLine_LT."Field 15" := LotLines_LT."Field 15";//FN ROP 11.06.18...LotLines_LT."Field 18";
                    MatrixLine_LT."Field 16" := LotLines_LT."Field 16";//FN ROP 11.06.18...LotLines_LT."Field 19";
                    MatrixLine_LT."Field 17" := LotLines_LT."Field 17";//FN ROP 11.06.18...LotLines_LT."Field 20";
                    MatrixLine_LT."Field 18" := LotLines_LT."Field 18";
                    MatrixLine_LT."Field 19" := LotLines_LT."Field 19";
                    MatrixLine_LT."Field 20" := LotLines_LT."Field 20";

                    //FN ROP 11.06.18...
                    MatrixLine_LT."Field 21" := LotLines_LT."Field 21";
                    MatrixLine_LT."Field 22" := LotLines_LT."Field 22";
                    MatrixLine_LT."Field 23" := LotLines_LT."Field 23";
                    MatrixLine_LT."Field 24" := LotLines_LT."Field 24";
                    MatrixLine_LT."Field 25" := LotLines_LT."Field 25";
                    MatrixLine_LT."Field 26" := LotLines_LT."Field 26";
                    MatrixLine_LT."Field 27" := LotLines_LT."Field 27";
                    MatrixLine_LT."Field 28" := LotLines_LT."Field 28";
                    MatrixLine_LT."Field 29" := LotLines_LT."Field 29";
                    MatrixLine_LT."Field 30" := LotLines_LT."Field 30";
                    MatrixLine_LT."Field 31" := LotLines_LT."Field 31";
                    MatrixLine_LT."Field 32" := LotLines_LT."Field 32";
                    MatrixLine_LT."Field 33" := LotLines_LT."Field 33";
                    MatrixLine_LT."Field 34" := LotLines_LT."Field 34";
                    MatrixLine_LT."Field 35" := LotLines_LT."Field 35";
                    MatrixLine_LT."Field 36" := LotLines_LT."Field 36";
                    MatrixLine_LT."Field 37" := LotLines_LT."Field 37";
                    MatrixLine_LT."Field 38" := LotLines_LT."Field 38";
                    MatrixLine_LT."Field 39" := LotLines_LT."Field 39";
                    MatrixLine_LT."Field 40" := LotLines_LT."Field 40";
                    // ...FN ROP 11.06.18

                    MatrixLine_LT.Insert();
                    PickQuantity(MatrixLine_LT, PurchLine_PT);
                end;
            until LotLines_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateColourLines(var PurchLine_PT: Record "Purchase Line"; var SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; LineNo_P: Integer)
    var
        PurchLineColour_LT: Record "Purchase Line";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        ShowLine_L: Boolean;
        SizeLineNo_L: Integer;
    begin
        SizeLineNo_L := LineNo_P;

        // Mengen/Farben Line
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");

        if CurrentColour_G <> '' then
            ColoursAssigned_LT.SetRange("Colour Code", CurrentColour_G);

        if ColoursAssigned_LT.Find('-') then
            repeat
                // kontrolliere, ob Farbe in Einkaufszeile vorkommt, sonst keine Anzeige
                ShowLine_L := true;
                if not Prefacing_G then begin // Fashion beterna SFI 29.06.18
                    PurchLineColour_LT.Reset();
                    PurchLineColour_LT.SetRange("Document Type", PurchLine_PT."Document Type");
                    PurchLineColour_LT.SetRange("Document No.", PurchLine_PT."Document No.");
                    PurchLineColour_LT.SetRange(Type, PurchLine_PT.Type::Item);
                    PurchLineColour_LT.SetRange("No.", PurchLine_PT."No.");
                    PurchLineColour_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                    if PurchLineColour_LT.IsEmpty() then
                        ShowLine_L := false;
                end;// Fashion beterna SFI 29.06.18

                if ShowLine_L then begin
                    MatrixLine_LT.Reset();
                    MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
                    MatrixLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
                    MatrixLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
                    MatrixLine_LT.SetRange("Item No.", PurchLine_PT."No.");
                    MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
                    MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
                    MatrixLine_LT.SetRange(Colour, ColoursAssigned_LT."Colour Code");
                    if not MatrixLine_LT.Find('-') then begin
                        LineNo_P := LineNo_P + 99;
                        MatrixLine_LT.Init();
                        MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                        MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                        MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                        MatrixLine_LT."Entry No." := LineNo_P;
                        MatrixLine_LT."Item Category Code" := PurchLine_PT."Item Category Code";
                        MatrixLine_LT."Item No." := PurchLine_PT."No.";
                        MatrixLine_LT."Lot Code" := PurchLine_PT."BET FN Lot Code";
                        MatrixLine_LT."Lot Quantity" := 1;
                        MatrixLine_LT."Buy-from Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                        MatrixLine_LT."Vendor Item No." := PurchLine_PT."Vendor Item No.";
                        MatrixLine_LT."Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
                        MatrixLine_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        MatrixLine_LT."Assigned Order Line No." := PurchLine_PT."Line No.";
                        MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Source Qty.";
                        MatrixLine_LT.Colour := ColoursAssigned_LT."Colour Code";
                        MatrixLine_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        //BEDAV CLI 22.09.15 ..
                        if UseVendorColours_G then begin
                            VendorColoursAssigned_LT.Reset();
                            VendorColoursAssigned_LT.SetRange("Item No.", MatrixLine_LT."Item No.");
                            VendorColoursAssigned_LT.SetRange("Colour Code", MatrixLine_LT.Colour);
                            VendorColoursAssigned_LT.SetRange("Vendor No.", MatrixLine_LT."Buy-from Vendor No.");
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                MatrixLine_LT."Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                                MatrixLine_LT."Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                            end else begin
                                MatrixLine_LT."Vendor Colour Code" := '';
                                MatrixLine_LT."Vendor Colour Description" := '';
                            end;
                        end;
                        //.. BEDAV CLI 22.09.15
                        MatrixLine_LT."Size Run" := SizeRunsAssigned_PT."Size Run";
                        MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                        MatrixLine_LT.Insert();
                        PickQuantity(MatrixLine_LT, PurchLine_PT);

                        LineNo_P := LineNo_P + 100;
                        MatrixLine_LT.Init();
                        MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                        MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                        MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                        MatrixLine_LT."Entry No." := LineNo_P;
                        MatrixLine_LT."Item Category Code" := PurchLine_PT."Item Category Code";
                        MatrixLine_LT."Item No." := PurchLine_PT."No.";
                        MatrixLine_LT."Lot Code" := PurchLine_PT."BET FN Lot Code";
                        MatrixLine_LT."Lot Quantity" := 1;
                        MatrixLine_LT."Buy-from Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                        MatrixLine_LT."Vendor Item No." := PurchLine_PT."Vendor Item No.";
                        MatrixLine_LT."Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
                        MatrixLine_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        MatrixLine_LT."Assigned Order Line No." := PurchLine_PT."Line No.";
                        MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Qty.";
                        MatrixLine_LT.Colour := ColoursAssigned_LT."Colour Code";
                        MatrixLine_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        //BEDAV CLI 22.09.15 ..
                        if UseVendorColours_G then
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                MatrixLine_LT."Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                                MatrixLine_LT."Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                            end else begin
                                MatrixLine_LT."Vendor Colour Code" := '';
                                MatrixLine_LT."Vendor Colour Description" := '';
                            end;
                        //.. BEDAV CLI 22.09.15
                        MatrixLine_LT."Size Run" := SizeRunsAssigned_PT."Size Run";
                        MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                        MatrixLine_LT.Insert();
                        PickQuantity(MatrixLine_LT, PurchLine_PT);
                    end;
                end;
            until ColoursAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure DisbandMatrixlineOrder(MatrixLine_PT: Record "BET FN Purchase Line Matrix")
    var
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        OrderLine_LT: Record "Purchase Line";
        MatrixLineRefEKPrice_LTR: RecordRef;
        MatrixLineRefVKPrice_LTR: RecordRef;
        MatrixLineRefLPrice_LTR: RecordRef;
        MatrixLineFieldEKRefPrice_L: FieldRef;
        MatrixLineFieldVKRefPrice_L: FieldRef;
        MatrixLineFieldLRefPrice_L: FieldRef;
        FieldNo_L: Integer;
        Quantity_L: Decimal;
        DirectCost_L: Decimal;
        VKPrice_L: Decimal;
        LPrice_L: Decimal;
    begin
        MatrixLine_PT.TestField("Document Class", MatrixLine_PT."Document Class"::Purchase);
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
        if MatrixLine_LT.Find('-') then
            repeat
                // Die ursprünglichen Orderzeilen müssen zwischengespeichert werden
                if OrderLine_LT.Get(MatrixLine_LT."Document Type", MatrixLine_LT."Document No.", MatrixLine_LT."Assigned Order Line No.")
                then
                    if not TempOldPurchLine_GT.Get(
                    MatrixLine_LT."Document Type", MatrixLine_LT."Document No.", MatrixLine_LT."Assigned Order Line No.") then begin
                        TempOldPurchLine_GT.Init();
                        TempOldPurchLine_GT := OrderLine_LT;
                        TempOldPurchLine_GT.Insert();
                    end;
            until MatrixLine_LT.Next() = 0;
        MatrixLine_LT.Find('-');
        repeat
            MatrixLineSize_LT.SetRange("Document Class", MatrixLine_LT."Document Class");
            MatrixLineSize_LT.SetRange("Document Type", MatrixLine_LT."Document Type");
            MatrixLineSize_LT.SetRange("Document No.", MatrixLine_LT."Document No.");
            MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_LT."Size Line Line No.");
            MatrixLineSize_LT.Find('-');
            MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

            // Unit Cost Line
            MatrixLine_PT.SetRange("Document Class", MatrixLine_LT."Document Class");
            MatrixLine_PT.SetRange("Document Type", MatrixLine_LT."Document Type");
            MatrixLine_PT.SetRange("Document No.", MatrixLine_LT."Document No.");
            MatrixLine_PT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
            MatrixLine_PT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Unit Cost");
            MatrixLine_PT.Find('-');
            MatrixLineRefEKPrice_LTR.GetTable(MatrixLine_PT);

            // Unit Price Line
            MatrixLine_PT.SetRange("Document Class", MatrixLine_LT."Document Class");
            MatrixLine_PT.SetRange("Document Type", MatrixLine_LT."Document Type");
            MatrixLine_PT.SetRange("Document No.", MatrixLine_LT."Document No.");
            MatrixLine_PT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
            MatrixLine_PT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Gross Sales Price");
            MatrixLine_PT.Find('-');
            MatrixLineRefVKPrice_LTR.GetTable(MatrixLine_PT);

            // LabelPrice Line
            MatrixLine_PT.SetRange("Document Class", MatrixLine_LT."Document Class");
            MatrixLine_PT.SetRange("Document Type", MatrixLine_LT."Document Type");
            MatrixLine_PT.SetRange("Document No.", MatrixLine_LT."Document No.");
            MatrixLine_PT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
            MatrixLine_PT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Label Price");
            MatrixLine_PT.Find('-');
            MatrixLineRefLPrice_LTR.GetTable(MatrixLine_PT);

            MatrixLineRef_GTR.GetTable(MatrixLine_LT);

            //FN ROP 11.06.18...
            for FieldNo_L := MatrixLine_PT.FieldNo("Field 1") to MatrixLine_PT.FieldNo("Field 40") do begin
                //statt:FOR FieldNo_L := 401 TO 420 do begin
                // ...FN ROP 11.06.18
                MatrixLineFieldRefSize_G := MatrixLineRef_GTR.Field(FieldNo_L);
                Clear(Quantity_L);

                if not Evaluate(Quantity_L, Format(MatrixLineFieldRefSize_G.Value())) then
                    Quantity_L := 0;
                if Quantity_L >= 0 then begin
                    MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
                    MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldLRefPrice_L := MatrixLineRefLPrice_LTR.Field(FieldNo_L);

                    if not Evaluate(DirectCost_L, Format(MatrixLineFieldEKRefPrice_L.Value())) then
                        Clear(DirectCost_L);
                    if not Evaluate(VKPrice_L, Format(MatrixLineFieldVKRefPrice_L.Value())) then
                        Clear(VKPrice_L);
                    if not Evaluate(LPrice_L, Format(MatrixLineFieldLRefPrice_L.Value())) then
                        Clear(LPrice_L);

                    WriteOrderline(MatrixLine_LT, MatrixLineSize_LT, Quantity_L, Format(MatrixLineFieldRefSize_G.Value()),
                        DirectCost_L, VKPrice_L, LPrice_L, true);
                end;
            end;
            // delete Assigned OrderLine
            if OrderLine_LT.Get(MatrixLineSize_LT."Document Type",
                                MatrixLineSize_LT."Document No.",
                                MatrixLineSize_LT."Assigned Order Line No.") and
              ((OrderLine_LT."BET FN Colour" = '') or
              (OrderLine_LT."BET FN Size Run" = '') or
              (OrderLine_LT."BET FN Size" = ''))
            then
                OrderLine_LT.Delete();
        until MatrixLine_LT.Next() = 0;

        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        if not MatrixLine_LT.IsEmpty() then  // USC
            MatrixLine_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure FormatCell(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; FieldNo_P: Integer): Text[30]
    var
        MatrixLineRef_LTR: RecordRef;
        MatrixLineFieldRef_L: FieldRef;
        Number_L: Decimal;
    begin
        MatrixLineRef_LTR.GetTable(MatrixLine_PT);
        MatrixLineFieldRef_L := MatrixLineRef_LTR.Field(FieldNo_P);

        if not Evaluate(Number_L, Format(MatrixLineFieldRef_L.Value())) then
            exit(Format(MatrixLineFieldRef_L.Value()))
        else
            if MatrixLine_PT."Line Type" in [MatrixLine_PT."Line Type"::"Unit Cost",
                                             MatrixLine_PT."Line Type"::"Gross Sales Price",
                                             MatrixLine_PT."Line Type"::"Label Price"]
            then
                exit(Format(Number_L, 10, '<precision,2:5><Sign><Integer><Decimals>'))
            else
                if MatrixLine_PT."Line Type" <> MatrixLine_PT."Line Type"::"Qty." then
                    exit(Format(Number_L, 10, '<precision,2:2><Sign><Integer><Decimals>'))
                else
                    exit(Format(Number_L));

    end;

    [Scope('OnPrem')]
    procedure PickPrice(var MatrixLine_PT: Record "BET FN Purchase Line Matrix"; PurchLine_PT: Record "Purchase Line")
    var
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        PurchLine_LT: Record "Purchase Line";
        PurchaseHeader_LT: Record "Purchase Header";
        TempPurchLine2_LT: Record "Purchase Line" temporary;
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
        MatrixLineRefEKPrice_LTR: RecordRef;
        MatrixLineFieldEKRefPrice_L: FieldRef;
        MatrixLineRefVKPrice_LTR: RecordRef;
        MatrixLineFieldVKRefPrice_L: FieldRef;
        MatrixLineRefLPrice_LTR: RecordRef;
        MatrixLineFieldLRefPrice_L: FieldRef;
        FieldNo_L: Integer;
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", MatrixLine_PT."Item No.");
        PurchLine_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
        PurchLine_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);

        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

        // EK-Zeile
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_PT."Size Line Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Unit Cost");
        MatrixLine_LT.Find('-');
        MatrixLineRefEKPrice_LTR.GetTable(MatrixLine_LT);

        // VK-Zeile
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_PT."Size Line Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Gross Sales Price");
        MatrixLine_LT.Find('-');
        MatrixLineRefVKPrice_LTR.GetTable(MatrixLine_LT);

        // LabelPrice-Zeile
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_PT."Size Line Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Label Price");
        MatrixLine_LT.Find('-');
        MatrixLineRefLPrice_LTR.GetTable(MatrixLine_LT);

        MatrixLineRef_GTR.GetTable(MatrixLine_PT);

        //FN ROP 11.06.18...
        for FieldNo_L := MatrixLine_LT.FieldNo("Field 1") to MatrixLine_LT.FieldNo("Field 40") do begin
            //statt:FOR FieldNo_L := 401 TO 420 do begin
            // ...FN ROP 11.06.18
            MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
            if Format(MatrixLineFieldRefSize_G.Value()) <> '' then begin
                PurchLine_LT.SetRange("BET FN Size", Format(MatrixLineFieldRefSize_G.Value()));
                if PurchLine_LT.Find('-') then begin
                    MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldEKRefPrice_L.Value(Format(PurchLine_LT."Direct Unit Cost", 10, '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldVKRefPrice_L.Value(Format(PurchLine_LT."BET FN Gross Sales Price LCY", 10,
                                                           '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldLRefPrice_L := MatrixLineRefLPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldLRefPrice_L.Value(Format(PurchLine_LT."BET FN Label Price LCY", 10, '<precision,2:2><Sign><Integer><Decimals>'));

                end else begin  // Pick new Price
                    TempPurchLine2_LT.Reset();
                    TempPurchLine2_LT.Init();
                    TempPurchLine2_LT.SuspendStatusCheck(true);
                    TempPurchLine2_LT := PurchLine_PT;
                    TempPurchLine2_LT."Line No." := 0;
                    // set all Quantities 0
                    TempPurchLine2_LT.Quantity := 0;
                    TempPurchLine2_LT."Outstanding Quantity" := 0;
                    TempPurchLine2_LT."Qty. to Invoice" := 0;
                    TempPurchLine2_LT."Qty. to Receive" := 0;
                    TempPurchLine2_LT."Qty. Rcd. Not Invoiced" := 0;
                    TempPurchLine2_LT."Quantity Received" := 0;
                    TempPurchLine2_LT."Quantity Invoiced" := 0;
                    TempPurchLine2_LT."Quantity (Base)" := 0;
                    TempPurchLine2_LT."Outstanding Qty. (Base)" := 0;
                    TempPurchLine2_LT."Qty. to Invoice (Base)" := 0;
                    TempPurchLine2_LT."Qty. to Receive (Base)" := 0;
                    TempPurchLine2_LT."Qty. Rcd. Not Invoiced (Base)" := 0;
                    TempPurchLine2_LT."Qty. Received (Base)" := 0;
                    TempPurchLine2_LT."Qty. Invoiced (Base)" := 0;
                    TempPurchLine2_LT."Return Qty. to Ship" := 0;
                    TempPurchLine2_LT."Return Qty. to Ship (Base)" := 0;
                    TempPurchLine2_LT."Return Qty. Shipped Not Invd." := 0;
                    TempPurchLine2_LT."Ret. Qty. Shpd Not Invd.(Base)" := 0;
                    TempPurchLine2_LT."Return Qty. Shipped" := 0;
                    TempPurchLine2_LT."Return Qty. Shipped (Base)" := 0;
                    TempPurchLine2_LT."Reserved Quantity" := 0;
                    TempPurchLine2_LT."Reserved Qty. (Base)" := 0;
                    TempPurchLine2_LT."Whse. Outstanding Qty. (Base)" := 0;
                    TempPurchLine2_LT."Qty. to Assign" := 0;
                    TempPurchLine2_LT."Qty. Assigned" := 0;

                    TempPurchLine2_LT."Variant Code" := '';
                    TempPurchLine2_LT.Validate("No.", MatrixLine_PT."Item No.");
                    TempPurchLine2_LT."BET FN Size Run" := MatrixLine_PT."Size Run";
                    TempPurchLine2_LT."BET FN Colour" := MatrixLine_PT.Colour;
                    TempPurchLine2_LT."BET FN Size" := Format(MatrixLineFieldRefSize_G.Value());

                    //BEDAV CLI 13.08.15 ..
                    //TempPurchLine2_LT.Validate(Size);
                    //.. BEDAV CLI 13.08.15

                    // !!! Funktion gibt es nicht mehr: TempPurchLine2_LT.UpdateDirectUnitCost(TempPurchLine2_LT.FieldNo(Size));   // wg. EK-Übergrößen

                    //BEDAV HW 10.11.15...
                    //      TempPurchLine2_LT.Validate(Size);
                    //      TempPurchLine2_LT."Gross Sales Price (LCY)" := SalesPriceCalcMgt_LC.GetGrossSalesPriceForLocation_FN(
                    //                                                                              TempPurchLine2_LT.Type,
                    //                                                                              TempPurchLine2_LT."No.",
                    //                                                                              TempPurchLine2_LT."Variant Code",
                    //                                                                              TempPurchLine2_LT."Location Code",
                    //                                                                              TempPurchLine2_LT."Expected Receipt Date");
                    //      IF TempPurchLine2_LT."Gross Sales Price (LCY)" > 0 THEN
                    //        TempPurchLine2_LT.Validate("Gross Sales Price (LCY)");
                    //...HB HW 10.11.15
                    // beterna CLI 06.08.19...
                    // TempPurchLine2_LT.CalcGrossSalesPrice_FN();                       // wg. VK-Übergrößen
                    PurchaseLineFunctions_LC.CalcGrossSalesPrice_FN(TempPurchLine2_LT);  // wg. VK-Übergrößen
                                                                                         // ...beterna CLI 06.08.19

                    MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldEKRefPrice_L.Value(Format(TempPurchLine2_LT."Direct Unit Cost", 10,
                                                           '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldVKRefPrice_L.Value(Format(TempPurchLine2_LT."BET FN Gross Sales Price LCY", 10,
                                                             '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldLRefPrice_L := MatrixLineRefLPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldLRefPrice_L.Value(Format(TempPurchLine2_LT."BET FN Label Price LCY", 10, '<precision,2:2><Sign><Integer><Decimals>')
              );

                end;
            end;
        end;

        MatrixLineRefEKPrice_LTR.Modify();
        MatrixLineRefVKPrice_LTR.Modify();
        MatrixLineRefLPrice_LTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure PickQuantity(var MatrixLine_PT: Record "BET FN Purchase Line Matrix"; PurchLine_PT: Record "Purchase Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Vendor_LT: Record Vendor;
        ItemVariant_LT: Record "Item Variant";
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        PurchLine_LT: Record "Purchase Line";
        FieldNo_L: Integer;
        TempLotQty_L: Decimal;
        TempTotalQty_L: Decimal;
        SizeCode_L: Code[10];
        LotConsistency_L: Boolean;
        LineNotFoundErr: Label 'Line not found with Lot Code %1 Colour %2 Size%3.', Comment = '%1 %2 %3';
        QuantityNotLotQuantityErr: Label 'Quantity <> Lot Quantity (Base) * Lot Quantity.';
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", MatrixLine_PT."Item No.");
        PurchLine_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
        PurchLine_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
        PurchLine_LT.SetRange("BET FN Lot Code", MatrixLine_PT."Lot Code");
        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.SetRange("Line Type", MatrixLine_PT."Line Type"::Size);
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

        MatrixLineRef_GTR.GetTable(MatrixLine_PT);

        //BEDAV CLI 07.08.15 ..
        FashionSetup_LT.Get();
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
        ItemVariant_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
        ItemVariant_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
        //.. BEDAV CLI 07.08.15

        //FN ROP 11.06.18...
        for FieldNo_L := MatrixLine_PT.FieldNo("Field 1") to MatrixLine_PT.FieldNo("Field 40") do begin
            //statt:FOR FieldNo_L := MatrixLine_PT.FieldNo("Field 1") TO MatrixLine_PT.FieldNo("Field 20") do begin
            // ...FN ROP 11.06.18
            SizeCode_L := '';
            MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
            SizeCode_L := Format(MatrixLineFieldRefSize_G.Value());
            if SizeCode_L <> '' then begin
                PurchLine_LT.SetRange("BET FN Size", SizeCode_L);

                //BEDAV CLI 07.08.15 ..
                ItemVariant_LT.SetRange("BET FN Size", SizeCode_L);
                Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.");   // BEDAV USC 08.11.15
                if (ItemVariant_LT.IsEmpty()) and (Vendor_LT."BET FN Purch Only Allowd Vrnts") then begin
                    MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                    MatrixLineFieldRef_G.Value(Format(FashionSetup_LT."Symb. Invalid Variants Matrix"));
                end else begin
                    //.. BEDAV CLI 07.08.15

                    LotConsistency_L := CheckLotIncludesVariant(MatrixLine_PT, SizeCode_L);
                    if LotConsistency_L then
                        if not PurchLine_LT.Find('-') then
                            Error(LineNotFoundErr, MatrixLine_PT."Lot Code", MatrixLine_PT.Colour, SizeCode_L);

                    TempLotQty_L := PurchLine_LT."BET FN Lot Quantity";
                    if TempLotQty_L = 0 then
                        TempLotQty_L := 1;

                    if MatrixLineSize_LT.Prefacing then begin
                        PurchLine_LT.CalcSums(Quantity);
                        TempTotalQty_L := PurchLine_LT.Quantity;
                        MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                        if PurchLine_LT.Quantity <> 0 then
                            MatrixLineFieldRef_G.Value(Format(PurchLine_LT.Quantity / TempLotQty_L));
                    end else
                        if MatrixLine_PT."Line Type" = MatrixLine_PT."Line Type"::"Source Qty." then begin
                            PurchLine_LT.CalcSums("Outstanding Quantity");
                            TempTotalQty_L := PurchLine_LT."Outstanding Quantity";
                            MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                            if PurchLine_LT."Outstanding Quantity" <> 0 then
                                MatrixLineFieldRef_G.Value(Format(PurchLine_LT."Outstanding Quantity" / TempLotQty_L));
                        end else begin
                            PurchLine_LT.CalcSums("Qty. to Receive");
                            TempTotalQty_L := PurchLine_LT."Qty. to Receive";
                            MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                            if PurchLine_LT."Qty. to Receive" <> 0 then
                                MatrixLineFieldRef_G.Value(Format(PurchLine_LT."Qty. to Receive" / TempLotQty_L));
                        end;

                    if LotConsistency_L then
                        if TempTotalQty_L / TempLotQty_L <> PurchLine_LT."BET FN Lot Quantity Base" then
                            Error(QuantityNotLotQuantityErr);
                end;
            end;
        end;
        MatrixLineRef_GTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure TestCell(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; FieldNo_P: Integer)
    var
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        VendorColours_LT: Record "BET FN Vendor Colour";
        MatrixLineRef_LTR: RecordRef;
        MatrixLineFieldRef_L: FieldRef;
        Number_L: Decimal;
        SizeMustNotBeEmptyErr: Label 'Size must not be empty.';
        InputMustBeNumericErr: Label 'The Input must be numeric.';
    begin
        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);
        MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_P);

        if Format(MatrixLineFieldRefSize_G.Value()) = '' then
            Error(SizeMustNotBeEmptyErr);

        MatrixLineRef_LTR.GetTable(MatrixLine_PT);
        MatrixLineFieldRef_L := MatrixLineRef_LTR.Field(FieldNo_P);

        if not Evaluate(Number_L, Format(MatrixLineFieldRef_L.Value())) and (Format(MatrixLineFieldRef_L.Value()) <> '') then
            Error(InputMustBeNumericErr);

        if "Line Type" = "Line Type"::"Qty." then begin
            TestField(Colour);
            if UseVendorColours_G then
                // BEDAV USC 15.10.15...
                if not VendorColours_LT.Get("Buy-from Vendor No.", "Vendor Colour Code") then begin
                    VendorColours_LT."Vendor No." := "Buy-from Vendor No.";
                    VendorColours_LT."Vendor Colour Code" := "Vendor Colour Code";
                    VendorColours_LT."Vendor Colour Description" := "Vendor Colour Description";
                    VendorColours_LT."Colour Code" := Colour;
                    VendorColours_LT."Statistic Colour Code" := "Statistic Colour Code";
                    VendorColours_LT.Insert();
                end;
            // ...BEDAV USC 15.10.15
            if not ColoursAssigned_LT.Get("Item No.", Colour) then begin
                ColoursAssigned_LT.Init();
                ColoursAssigned_LT."Item No." := "Item No.";
                ColoursAssigned_LT."Colour Code" := Colour;
                ColoursAssigned_LT."Colour Description" := "Colour Description";
                ColoursAssigned_LT."Statistic Colour Code" := "Statistic Colour Code";  // BEDAV USC 15.10.15
                ColoursAssigned_LT.Insert();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure WriteOrderline(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; SizeLine_PT: Record "BET FN Purchase Line Matrix"; Quant_P: Decimal; Size_P: Code[10]; DirectCost_P: Decimal; VKPrice_P: Decimal; LPrice_P: Decimal; DisbandAtCurrPos_P: Boolean)
    var
        PurchLine_LT: Record "Purchase Line";
        NewPurchLine_LT: Record "Purchase Line";
        ItemIdentifier_LT: Record "BET FN EAN";
        PurchaseLineFlags_LC: Codeunit "BET FN Purchase Line Flags";
        QuantBase_L: Decimal;
    begin
        MatrixLine_PT.Find();
        TempOldPurchLine_GT.Get(MatrixLine_PT."Document Type", MatrixLine_PT."Document No.", MatrixLine_PT."Assigned Order Line No.");

        if not DisbandAtCurrPos_P then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
            PurchLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
            if PurchLine_LT.Find('+') then
                NewOrderLineNo_G := PurchLine_LT."Line No."
            else
                Clear(NewOrderLineNo_G);
        end else
            if NewOrderLineNo_G = 0 then
                NewOrderLineNo_G := SizeLine_PT."Assigned Order Line No.";

        QuantBase_L := Quant_P;
        Quant_P := Quant_P * MatrixLine_PT."Lot Quantity";

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        PurchLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", SizeLine_PT."Item No.");
        PurchLine_LT.SetRange("BET FN Size Run", SizeLine_PT."Size Run");
        PurchLine_LT.SetRange("BET FN Size", Size_P);
        PurchLine_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
        PurchLine_LT.SetRange("BET FN Lot Code", MatrixLine_PT."Lot Code");
        if PurchLine_LT.Find('-') then begin    // Lot there -> change Values

            // BEDAV MTH 25.04.13
            //BEDAV CLI 12.08.15 ..
            //statt: IF SizeLine_PT.Prefacing THEN
            //statt: PurchLine_LT.Validate(Quantity,Quant_P)
            //statt:   ELSE BEGIN
            if SizeLine_PT.Prefacing then begin
                PurchLine_LT.Validate(Quantity, Quant_P);
                PurchLine_LT.Validate("BET FN Colour", MatrixLine_PT.Colour);
                PurchLine_LT.Validate("BET FN Vendor Colour Code", MatrixLine_PT."Vendor Colour Code");
            end else begin
                //.. BEDAV CLI 12.08.15
                if Abs(Quant_P) > Abs(PurchLine_LT."Outstanding Quantity") then begin
                    // beterna CLI 08.08.19...
                    // PurchLine_LT.NonPriceActualization_FN(true);
                    // PurchLine_LT.WareHouseAllowOvership_FN(true);
                    //PurchLine_LT.WareHouseAllowChangeQty_FN(true);
                    //PurchaseHeader_LT.Get(PurchLine_LT."Document Type", "Document No.");
                    //PurchaseHeader_LT."No Price Actualization" := true;
                    //PurchaseHeader_LT."Whse. Allow Overship" := true;
                    //PurchaseHeader_LT."Whse. Allow Change Qty." := true;
                    //PurchaseHeader_LT.Modify();
                    PurchaseLineFlags_LC.SetFashNoPriceActualizing(true);
                    PurchaseLineFlags_LC.SetWhseAllowOvership(true);
                    PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(true);
                    // ...beterna CLI 08.08.19
                end;
                PurchLine_LT.Validate("Qty. to Receive", Quant_P);
            end;
            PurchLine_LT."BET FN Lot Code" := MatrixLine_PT."Lot Code";

            if SizeLine_PT.Prefacing then
                PurchLine_LT."BET FN Lot Quantity" := MatrixLine_PT."Lot Quantity";

            //BEDAV CLI 12.08.15 ..
            //statt: PurchLine_LT."Lot Quantity (Base)" := QuantBase_L;
            //statt: PurchLine_LT.Validate("Direct Unit Cost",DirectCost_P);
            //statt: PurchLine_LT.Validate("Gross Sales Price (LCY)",VKPrice_P);
            //statt: PurchLine_LT.Validate("Label Price (LCY)",LPrice_P);
            //statt: PurchLine_LT.Modify();
            if Quant_P = 0 then
                PurchLine_LT.Delete()
            else begin
                PurchLine_LT."BET FN Lot Quantity Base" := QuantBase_L;
                PurchLine_LT.Validate("Direct Unit Cost", DirectCost_P);
                PurchLine_LT.Validate("BET FN Gross Sales Price LCY", VKPrice_P);
                PurchLine_LT.Validate("BET FN Label Price LCY", LPrice_P);
                PurchLine_LT.Modify();
            end;
            //.. BEDAV CLI 12.08.15

            PurchaseLineFlags_LC.SetFashNoPriceActualizing(false);
            PurchaseLineFlags_LC.SetWhseAllowOvership(false);
            PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(false);

        end else begin   // new Line
            if Quant_P > 0 then begin
                if not DisbandAtCurrPos_P then
                    NewOrderLineNo_G := NewOrderLineNo_G + 10000
                else
                    NewOrderLineNo_G := NewOrderLineNo_G + 10;

                NewPurchLine_LT.Init();
                NewPurchLine_LT."Document Type" := MatrixLine_PT."Document Type";
                NewPurchLine_LT."Document No." := MatrixLine_PT."Document No.";
                NewPurchLine_LT."Line No." := NewOrderLineNo_G;

                if not NewPurchLine_LT.Insert(true) then
                    repeat
                        NewOrderLineNo_G := NewOrderLineNo_G + 10;
                        NewPurchLine_LT."Line No." := NewOrderLineNo_G;
                    until NewPurchLine_LT.Insert(true);

                NewPurchLine_LT.Validate(Type, NewPurchLine_LT.Type::Item);
                NewPurchLine_LT.Validate("No.", SizeLine_PT."Item No.");
                NewPurchLine_LT.Validate("BET FN Colour", MatrixLine_PT.Colour);
                NewPurchLine_LT.Validate("BET FN Size Run", MatrixLine_PT."Size Run");
                NewPurchLine_LT.Validate("BET FN Size", Size_P);
                NewPurchLine_LT."BET FN Lot Code" := MatrixLine_PT."Lot Code";
                NewPurchLine_LT."BET FN Lot Quantity" := MatrixLine_PT."Lot Quantity";
                NewPurchLine_LT."BET FN Lot Quantity Base" := QuantBase_L;
                NewPurchLine_LT.Validate(Quantity, Quant_P);
                NewPurchLine_LT."BET FN Statistic Colour Code" := MatrixLine_PT."Statistic Colour Code";  // BEDAV USC 15.10.15
                NewPurchLine_LT."BET FN Colour Description" := MatrixLine_PT."Colour Description";
                NewPurchLine_LT."BET FN Vendor Colour Code" := MatrixLine_PT."Vendor Colour Code";  // BEDAV USC 15.10.15
                NewPurchLine_LT."BET FN Vendor Colour Desc" := MatrixLine_PT."Vendor Colour Description";  // BEDAV USC 15.10.15

                NewPurchLine_LT.Validate("Direct Unit Cost", DirectCost_P);
                NewPurchLine_LT.Validate("BET FN Gross Sales Price LCY", VKPrice_P);
                NewPurchLine_LT.Validate("BET FN Label Price LCY", LPrice_P);

                NewPurchLine_LT."BET FN Brand" := TempOldPurchLine_GT."BET FN Brand";
                NewPurchLine_LT."BET FN Division" := TempOldPurchLine_GT."BET FN Division";
                NewPurchLine_LT."BET FN Main Waregroup" := TempOldPurchLine_GT."BET FN Main Waregroup";
                NewPurchLine_LT."BET FN Campaign No" := TempOldPurchLine_GT."BET FN Campaign No";
                NewPurchLine_LT."BET FN Order Season" := TempOldPurchLine_GT."BET FN Order Season";
                if NewPurchLine_LT."BET FN Identification Nos Type" = NewPurchLine_LT."BET FN Identification Nos Type"::EAN then begin
                    ItemIdentifier_LT.Reset();
                    ItemIdentifier_LT.SetCurrentKey("Item No.", "Vendor Colour", "Size Run", Size);
                    ItemIdentifier_LT.SetRange("Item No.", SizeLine_PT."Item No.");
                    ItemIdentifier_LT.SetRange("Colour Code", MatrixLine_PT.Colour);  // BEDAV USC 15.10.15
                    ItemIdentifier_LT.SetRange("Size Run", MatrixLine_PT."Size Run");
                    ItemIdentifier_LT.SetRange(Size, Size_P);
                    if ItemIdentifier_LT.FindFirst() then  // BEDAV USC 15.10.15
                        NewPurchLine_LT."BET FN EAN Code" := ItemIdentifier_LT.Code;
                end;
                NewPurchLine_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckLotIncludesVariant(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; ToCheckSizeCode_P: Code[10]) CheckThisSize: Boolean
    var
        LotHead_LT: Record "BET FN Lot Header";
        LotSizeLine_LT: Record "BET FN Lot Line";
        LotColourLine_LT: Record "BET FN Lot Line";
        LotSizeLineRef_LTR: RecordRef;
        LotColourLineRef_LTR: RecordRef;
        LotSizeFieldRef_L: FieldRef;
        LotColourFieldRef_L: FieldRef;
        SizeCode_L: Code[10];
        SizeQty_L: Decimal;
        i_L: Integer;
    begin
        CheckThisSize := false;
        if (MatrixLine_PT."Lot Code" <> '') and (ToCheckSizeCode_P <> '') then begin
            LotHead_LT.Get(MatrixLine_PT."Item No.", MatrixLine_PT."Lot Code");
            LotSizeLine_LT.Reset();
            LotSizeLine_LT.SetRange("Item No.", LotHead_LT."Item No.");
            LotSizeLine_LT.SetRange("Lot Code", LotHead_LT."Lot Code");
            LotSizeLine_LT.SetRange("Size Run", MatrixLine_PT."Size Run");
            LotSizeLine_LT.SetRange("Line Type", LotSizeLine_LT."Line Type"::Size);
            LotSizeLine_LT.Find('-');
            LotSizeLineRef_LTR.GetTable(LotSizeLine_LT);
            //FN ROP 11.06.18...
            for i_L := LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 1") to LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 40") do begin
                //statt:FOR i_L := LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 1") TO  LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 20") do begin
                // ...FN ROP 11.06.18
                SizeCode_L := '';
                SizeQty_L := 0;
                LotSizeFieldRef_L := LotSizeLineRef_LTR.Field(i_L);
                SizeCode_L := Format(LotSizeFieldRef_L.Value());
                if SizeCode_L = ToCheckSizeCode_P then begin
                    LotColourLine_LT.Reset();
                    LotColourLine_LT.SetRange("Item No.", LotHead_LT."Item No.");
                    LotColourLine_LT.SetRange("Lot Code", LotHead_LT."Lot Code");
                    LotColourLine_LT.SetRange("Line Type", LotColourLine_LT."Line Type"::Colour);
                    LotColourLine_LT.SetRange(Colour, MatrixLine_PT.Colour);
                    LotColourLine_LT.SetRange("Size Run", MatrixLine_PT."Size Run");
                    if LotColourLine_LT.Find('-') then begin
                        LotColourLineRef_LTR.GetTable(LotColourLine_LT);
                        LotColourFieldRef_L := LotColourLineRef_LTR.Field(i_L);
                        if not Evaluate(SizeQty_L, Format(LotColourFieldRef_L.Value())) then
                            SizeQty_L := 0;
                        if SizeQty_L <> 0 then begin
                            CheckThisSize := true;
                            i_L := LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 20") + 1;
                        end;
                    end;
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure PriceToRightSide(var MatrixLine_LP: Record "BET FN Purchase Line Matrix"; FieldNr_P: Integer)
    var
        SizeMxLine_LT: Record "BET FN Purchase Line Matrix";
        MatrixLine_LRR: RecordRef;
        SizeMxLine_LRR: RecordRef;
        MatrixLine_LFR: FieldRef;
        SizeMxLine_LFR: FieldRef;
        FieldVal_L: Code[10];
        k: Integer;
        Size_L: Code[10];
    begin
        if MatrixLine_LP."Line Type" in [3, 4, 5, 6] then begin
            SizeMxLine_LT.Reset();
            SizeMxLine_LT.SetRange("Document Class", MatrixLine_LP."Document Class");
            SizeMxLine_LT.SetRange("Document Type", MatrixLine_LP."Document Type");
            SizeMxLine_LT.SetRange("Document No.", MatrixLine_LP."Document No.");
            SizeMxLine_LT.SetRange("Entry No.", MatrixLine_LP."Size Line Line No.");
            SizeMxLine_LT.SetRange("Item No.", MatrixLine_LP."Item No.");
            SizeMxLine_LT.SetRange("Lot Code", MatrixLine_LP."Lot Code");
            SizeMxLine_LT.SetRange("Line Type", SizeMxLine_LT."Line Type"::Size);
            SizeMxLine_LT.SetRange(Colour, MatrixLine_LP.Colour);
            SizeMxLine_LT.SetRange("Size Run", MatrixLine_LP."Size Run");
            SizeMxLine_LT.FindFirst();
            SizeMxLine_LRR.GetTable(SizeMxLine_LT);

            MatrixLine_LRR.GetTable(MatrixLine_LP);
            MatrixLine_LFR := MatrixLine_LRR.Field(FieldNr_P);
            FieldVal_L := MatrixLine_LFR.Value();
            //FN ROP 11.06.18...
            for k := FieldNr_P to FieldNo("Field 40") do begin
                //statt:FOR k := FieldNr_P TO FIELDNO("Field 20") do begin
                // ...FN ROP 11.06.18

                Size_L := '';
                SizeMxLine_LFR := SizeMxLine_LRR.Field(k);
                Size_L := Format(SizeMxLine_LFR.Value());
                if Size_L <> '' then begin
                    MatrixLine_LFR := MatrixLine_LRR.Field(k);
                    MatrixLine_LFR.Value := FieldVal_L;
                end;
            end;
            MatrixLine_LRR.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckItemVariant(var PurchLineMatrix_PT: Record "BET FN Purchase Line Matrix")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemVariant_LT: Record "Item Variant";
        PurchMatrixSizeLine_LT: Record "BET FN Purchase Line Matrix";
        RecRefSizeLine_LRR: RecordRef;
        RecRefSize_LRR: RecordRef;
        FieldRefSizeLine_LFR: FieldRef;
        FieldRefSize_LFR: FieldRef;
        HasChanged_L: Boolean;
        Index_L: Integer;
        Size_L: Code[10];
    begin
        // BEDAV CLI 14.08.15 ..
        FashionSetup_LT.Get();
        PurchMatrixSizeLine_LT.Reset();
        PurchMatrixSizeLine_LT.SetRange("Document Class", PurchLineMatrix_PT."Document Class");
        PurchMatrixSizeLine_LT.SetRange("Document Type", PurchLineMatrix_PT."Document Type");
        PurchMatrixSizeLine_LT.SetRange("Document No.", PurchLineMatrix_PT."Document No.");
        PurchMatrixSizeLine_LT.SetRange("Item No.", PurchLineMatrix_PT."Item No.");
        PurchMatrixSizeLine_LT.SetRange("Line Type", PurchMatrixSizeLine_LT."Line Type"::Size);
        PurchMatrixSizeLine_LT.FindFirst();

        RecRefSizeLine_LRR.GetTable(PurchMatrixSizeLine_LT);
        RecRefSize_LRR.GetTable(PurchLineMatrix_PT);

        //FN ROP 11.06.18...
        for Index_L := PurchMatrixSizeLine_LT.FieldNo("Field 1") to PurchMatrixSizeLine_LT.FieldNo("Field 40") do begin
            //statt:FOR Index_L := PurchMatrixSizeLine_LT.FieldNo("Field 1") TO PurchMatrixSizeLine_LT.FieldNo("Field 20") do begin
            // ...FN ROP 11.06.18
            Clear(Size_L);
            FieldRefSizeLine_LFR := RecRefSizeLine_LRR.Field(Index_L);
            FieldRefSize_LFR := RecRefSize_LRR.Field(Index_L);

            Size_L := FieldRefSizeLine_LFR.Value();

            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
            ItemVariant_LT.SetRange("Item No.", PurchLineMatrix_PT."Item No.");
            ItemVariant_LT.SetRange("BET FN Colour", PurchLineMatrix_PT.Colour);
            ItemVariant_LT.SetRange("BET FN Size Run", PurchLineMatrix_PT."Size Run");
            ItemVariant_LT.SetRange("BET FN Size", Size_L);
            if ItemVariant_LT.IsEmpty() then begin
                FieldRefSize_LFR.Value(FashionSetup_LT."Symb. Invalid Variants Matrix");
                HasChanged_L := true;
            end;
        end;
        if HasChanged_L then
            RecRefSize_LRR.Modify();
        //.. BEDAV CLI 14.08.15
    end;

    [Scope('OnPrem')]
    procedure SetVendorColours(UseVendorColours_P: Boolean)
    begin
        UseVendorColours_G := UseVendorColours_P;
    end;
}

