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
    DataClassification = CustomerContent;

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
            TableRelation = if ("Line Type" = CONST("Qty.")) "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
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
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.AddUp(Rec);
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
                                "Vendor Colour Description" := VendorColour_LT."Vendor Colour Description 2";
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
                        VendorColour_LT."Vendor Colour Description 2" := "Vendor Colour Description";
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
                            VendorColour_LT."Vendor Colour Description 2" := "Vendor Colour Description";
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
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 401);
            end;
        }
        field(402; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 402);
            end;
        }
        field(403; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 403);
            end;
        }
        field(404; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 404);
            end;
        }
        field(405; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 405);
            end;
        }
        field(406; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 406);
            end;
        }
        field(407; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 407);
            end;
        }
        field(408; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 408);
            end;
        }
        field(409; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 409);
            end;
        }
        field(410; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 410);
            end;
        }
        field(411; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 411);
            end;
        }
        field(412; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 412);
            end;
        }
        field(413; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 413);
            end;
        }
        field(414; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 414);
            end;
        }
        field(415; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 415);
            end;
        }
        field(416; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 416);
            end;
        }
        field(417; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 417);
            end;
        }
        field(418; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 418);
            end;
        }
        field(419; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 419);
            end;
        }
        field(420; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 420);
            end;
        }
        field(421; "Field 21"; Code[10])
        {

            Caption = 'Size 21';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 21"));//FN ROP 11.06.18
            end;
        }
        field(422; "Field 22"; Code[10])
        {

            Caption = 'Size 22';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 22"));//FN ROP 11.06.18
            end;
        }
        field(423; "Field 23"; Code[10])
        {

            Caption = 'Size 23';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 23"));//FN ROP 11.06.18
            end;
        }
        field(424; "Field 24"; Code[10])
        {

            Caption = 'Size 24';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 24"));//FN ROP 11.06.18
            end;
        }
        field(425; "Field 25"; Code[10])
        {

            Caption = 'Size 25';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 25"));//FN ROP 11.06.18
            end;
        }
        field(426; "Field 26"; Code[10])
        {

            Caption = 'Size 26';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 26"));//FN ROP 11.06.18
            end;
        }
        field(427; "Field 27"; Code[10])
        {

            Caption = 'Size 27';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 27"));//FN ROP 11.06.18
            end;
        }
        field(428; "Field 28"; Code[10])
        {

            Caption = 'Size 28';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 28"));//FN ROP 11.06.18
            end;
        }
        field(429; "Field 29"; Code[10])
        {

            Caption = 'Size 29';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 29"));//FN ROP 11.06.18
            end;
        }
        field(430; "Field 30"; Code[10])
        {

            Caption = 'Size 30';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 30"));//FN ROP 11.06.18
            end;
        }
        field(431; "Field 31"; Code[10])
        {

            Caption = 'Size 31';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 31"));//FN ROP 11.06.18
            end;
        }
        field(432; "Field 32"; Code[10])
        {

            Caption = 'Size 32';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 32"));//FN ROP 11.06.18
            end;
        }
        field(433; "Field 33"; Code[10])
        {

            Caption = 'Size 33';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 33"));//FN ROP 11.06.18
            end;
        }
        field(434; "Field 34"; Code[10])
        {

            Caption = 'Size 34';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 34"));//FN ROP 11.06.18
            end;
        }
        field(435; "Field 35"; Code[10])
        {

            Caption = 'Size 35';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 35"));//FN ROP 11.06.18
            end;
        }
        field(436; "Field 36"; Code[10])
        {

            Caption = 'Size 36';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 36"));//FN ROP 11.06.18
            end;
        }
        field(437; "Field 37"; Code[10])
        {

            Caption = 'Size 37';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 37"));//FN ROP 11.06.18
            end;
        }
        field(438; "Field 38"; Code[10])
        {

            Caption = 'Size 38';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 38"));//FN ROP 11.06.18
            end;
        }
        field(439; "Field 39"; Code[10])
        {

            Caption = 'Size 39';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 39"));//FN ROP 11.06.18
            end;
        }
        field(440; "Field 40"; Code[10])
        {

            Caption = 'Size 40';
            DataClassification = CustomerContent;
            TableRelation = if ("Line Type" = FILTER(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = CONST("Size Run")) "BET FN Size Runs Total".Code;

            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 40"));//FN ROP 11.06.18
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
    var
        BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
    begin
        BETFNPurchLnMatrixMgt.AddColourLine(xRec."Size Line Line No.", xRec, Rec);
    end;

}

