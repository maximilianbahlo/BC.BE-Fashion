table 5079375 "NOS Proposal Line"
{
    // BEDAV LT 27.07.09 Vendor Name 30->50
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 06.09.19 #1346 Zuordnung in Fkt. GetLot angepasst

    Caption = 'NOS Proposal Line';
    DrillDownPageID = "NOS Proposal Line List";
    LookupPageID = "NOS Proposal Line List";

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
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                if "Item No." = '' then
                    Init()
                else begin
                    FashItem_GT.Get("Item No.");
                    Description := FashItem_GT.Description;
                    "Description 2" := FashItem_GT."Description 2";
                    "Item Category Code" := FashItem_GT."Item Category Code";
                    Season := FashItem_GT.Season;
                    "Vendor No." := FashItem_GT."Vendor No.";
                    "Unit Cost" := FashItem_GT."Unit Cost";
                    GetSalesPrice(Rec);
                end;
            end;
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(5; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 29.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                Cnt: Integer;
            begin
                case "Line Type" of
                    "Line Type"::Size:
                        begin
                            LineNo_G := "Line No.";
                            FillSizes();
                            LotLine_GT.SetRange("Line Type", LotLine_GT."Line Type"::Colour);
                            LotLine_GT.SetRange("Item No.", "Item No.");
                            LotLine_GT.SetRange("Size Run", "Size Run");
                            LotLine_GT.SetRange(Colour, Colour);
                            if LotLine_GT.Find('-') then
                                if LotLine_GT.Count() = 1 then begin
                                    GetLotLine("Item No.", "Size Run", Colour, LotLine_GT."Lot Code");
                                    Insert();
                                    Next(-1);
                                end else begin
                                    Cnt := LotLine_GT.Count();
                                    repeat
                                        GetLotLine("Item No.", "Size Run", Colour, LotLine_GT."Lot Code");
                                        Insert();
                                        Cnt := Cnt - 1;
                                        if Cnt > 0 then begin
                                            InsertSizeLine(LineNo_G);
                                            Insert();
                                        end;
                                    until LotLine_GT.Next() = 0;
                                end;
                        end;
                end;
            end;
        }
        field(8; "Pos."; Integer)
        {
            Caption = 'Pos.';
        }
        field(9; "Line Type"; Option)
        {
            Caption = 'Line type';
            OptionCaption = 'Size,Lot,Quantity,Empty';
            OptionMembers = Size,Lot,Quantity,Empty;
        }
        field(10; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';

            trigger OnLookup()
            begin
                LotLine2_GT.SetRange("Item No.", "Item No.");
                LotLine2_GT.SetRange(Colour, Colour);
                LotLine2_GT.SetRange("Size Run", "Size Run");
                LotLine2_GT.SetRange("Line Type", LotLine2_GT."Line Type"::Colour);
                if LotLine2_GT.Find('-') then
                    if Page.RunModal(0, LotLine2_GT) = Action::LookupOK then
                        Validate("Lot Code", LotLine2_GT."Lot Code");
            end;

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Lot:
                        GetLotLine("Item No.", "Size Run", Colour, "Lot Code");
                end;
            end;
        }
        field(12; "Price Group"; Code[10])
        {
            Caption = 'Price Group';
            Editable = false;
            TableRelation = "Customer Price Group";
        }
        field(13; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(17; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(21; "Field 1"; Code[10])
        {
            Caption = 'Size 1';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 1") then begin
                        "Field 1" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(22; "Field 2"; Code[10])
        {
            Caption = 'Size 2';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 2") then begin
                        "Field 2" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(23; "Field 3"; Code[10])
        {
            Caption = 'Size 3';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 3") then begin
                        "Field 3" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(24; "Field 4"; Code[10])
        {
            Caption = 'Size 4';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 4") then begin
                        "Field 4" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(25; "Field 5"; Code[10])
        {
            Caption = 'Size 5';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 5") then begin
                        "Field 5" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(26; "Field 6"; Code[10])
        {
            Caption = 'Size 6';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 6") then begin
                        "Field 6" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(27; "Field 7"; Code[10])
        {
            Caption = 'Size 7';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 7") then begin
                        "Field 7" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(28; "Field 8"; Code[10])
        {
            Caption = 'Size 8';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 8") then begin
                        "Field 8" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(29; "Field 9"; Code[10])
        {
            Caption = 'Size 9';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 9") then begin
                        "Field 9" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(30; "Field 10"; Code[10])
        {
            Caption = 'Size 10';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 10") then begin
                        "Field 10" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(31; "Field 11"; Code[10])
        {
            Caption = 'Size 11';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 11") then begin
                        "Field 11" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(32; "Field 12"; Code[10])
        {
            Caption = 'Size 12';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 12") then begin
                        "Field 12" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(33; "Field 13"; Code[10])
        {
            Caption = 'Size 13';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 13") then begin
                        "Field 13" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(34; "Field 14"; Code[10])
        {
            Caption = 'Size 14';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 14") then begin
                        "Field 14" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(35; "Field 15"; Code[10])
        {
            Caption = 'Size 15';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 15") then begin
                        "Field 15" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(36; "Field 16"; Code[10])
        {
            Caption = 'Size 16';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 16") then begin
                        "Field 16" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(37; "Field 17"; Code[10])
        {
            Caption = 'Size 17';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 17") then begin
                        "Field 17" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(38; "Field 18"; Code[10])
        {
            Caption = 'Size 18';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 18") then begin
                        "Field 18" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(39; "Field 19"; Code[10])
        {
            Caption = 'Size 19';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 19") then begin
                        "Field 19" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(40; "Field 20"; Code[10])
        {
            Caption = 'Size 20';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 20") then begin
                        "Field 20" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(51; "Total Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;

            trigger OnValidate()
            begin
                "Unit Cost Amount" := "Total Quantity" * "Unit Cost";
                "Whole Sales Amount" := "Total Quantity" * "Unit Price";
                "Gross Sales Amount" := "Total Quantity" * "Gross Sales Price";
            end;
        }
        field(52; "Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Unit Cost';
            Editable = false;
        }
        field(53; "Unit Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Unit Price';
            DecimalPlaces = 2 : 5;
            Description = 'EK des Händlers';
            Editable = false;
            MinValue = 0;
        }
        field(55; "Gross Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Sales Price';
        }
        field(56; "Unit Cost Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Unit Cost Amount';
            Editable = false;
        }
        field(57; "Whole Sales Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Whole Sales Amount';
            DecimalPlaces = 2 : 5;
            Description = 'EK des Händlers';
            Editable = false;
            MinValue = 0;
        }
        field(58; "Gross Sales Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Sales Amount';
            Editable = false;
        }
        field(60; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = Season;
        }
        field(81; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(83; "Lead Time"; Code[20])
        {
            Caption = 'Lead Time';
            DateFormula = true;
        }
        field(84; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(101; "Vendor Name"; Text[50])
        {
            CalcFormula = Lookup (Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Description = '30->50';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Pos.")
        {
        }
        key(Key3; "Document No.", Season)
        {
        }
        key(Key4; "Document No.", Description)
        {
        }
        key(Key5; "Document No.", "Line Type")
        {
            SumIndexFields = "Total Quantity", "Unit Cost Amount", "Whole Sales Amount", "Gross Sales Amount";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Pos." = 0 then begin
            NOSPropLine_GT.Reset();
            NOSPropLine_GT.SetCurrentKey(NOSPropLine_GT."Document No.", NOSPropLine_GT."Pos.");
            NOSPropLine_GT.SetRange(NOSPropLine_GT."Document No.", "Document No.");
            if not NOSPropLine_GT.Find('+') then
                "Pos." := 1
            else
                "Pos." := NOSPropLine_GT."Pos." + 1;
        end;
    end;

    trigger OnModify()
    begin
        NOSProposalHeader_GT.Get("Document No.");
        NOSProposalHeader_GT.TestField(Status, NOSProposalHeader_GT.Status::Open);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You can only delete the record and enter a new.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        SizesAssi_GT: Record "Sizes Assigned";
        FashItem_GT: Record Item;
        LotLine_GT: Record "Lot Line";
        LotLine1_GT: Record "Lot Line";
        NOSPropLine_GT: Record "NOS Proposal Line";
        LotLine2_GT: Record "Lot Line";
        NOSProposalHeader_GT: Record "NOS Proposal Header";
        Size_G: array[20] of Code[10];
        LotSize_G: array[20] of Code[10];
        LotQty_G: array[20] of Integer;
        Counter_G: Integer;
        Counter1_G: Integer;
        Quantity_G: array[20] of Integer;
        NewQty_G: Integer;
        LineNo_G: Integer;
        
    [Scope('OnPrem')]
    procedure FillSizes()
    begin
        SizesAssi_GT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssi_GT.SetRange(SizesAssi_GT."Size Run", "Size Run");
        Counter_G := 1;
        if SizesAssi_GT.Find('-') then
            repeat
                Size_G[Counter_G] := SizesAssi_GT.Size;
                Counter_G := Counter_G + 1;
            until SizesAssi_GT.Next() = 0;

        "Lot Code" := '';
        "Field 1" := Size_G[1];
        "Field 2" := Size_G[2];
        "Field 3" := Size_G[3];
        "Field 4" := Size_G[4];
        "Field 5" := Size_G[5];
        "Field 6" := Size_G[6];
        "Field 7" := Size_G[7];
        "Field 8" := Size_G[8];
        "Field 9" := Size_G[9];
        "Field 10" := Size_G[10];
        "Field 11" := Size_G[11];
        "Field 12" := Size_G[12];
        "Field 13" := Size_G[13];
        "Field 14" := Size_G[14];
        "Field 15" := Size_G[15];
        "Field 16" := Size_G[16];
        "Field 17" := Size_G[17];
        "Field 18" := Size_G[18];
        "Field 19" := Size_G[19];
        "Field 20" := Size_G[20];
    end;

    [Scope('OnPrem')]
    procedure GetLotLine(Type_P: Code[10]; SizeRun_P: Code[10]; Colour_P: Code[35]; LotNo_P: Code[10])
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
        GetLot(Type_P, SizeRun_P, Colour_P, LotNo_P);
        GetSize(SizeRun_P, Colour_P);
        for Counter_G := 1 to 20 do
            for Counter1_G := 1 to 20 do
                if Size_G[Counter_G] = LotSize_G[Counter1_G] then
                    Quantity_G[Counter_G] := LotQty_G[Counter1_G];
        if "Line Type" <> "Line Type"::Lot then begin
            "Line Type" := "Line Type"::Lot;
            "Line No." := "Line No." + 10000;
            Validate("Item No.", Type_P);
            Validate(Colour, Colour_P);
        end;
        "Lot Code" := LotNo_P;
        if Quantity_G[1] <> 0 then
            "Field 1" := Format(Quantity_G[1])
        else
            "Field 1" := '';
        if Quantity_G[2] <> 0 then
            "Field 2" := Format(Quantity_G[2])
        else
            "Field 2" := '';
        if Quantity_G[3] <> 0 then
            "Field 3" := Format(Quantity_G[3])
        else
            "Field 3" := '';
        if Quantity_G[4] <> 0 then
            "Field 4" := Format(Quantity_G[4])
        else
            "Field 4" := '';
        if Quantity_G[5] <> 0 then
            "Field 5" := Format(Quantity_G[5])
        else
            "Field 5" := '';
        if Quantity_G[6] <> 0 then
            "Field 6" := Format(Quantity_G[6])
        else
            "Field 6" := '';
        if Quantity_G[7] <> 0 then
            "Field 7" := Format(Quantity_G[7])
        else
            "Field 7" := '';
        if Quantity_G[8] <> 0 then
            "Field 8" := Format(Quantity_G[8])
        else
            "Field 8" := '';
        if Quantity_G[9] <> 0 then
            "Field 9" := Format(Quantity_G[9])
        else
            "Field 9" := '';
        if Quantity_G[10] <> 0 then
            "Field 10" := Format(Quantity_G[10])
        else
            "Field 10" := '';
        if Quantity_G[11] <> 0 then
            "Field 11" := Format(Quantity_G[11])
        else
            "Field 11" := '';
        if Quantity_G[12] <> 0 then
            "Field 12" := Format(Quantity_G[12])
        else
            "Field 12" := '';
        if Quantity_G[13] <> 0 then
            "Field 13" := Format(Quantity_G[13])
        else
            "Field 13" := '';
        if Quantity_G[14] <> 0 then
            "Field 14" := Format(Quantity_G[14])
        else
            "Field 14" := '';
        if Quantity_G[15] <> 0 then
            "Field 15" := Format(Quantity_G[15])
        else
            "Field 15" := '';
        if Quantity_G[16] <> 0 then
            "Field 16" := Format(Quantity_G[16])
        else
            "Field 16" := '';
        if Quantity_G[17] <> 0 then
            "Field 17" := Format(Quantity_G[17])
        else
            "Field 17" := '';
        if Quantity_G[18] <> 0 then
            "Field 18" := Format(Quantity_G[18])
        else
            "Field 18" := '';
        if Quantity_G[19] <> 0 then
            "Field 19" := Format(Quantity_G[19])
        else
            "Field 19" := '';
        if Quantity_G[20] <> 0 then
            "Field 20" := Format(Quantity_G[20])
        else
            "Field 20" := '';
    end;

    [Scope('OnPrem')]
    procedure GetLot(Type_P: Code[10]; SizeRun_P: Code[10]; Colour_P: Code[35]; LotNo_P: Code[10])
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
        LotLine_GT.Reset();
        LotLine1_GT.Reset();
        LotLine_GT.SetRange("Line Type", LotLine_GT."Line Type"::Size);
        LotLine1_GT.SetRange("Line Type", LotLine1_GT."Line Type"::Colour);
        if Colour_P <> '' then
            LotLine1_GT.SetRange(Colour, Colour_P);
        if SizeRun_P <> '' then begin
            LotLine_GT.SetRange("Size Run", SizeRun_P);
            LotLine1_GT.SetRange("Size Run", SizeRun_P);
        end;
        LotLine_GT.SetRange("Item No.", Type_P);
        LotLine1_GT.SetRange("Item No.", Type_P);
        if LotNo_P <> '' then
            LotLine1_GT.SetRange("Lot Code", LotNo_P);
        if LotLine_GT.Find('-') and LotLine1_GT.Find('-') then begin
            LotSize_G[1] := LotLine_GT."Field 1";
            Counter_G := 0;
            if LotLine1_GT."Field 1" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 1");
            LotQty_G[1] := Counter_G;
            LotSize_G[2] := LotLine_GT."Field 2";
            Counter_G := 0;
            if LotLine1_GT."Field 2" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 2");
            LotQty_G[2] := Counter_G;
            LotSize_G[3] := LotLine_GT."Field 3";
            Counter_G := 0;
            if LotLine1_GT."Field 3" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 3");
            LotQty_G[3] := Counter_G;
            LotSize_G[4] := LotLine_GT."Field 4";
            Counter_G := 0;
            if LotLine1_GT."Field 4" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 4");
            LotQty_G[4] := Counter_G;
            LotSize_G[5] := LotLine_GT."Field 5";
            Counter_G := 0;
            if LotLine1_GT."Field 5" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 5");
            LotQty_G[5] := Counter_G;
            LotSize_G[6] := LotLine_GT."Field 6";
            Counter_G := 0;
            if LotLine1_GT."Field 6" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 6");
            LotQty_G[6] := Counter_G;
            LotSize_G[7] := LotLine_GT."Field 7";
            Counter_G := 0;
            if LotLine1_GT."Field 7" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 7");
            LotQty_G[7] := Counter_G;
            LotSize_G[8] := LotLine_GT."Field 8";
            Counter_G := 0;
            if LotLine1_GT."Field 8" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 8");
            LotQty_G[8] := Counter_G;
            LotSize_G[9] := LotLine_GT."Field 9";
            Counter_G := 0;
            if LotLine1_GT."Field 9" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 9");
            LotQty_G[9] := Counter_G;
            LotSize_G[10] := LotLine_GT."Field 10";
            Counter_G := 0;
            if LotLine1_GT."Field 10" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 10");
            LotQty_G[10] := Counter_G;

            // beterna CLI 06.09.19... #1346
            //  LotSize_G[11] := LotLine_GT."Field 14";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 14" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 14");
            //  LotQty_G[11] := Counter_G;
            //  LotSize_G[12] := LotLine_GT."Field 15";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 15" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 15");
            //  LotQty_G[12] := Counter_G;
            //  LotSize_G[13] := LotLine_GT."Field 16";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 16" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 16");
            //  LotQty_G[13] := Counter_G;
            //  LotSize_G[14] := LotLine_GT."Field 17";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 17" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 17");
            //  LotQty_G[14] := Counter_G;
            //  LotSize_G[15] := LotLine_GT."Field 18";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 18" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 18");
            //  LotQty_G[15] := Counter_G;
            //  LotSize_G[16] := LotLine_GT."Field 19";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 19" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 19");
            //  LotQty_G[16] := Counter_G;
            //  LotSize_G[17] := LotLine_GT."Field 20";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 20" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 20");
            //  LotQty_G[17] := Counter_G;

            LotSize_G[11] := LotLine_GT."Field 11";
            Counter_G := 0;
            if LotLine1_GT."Field 11" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 11");
            LotQty_G[11] := Counter_G;
            LotSize_G[12] := LotLine_GT."Field 12";
            Counter_G := 0;
            if LotLine1_GT."Field 12" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 12");
            LotQty_G[12] := Counter_G;
            LotSize_G[13] := LotLine_GT."Field 13";
            Counter_G := 0;
            if LotLine1_GT."Field 13" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 13");
            LotQty_G[13] := Counter_G;
            LotSize_G[14] := LotLine_GT."Field 14";
            Counter_G := 0;
            if LotLine1_GT."Field 14" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 14");
            LotQty_G[14] := Counter_G;
            LotSize_G[15] := LotLine_GT."Field 15";
            Counter_G := 0;
            if LotLine1_GT."Field 15" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 15");
            LotQty_G[15] := Counter_G;
            LotSize_G[16] := LotLine_GT."Field 16";
            Counter_G := 0;
            if LotLine1_GT."Field 16" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 16");
            LotQty_G[16] := Counter_G;
            LotSize_G[17] := LotLine_GT."Field 17";
            Counter_G := 0;
            if LotLine1_GT."Field 17" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 17");
            LotQty_G[17] := Counter_G;
            // ...beterna CLI 06.09.19

            LotSize_G[18] := LotLine_GT."Field 18";
            Counter_G := 0;
            if LotLine1_GT."Field 18" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 18");
            LotQty_G[18] := Counter_G;
            LotSize_G[19] := LotLine_GT."Field 19";
            Counter_G := 0;
            if LotLine1_GT."Field 19" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 19");
            LotQty_G[19] := Counter_G;
            LotSize_G[20] := LotLine_GT."Field 20";
            Counter_G := 0;
            if LotLine1_GT."Field 20" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 20");
            LotQty_G[20] := Counter_G;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetSize(SizeRun_P: Code[10]; Colour_P: Code[35])
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
        NOSPropLine_GT.SetRange("Document No.", "Document No.");
        NOSPropLine_GT.SetRange("Item No.", "Item No.");
        NOSPropLine_GT.SetRange("Size Run", SizeRun_P);
        NOSPropLine_GT.SetRange(Colour, Colour_P);
        NOSPropLine_GT.SetRange("Line Type", NOSPropLine_GT."Line Type"::Size);
        if NOSPropLine_GT.Find('-') then begin
            Size_G[1] := NOSPropLine_GT."Field 1";
            Size_G[2] := NOSPropLine_GT."Field 2";
            Size_G[3] := NOSPropLine_GT."Field 3";
            Size_G[4] := NOSPropLine_GT."Field 4";
            Size_G[5] := NOSPropLine_GT."Field 5";
            Size_G[6] := NOSPropLine_GT."Field 6";
            Size_G[7] := NOSPropLine_GT."Field 7";
            Size_G[8] := NOSPropLine_GT."Field 8";
            Size_G[9] := NOSPropLine_GT."Field 9";
            Size_G[10] := NOSPropLine_GT."Field 10";
            Size_G[11] := NOSPropLine_GT."Field 11";
            Size_G[12] := NOSPropLine_GT."Field 12";
            Size_G[13] := NOSPropLine_GT."Field 13";
            Size_G[14] := NOSPropLine_GT."Field 14";
            Size_G[15] := NOSPropLine_GT."Field 15";
            Size_G[16] := NOSPropLine_GT."Field 16";
            Size_G[17] := NOSPropLine_GT."Field 17";
            Size_G[18] := NOSPropLine_GT."Field 18";
            Size_G[19] := NOSPropLine_GT."Field 19";
            Size_G[20] := NOSPropLine_GT."Field 20";
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertSizeLine(LineNo_P: Integer)
    var
        LineNo1_L: Integer;
    begin
        NOSPropLine_GT.SetRange("Document No.", "Document No.");
        NOSPropLine_GT.SetRange("Item No.", "Item No.");
        NOSPropLine_GT.SetRange("Line No.", LineNo_P);
        NOSPropLine_GT.SetRange("Line Type", NOSPropLine_GT."Line Type"::Size);
        if NOSPropLine_GT.Find('-') then begin
            LineNo1_L := "Line No.";
            Rec := NOSPropLine_GT;
            "Lot Code" := '';
            "Line No." := LineNo1_L + 10000;
        end;
    end;

    [Scope('OnPrem')]
    procedure CalculateSum(var LotLine_PT: Record "NOS Proposal Line")
    var
        S_L: Decimal;
    begin
        LotLine_PT."Total Quantity" := 0;
        if Evaluate(S_L, LotLine_PT."Field 1") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 2") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 3") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 4") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 5") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 6") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 7") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 8") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 9") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 10") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 11") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 12") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 13") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 14") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 15") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 16") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 17") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 18") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 19") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 20") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;

        LotLine_PT.Validate("Total Quantity");
    end;

    [Scope('OnPrem')]
    procedure GetSalesPrice(var LotLine_PT: Record "NOS Proposal Line")
    var
        SalesPrice_LT: Record "Sales Price";
    begin
        SalesPrice_LT.SetRange(SalesPrice_LT."Item No.", LotLine_PT."Item No.");
        SalesPrice_LT.SetRange(SalesPrice_LT."Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
        SalesPrice_LT.SetRange(SalesPrice_LT."Sales Code", LotLine_PT."Price Group");
        SalesPrice_LT.SetFilter(SalesPrice_LT."Starting Date", '<=%1', LotLine_PT."Start Date");
        SalesPrice_LT.SetFilter(SalesPrice_LT."Ending Date", '<=%1', LotLine_PT."Start Date");
        if SalesPrice_LT.Find('+') then
            LotLine_PT."Unit Price" := SalesPrice_LT."Unit Price"
        else begin
            SalesPrice_LT.SetRange(SalesPrice_LT."Starting Date");
            SalesPrice_LT.SetRange(SalesPrice_LT."Ending Date");
            if SalesPrice_LT.Find('+') then
                LotLine_PT."Unit Price" := SalesPrice_LT."Unit Price";
        end;
    end;
}

