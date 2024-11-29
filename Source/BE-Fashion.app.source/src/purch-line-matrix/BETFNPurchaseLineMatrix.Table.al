/// <summary>
/// [purch-line-matrix]
/// Modules: 
/// </summary>
table 5079330 "BET FN Purchase Line Matrix"
{
    Caption = 'Purchase Line Matrix';
    DataCaptionFields = "Document Type", "Document No.";
    DrillDownPageId = "BET FN Purchase Line Matrix";
    LookupPageId = "BET FN Purchase Line Matrix";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
            Editable = false;
            ToolTip = 'Specifies the Document Type.';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
            ToolTip = 'Specifies the Document No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(4; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
            ToolTip = 'Specifies the Entry No.';
        }
        field(5; "Line Type"; Option)
        {
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Qty.,Size,Size Run,Unit Cost,Gross Sales Price,Label Price,Print Size,Total,Amount,----------,Source Qty.,Reference Size';
            OptionMembers = "Qty.",Size,"Size Run","Unit Cost","Gross Sales Price","Label Price","Print Size",Total,Amount,Space,"Source Qty.","Reference Size";
            ToolTip = 'Specifies the Line Type.';
        }
        field(6; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'ValidateTableRelation=No, BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = if ("Line Type" = const("Qty.")) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                Colours_LT: Record "BET FN Colour";
                ColourAss_LT: Record "BET FN Colours Assigned";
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
            end;
        }
        field(7; Number; Decimal)
        {
            Caption = 'Number';
            Editable = false;
        }
        field(8; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            ToolTip = 'Specifies the Colour Description.';
            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                if "Colour Description" <> xRec."Colour Description" then
                    if ColoursAssigned_LT.Get("Item No.", Colour) then begin
                        ColoursAssigned_LT."Colour Description" := "Colour Description";
                        ColoursAssigned_LT.Modify();
                    end;
            end;
        }
        field(9; Transmitted; Boolean)
        {
            Caption = 'Transmitted';
            Editable = false;
        }
        field(10; Text; Text[50])
        {
            Caption = 'Text';
            Editable = false;
        }
        field(11; "Direct Unit Cost"; Decimal)
        {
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
            Caption = 'Gross Sales Amount (LCY)';
            Editable = false;
        }
        field(13; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(14; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code35 -> Code50';
            Editable = false;
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(15; Calculation; Decimal)
        {
            Caption = 'Calculation';
            Editable = false;
        }
        field(16; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            Editable = false;
            TableRelation = Vendor;
        }
        field(18; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            Editable = false;
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Lot Code.';
        }
        field(19; "Lot Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            InitValue = 1;
            MinValue = 1;
            ToolTip = 'Specifies the Lot Quantity.';
        }
        field(25; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            Editable = false;
            TableRelation = "Item Category";
        }
        field(27; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location;
        }
        field(40; "Total Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Qty.';
            DecimalPlaces = 0 : 3;
            Editable = false;
            ToolTip = 'Specifies the Total Qty.';
        }
        field(42; Amount; Decimal)
        {
            BlankZero = true;
            Caption = 'Amount';
            Editable = false;
            ToolTip = 'Specifies the Amount.';
        }
        field(53; "Assigned Order Line No."; Integer)
        {
            Caption = 'Assigned Order Line No.';
            Editable = false;
            ToolTip = 'Specifies the Assigned Order Line No.';
        }
        field(60; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            Description = 'BEDAV USC 15.10.15';
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
        }
        field(61; "Vendor Colour Code"; Code[35])
        {
            Caption = 'Vendor Colour';
            Description = 'BEDAV USC 15.10.15';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code";
            ToolTip = 'Specifies the Vendor Colour Code.';
            trigger OnValidate()
            var
                VendorColour_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                Vendor_LT: Record Vendor;
            begin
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
            end;
        }
        field(62; "Vendor Colour Description"; Text[50])
        {
            Caption = 'Vendor Colour Description';
            Description = 'BEDAV USC 15.10.15';
            ToolTip = 'Specifies the Vendor Colour Description.';
            trigger OnValidate()
            var
                VendorColour_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                Vendor_LT: Record Vendor;
            begin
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
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(100; "Document Class"; Option)
        {
            Caption = 'Document Class';
            Editable = false;
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(101; "Size Line Line No."; Integer)
        {
            Caption = 'Size Line Line No.';
            Editable = false;
            ToolTip = 'Specifies the Size Line Line No.';
        }
        field(103; "Label Price (LCY)"; Decimal)
        {
            Caption = 'Label Price (LCY)';
            Editable = false;
        }
        field(106; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
            Editable = false;
        }
        field(108; Prefacing; Boolean)
        {
            Caption = 'Prefacing';
            Editable = false;
        }
        field(401; "Field 1"; Code[10])
        {
            Caption = 'Size 1';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 1.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 401);
            end;
        }
        field(402; "Field 2"; Code[10])
        {
            Caption = 'Size 2';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 2.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 402);
            end;
        }
        field(403; "Field 3"; Code[10])
        {
            Caption = 'Size 3';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 3.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 403);
            end;
        }
        field(404; "Field 4"; Code[10])
        {
            Caption = 'Size 4';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 4.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 404);
            end;
        }
        field(405; "Field 5"; Code[10])
        {
            Caption = 'Size 5';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 5.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 405);
            end;
        }
        field(406; "Field 6"; Code[10])
        {
            Caption = 'Size 6';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 6.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 406);
            end;
        }
        field(407; "Field 7"; Code[10])
        {
            Caption = 'Size 7';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 7.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 407);
            end;
        }
        field(408; "Field 8"; Code[10])
        {
            Caption = 'Size 8';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 8.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 408);
            end;
        }
        field(409; "Field 9"; Code[10])
        {
            Caption = 'Size 9';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 9.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 409);
            end;
        }
        field(410; "Field 10"; Code[10])
        {
            Caption = 'Size 10';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 10.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 410);
            end;
        }
        field(411; "Field 11"; Code[10])
        {
            Caption = 'Size 11';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 11.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 411);
            end;
        }
        field(412; "Field 12"; Code[10])
        {
            Caption = 'Size 12';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 12.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 412);
            end;
        }
        field(413; "Field 13"; Code[10])
        {
            Caption = 'Size 13';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 13.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 413);
            end;
        }
        field(414; "Field 14"; Code[10])
        {
            Caption = 'Size 14';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 14.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 414);
            end;
        }
        field(415; "Field 15"; Code[10])
        {
            Caption = 'Size 15';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 15.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 415);
            end;
        }
        field(416; "Field 16"; Code[10])
        {
            Caption = 'Size 16';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 16.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 416);
            end;
        }
        field(417; "Field 17"; Code[10])
        {
            Caption = 'Size 17';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 17.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 417);
            end;
        }
        field(418; "Field 18"; Code[10])
        {
            Caption = 'Size 18';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 18.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 418);
            end;
        }
        field(419; "Field 19"; Code[10])
        {
            Caption = 'Size 19';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 19.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, 419);
            end;
        }
        field(420; "Field 20"; Code[10])
        {
            Caption = 'Size 20';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 20.';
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
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 21.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 21"));
            end;
        }
        field(422; "Field 22"; Code[10])
        {

            Caption = 'Size 22';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 22.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 22"));
            end;
        }
        field(423; "Field 23"; Code[10])
        {

            Caption = 'Size 23';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 23.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 23"));
            end;
        }
        field(424; "Field 24"; Code[10])
        {

            Caption = 'Size 24';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 24.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 24"));
            end;
        }
        field(425; "Field 25"; Code[10])
        {

            Caption = 'Size 25';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 25.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 25"));
            end;
        }
        field(426; "Field 26"; Code[10])
        {

            Caption = 'Size 26';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 26.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 26"));
            end;
        }
        field(427; "Field 27"; Code[10])
        {

            Caption = 'Size 27';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 27.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 27"));
            end;
        }
        field(428; "Field 28"; Code[10])
        {

            Caption = 'Size 28';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 28.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 28"));
            end;
        }
        field(429; "Field 29"; Code[10])
        {

            Caption = 'Size 29';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 29.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 29"));
            end;
        }
        field(430; "Field 30"; Code[10])
        {

            Caption = 'Size 30';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 30.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 30"));
            end;
        }
        field(431; "Field 31"; Code[10])
        {

            Caption = 'Size 31';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 31.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 31"));
            end;
        }
        field(432; "Field 32"; Code[10])
        {

            Caption = 'Size 32';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 32.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 32"));
            end;
        }
        field(433; "Field 33"; Code[10])
        {

            Caption = 'Size 33';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 33.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 33"));
            end;
        }
        field(434; "Field 34"; Code[10])
        {

            Caption = 'Size 34';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 34.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 34"));
            end;
        }
        field(435; "Field 35"; Code[10])
        {

            Caption = 'Size 35';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 35.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 35"));
            end;
        }
        field(436; "Field 36"; Code[10])
        {

            Caption = 'Size 36';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 36.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 36"));
            end;
        }
        field(437; "Field 37"; Code[10])
        {

            Caption = 'Size 37';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 37.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 37"));
            end;
        }
        field(438; "Field 38"; Code[10])
        {

            Caption = 'Size 38';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 38.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 38"));
            end;
        }
        field(439; "Field 39"; Code[10])
        {

            Caption = 'Size 39';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 39.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 39"));
            end;
        }
        field(440; "Field 40"; Code[10])
        {

            Caption = 'Size 40';
            TableRelation = if ("Line Type" = filter(Size | "Print Size")) "BET FN Sizes Total".Code
            else
            if ("Line Type" = const("Size Run")) "BET FN Size Runs Total".Code;
            ToolTip = 'Specifies the Field 40.';
            trigger OnValidate()
            var
                BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
            begin
                BETFNPurchLnMatrixMgt.TestCell(Rec, FieldNo("Field 40"));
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

