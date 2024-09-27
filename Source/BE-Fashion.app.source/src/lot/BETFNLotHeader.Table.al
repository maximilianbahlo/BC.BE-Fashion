/// <summary>
/// [lot]
/// Modules: 
/// </summary>
table 5079211 "BET FN Lot Header"
{
    // Fashion EKM
    // 
    // BEDAV MTH 13.07.15 Neues Feld "Shop Class Code" -> Filialverteiler
    // BEDAV USC 15.10.15 + 27.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV THK 14.12.15 - Größenganggruppe kein Pflichtfeld
    // BEDAV THK 14.04.16 - Ticket 665: Umstellung Lot-Datenmodell -> Loterstellung in CU "Lot Mgt."
    //                    - Feld 6: "Lot Description"
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert

    Caption = 'Lot Header';
    DataCaptionFields = "Item No.", "Lot Code";
    DrillDownPageId = "BET FN Lot List";
    LookupPageId = "BET FN Lot List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            NotBlank = true;

            trigger OnValidate()
            var
                SizeRunAssi: Record "BET FN Size Runs Assigned";
            begin
                if ("Lot Code" <> '') and ("Item No." <> '') then begin
                    SizeRunAssi.SetRange("Item No.", "Item No.");
                    if SizeRunAssi.Find('-') and (SizeRunAssi.Count() = 1) then
                        "Size Run" := SizeRunAssi."Size Run";
                    Validate("Size Run");
                end;
            end;
        }
        field(3; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                CheckLotDetailLines(Rec); // BEDAV THK 14.04.16
            end;
        }
        field(4; "Packing Units"; Integer)
        {
            Caption = 'Packing Units';
            InitValue = 1;
        }
        field(5; "Lot Type"; Option)
        {
            Caption = 'Lot Type';
            Description = 'Fashion EKM';
            OptionCaption = 'Single Colour,Multi Colour';
            OptionMembers = "Single Colour","Multi Colour";
        }
        field(6; "Lot Description"; Text[50])
        {
            Caption = 'Lot Description';
            Description = 'BEDAV THK 14.04.16';
        }
        field(7; "Size Run Group"; Code[10])
        {
            Caption = 'Size Run Group';
            Description = 'Fashion EKM';
            TableRelation = "BET FN Size Run Group";

            trigger OnValidate()
            begin
                CheckLotDetailLines(Rec);  // BEDAV THK 14.04.16
            end;
        }
        field(8; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Description = 'Fashion EKM';
        }
        field(9; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'Fashion EKM';
        }
        field(10; "Quantity per Lot"; Decimal)
        {

            CalcFormula = sum("BET FN Lot Line"."Qty. per Lot Colour" where("Item No." = field("Item No."),
                                                                      "Lot Code" = field("Lot Code"),
                                                                      "Line Type" = const(Colour)));
            Caption = 'Quantity per Lot';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "No. of Colours"; Integer)
        {

            CalcFormula = sum("BET FN Lot Detail Line"."Colour Counter" where("Item No." = field("Item No."),
                                                                        "Lot Code" = field("Lot Code")));
            Caption = 'Nos. of colours';
            Description = 'BEDAV THK 13.04.16 Berechnung auf Lot Detailzeilen umgestellt';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Total Quantity (Base)"; Decimal)
        {

            CalcFormula = sum("BET FN Lot Detail Line".Quantity where("Item No." = field("Item No."),
                                                                "Lot Code" = field("Lot Code")));
            Caption = 'Total Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Description = 'BEDAV THK 13.04.16 Berechnung auf Lot Detailzeilen umgestellt';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Total Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Lot Line"."Sales Amount (Colour,Base)" where("Item No." = field("Item No."),
                                                                             "Lot Code" = field("Lot Code"),
                                                                             "Line Type" = const(Colour)));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "No. of Lots"; Integer)
        {

            CalcFormula = count("BET FN Lot Header" where("Item No." = field("Item No."),
                                                    "Lot Code" = filter(<> '')));
            Caption = 'Nos. of Lots';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Colour Filter"; Code[35])
        {

            Caption = 'Colour Filter';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
        }
        field(17; "Size Filter"; Code[10])
        {

            Caption = 'Size Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(18; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(19; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(20; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";

            trigger OnValidate()
            var
                Ean_LT: Record "BET FN EAN";
            begin
                if "EAN-Code" <> '' then begin
                    Ean_LT.Get("EAN-Code");
                    Ean_LT.TestField("EAN Type", Ean_LT."EAN Type"::Lot);
                end;
            end;
        }
        field(21; "Shop Class Code"; Code[10])
        {
            Caption = 'Shop Class Code';
            Description = 'BEDAV MTH 13.07.15';
            TableRelation = "BET FN Shop Classification";
        }
        field(16; "Created From Order No."; Code[20])
        {
            Caption = 'Created From Order No.';
            Description = 'Fashion EKM';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
    }

    keys
    {
        key(Key1; "Item No.", "Lot Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
    begin
        // BEDAV THK 14.04.16...
        LotDetailLine_LT.Reset();
        LotDetailLine_LT.SetRange("Item No.", "Item No.");
        LotDetailLine_LT.SetRange("Lot Code", "Lot Code");
        if not LotDetailLine_LT.IsEmpty() then
            LotDetailLine_LT.DeleteAll(true);
        // ...BEDAV THK 14.04.16
    end;

    trigger OnInsert()
    var
        LotLoc: Record "BET FN Lot Header";
        LotCode: Code[10];
    begin
        if "Lot Code" = '' then begin
            LotLoc.SetRange("Item No.", "Item No.");
            if LotLoc.Findlast() then
                LotCode := LotLoc."Lot Code"
            else
                LotCode := '000';  // BEDAV THK 14.04.16 statt '0'
            LotCode := IncStr(LotCode);
            Validate("Lot Code", LotCode);
        end;
    end;

    trigger OnModify()
    var
        SalesLine: Record "Purchase Line";
        PurchLine: Record "Sales Line";
        LotNoChangeNotAllowedErr: Label 'Change Lot No. %1 is not allowed because Orders exists for item %2', Comment = '%1 %2';
    begin
        PurchLine.SetRange(Type, PurchLine.Type::Item);
        PurchLine.SetRange("No.", "Item No.");
        PurchLine.SetRange("BET FN Lot Code", "Lot Code");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", "Item No.");
        SalesLine.SetRange("BET FN Lot Code", "Lot Code");
        if not PurchLine.IsEmpty() or not SalesLine.IsEmpty() then
            Error(LotNoChangeNotAllowedErr, "Lot Code", "Item No.");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename does not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure ClearNoField(var Rec_PT: Record "BET FN Lot Line")
    begin
        Rec_PT."Field 1" := '';
        Rec_PT."Field 2" := '';
        Rec_PT."Field 3" := '';
        Rec_PT."Field 4" := '';
        Rec_PT."Field 5" := '';
        Rec_PT."Field 6" := '';
        Rec_PT."Field 7" := '';
        Rec_PT."Field 8" := '';
        Rec_PT."Field 9" := '';
        Rec_PT."Field 10" := '';
        Rec_PT."Field 11" := '';
        Rec_PT."Field 12" := '';
        Rec_PT."Field 13" := '';
        Rec_PT."Field 14" := '';
        Rec_PT."Field 15" := '';
        Rec_PT."Field 16" := '';
        Rec_PT."Field 17" := '';
        Rec_PT."Field 18" := '';
        Rec_PT."Field 19" := '';
        Rec_PT."Field 20" := '';
    end;

    procedure DescriptionCreate(LotHead_PT: Record "BET FN Lot Header") LotDescription: Text[200]
    var
        LotLine_LT: Record "BET FN Lot Line";
        ColoursTxt: Label ' Colours (';
        InTxt: Label ' in ';
        LotTxt: Label '-th Lot';
    begin
        LotDescription := '';
        if (LotHead_PT."Item No." <> '') and (LotHead_PT."Lot Code" <> '') then begin
            LotHead_PT.CalcFields(LotHead_PT."Quantity per Lot", LotHead_PT."No. of Colours");
            if LotHead_PT."Packing Units" > 1 then
                LotDescription := CopyStr(Format(LotHead_PT."Packing Units") + ' x ', 1, 200);
            LotDescription := CopyStr(LotDescription + Format(LotHead_PT."Quantity per Lot") + LotTxt, 1, 200);
            LotLine_LT.SetRange("Item No.", LotHead_PT."Item No.");
            LotLine_LT.SetRange("Lot Code", LotHead_PT."Lot Code");
            LotLine_LT.SetRange("Line Type", LotLine_LT."Line Type"::Colour);

            if LotHead_PT."No. of Colours" = 1 then begin
                if LotLine_LT.Find('-') then
                    LotDescription := CopyStr(LotDescription + InTxt + DelChr(LotLine_LT.Text, '>', ' '), 1, 200);
            end else
                if LotLine_LT.Find('-') then begin
                    LotDescription := CopyStr(LotDescription + InTxt + Format(LotHead_PT."No. of Colours") + ColoursTxt, 1, 200);
                    repeat
                        LotDescription := CopyStr(LotDescription + DelChr(LotLine_LT.Text, '>', ' ') + '/', 1, 200);
                    until LotLine_LT.Next() = 0;
                    LotDescription := DelChr(LotDescription, '>', '/');
                    LotDescription := CopyStr(LotDescription + ')', 1, 200);
                end;
        end;
    end;

    procedure TestOfIncluding(LotHead_PT: Record "BET FN Lot Header"; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColCode_P: Code[10]) Found: Boolean
    var
        LotLine_LT: Record "BET FN Lot Line";
        Size_L: array[20] of Code[10];
        Qty_L: array[20] of Decimal;
        i_L: Integer;
        SizeCounter_L: Integer;
    begin
        Found := true;

        if LotHead_PT."Size Run" <> SizeRunCode_P then
            Found := false
        else begin
            LotLine_LT.SetRange(LotLine_LT."Item No.", LotHead_PT."Item No.");
            LotLine_LT.SetRange(LotLine_LT."Lot Code", LotHead_PT."Lot Code");
            LotLine_LT.SetRange(LotLine_LT."Line Type", LotLine_LT."Line Type"::Size);
            if not LotLine_LT.Find('-') then
                Found := false
            else begin
                Clear(Size_L);
                Size_L[1] := LotLine_LT."Field 1";
                Size_L[2] := LotLine_LT."Field 2";
                Size_L[3] := LotLine_LT."Field 3";
                Size_L[4] := LotLine_LT."Field 4";
                Size_L[5] := LotLine_LT."Field 5";
                Size_L[6] := LotLine_LT."Field 6";
                Size_L[7] := LotLine_LT."Field 7";
                Size_L[8] := LotLine_LT."Field 8";
                Size_L[9] := LotLine_LT."Field 9";
                Size_L[10] := LotLine_LT."Field 10";
                Size_L[11] := LotLine_LT."Field 11";
                Size_L[12] := LotLine_LT."Field 12";
                Size_L[13] := LotLine_LT."Field 13";
                Size_L[14] := LotLine_LT."Field 14";
                Size_L[15] := LotLine_LT."Field 15";
                Size_L[16] := LotLine_LT."Field 16";
                Size_L[17] := LotLine_LT."Field 17";
                Size_L[18] := LotLine_LT."Field 18";
                Size_L[19] := LotLine_LT."Field 19";
                Size_L[20] := LotLine_LT."Field 20";
                SizeCounter_L := 0;
                for i_L := 1 to 20 do
                    if Size_L[i_L] = SizeCode_P then
                        SizeCounter_L := i_L;

                if SizeCounter_L = 0 then
                    exit(false);

                LotLine_LT.SetRange("Line Type", LotLine_LT."Line Type"::Colour);
                LotLine_LT.SetRange(Colour, ColCode_P);
                if not LotLine_LT.FindFirst() then
                    Found := false
                else begin
                    Clear(Qty_L);
                    if not Evaluate(Qty_L[1], LotLine_LT."Field 1") then
                        Qty_L[1] := 0;
                    if not Evaluate(Qty_L[2], LotLine_LT."Field 2") then
                        Qty_L[2] := 0;
                    if not Evaluate(Qty_L[3], LotLine_LT."Field 3") then
                        Qty_L[3] := 0;
                    if not Evaluate(Qty_L[4], LotLine_LT."Field 4") then
                        Qty_L[4] := 0;
                    if not Evaluate(Qty_L[5], LotLine_LT."Field 5") then
                        Qty_L[5] := 0;
                    if not Evaluate(Qty_L[6], LotLine_LT."Field 6") then
                        Qty_L[6] := 0;
                    if not Evaluate(Qty_L[7], LotLine_LT."Field 7") then
                        Qty_L[7] := 0;
                    if not Evaluate(Qty_L[8], LotLine_LT."Field 8") then
                        Qty_L[8] := 0;
                    if not Evaluate(Qty_L[9], LotLine_LT."Field 9") then
                        Qty_L[9] := 0;
                    if not Evaluate(Qty_L[10], LotLine_LT."Field 10") then
                        Qty_L[10] := 0;
                    if not Evaluate(Qty_L[11], LotLine_LT."Field 11") then
                        Qty_L[11] := 0;
                    if not Evaluate(Qty_L[12], LotLine_LT."Field 12") then
                        Qty_L[12] := 0;
                    if not Evaluate(Qty_L[13], LotLine_LT."Field 13") then
                        Qty_L[13] := 0;
                    if not Evaluate(Qty_L[14], LotLine_LT."Field 14") then
                        Qty_L[14] := 0;
                    if not Evaluate(Qty_L[15], LotLine_LT."Field 15") then
                        Qty_L[15] := 0;
                    if not Evaluate(Qty_L[16], LotLine_LT."Field 16") then
                        Qty_L[16] := 0;
                    if not Evaluate(Qty_L[17], LotLine_LT."Field 17") then
                        Qty_L[17] := 0;
                    if not Evaluate(Qty_L[18], LotLine_LT."Field 18") then
                        Qty_L[18] := 0;
                    if not Evaluate(Qty_L[19], LotLine_LT."Field 19") then
                        Qty_L[19] := 0;
                    if not Evaluate(Qty_L[20], LotLine_LT."Field 20") then
                        Qty_L[20] := 0;
                    if Qty_L[SizeCounter_L] = 0 then
                        Found := false;
                end;
            end;
        end;
    end;

    procedure CreateEANCard(LotHead_PT: Record "BET FN Lot Header")
    var
        BETFNEAN2: Record "BET FN EAN";
        BETFNEAN: Record "BET FN EAN";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        Item: Record Item;
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        EANLodeLengthErr: label 'EAN Code length has to be equal than 12 characters without checksum';
    begin
        Item.Get(LotHead_PT."Item No.");
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."EAN Codes" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("EAN Codes"));
        BETFNEAN2.Reset();
        BETFNEAN2.SetCurrentKey("Item No.");
        BETFNEAN2.SetRange("Item No.", LotHead_PT."Item No.");
        BETFNEAN2.SetRange("EAN Type", BETFNEAN2."EAN Type"::Lot);
        BETFNEAN2.SetRange("Size Run", LotHead_PT."Size Run");
        BETFNEAN2.SetRange("Lot Code", LotHead_PT."Lot Code");
        if BETFNEAN2.IsEmpty() then begin
            BETFNEAN.Init();
            BETFNEAN.Code := NoSeries.GetNextNo(BETFNFashionSetup."EAN Codes", WorkDate(), true);
            if StrLen(BETFNEAN.Code) > 12 then
                error(EANLodeLengthErr);
            BETFNEAN.Code := BETFNCreateVrntsAndMore.CreateNewEAN(CopyStr(BETFNEAN.Code, 1, 12));
            BETFNEAN."Size Run" := LotHead_PT."Size Run";
            BETFNEAN."EAN Type" := BETFNEAN."EAN Type"::Lot;

            BETFNEAN."Lot Code" := LotHead_PT."Lot Code";

            LotHead_PT.CalcFields(LotHead_PT."No. of Colours");
            if LotHead_PT."No. of Colours" = 1 then begin
                BETFNLotDetailLine.Reset();
                BETFNLotDetailLine.SetRange("Item No.", LotHead_PT."Item No.");
                BETFNLotDetailLine.SetRange("Lot Code", LotHead_PT."Lot Code");
                BETFNLotDetailLine.SetRange("QM Lot Type",BETFNLotDetailLine."QM Lot Type"::"Normal Lot");
                BETFNLotDetailLine.FindFirst();
                BETFNEAN."Colour Code" := BETFNLotDetailLine.Colour;  // BEDAV USC 15.10.15
            end;
            BETFNEAN."Item No." := Item."No.";
            BETFNEAN."Vendor No." := Item."Vendor No.";
#pragma warning disable AL0432
            BETFNEAN."Vendor Item No." := CopyStr(Item."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
            BETFNEAN."Vendor Item No. 50" := Item."Vendor Item No.";

            BETFNEAN.Description := Item.Description;
            BETFNEAN.Season := Item."BET FN Season";
            // EAN_LT."Product Group Code"  := Item_LT."Product Group Code";  // beterna CLI 09.12.2018
            BETFNEAN."Item Category Code" := Item."Item Category Code";
            BETFNEAN."Label Type" := Item."BET FN Label Type";
            BETFNEAN."No. Series" := BETFNFashionSetup."EAN Codes";

            BETFNEAN.Description := Item.Description;
            BETFNEAN.Season := Item."BET FN Season";

            BETFNEAN.Insert();
            "EAN-Code" := BETFNEAN.Code;
            Modify();
        end;
    end;

    procedure ShortDescriptionCreate(ItemNo_P: Code[20]; LotCode_P: Code[10]) LotDescription: Text[200]
    var
        LotHeader_LT: Record "BET FN Lot Header";
        LotLine2_LT: Record "BET FN Lot Line";
        LotLine_LT: Record "BET FN Lot Line";
        xColour_L: Code[35];
        LotTxt: Label '-th Lot';
        ColoursTemp_L: Text[200];
    begin
        // Fashion EKM
        // BEDAV USC 27.10.15 xColour_L Code10 => Code35
        LotDescription := '';
        if (LotCode_P = '') or (ItemNo_P = '') then
            exit;

        xColour_L := '';

        if LotHeader_LT.Get(ItemNo_P, LotCode_P) then begin
            LotHeader_LT.CalcFields(LotHeader_LT."Quantity per Lot");
            if LotHeader_LT."Packing Units" > 1 then
                LotDescription := CopyStr(Format(LotHeader_LT."Packing Units") + ' x ', 1, 200);
            LotDescription := CopyStr(LotDescription + Format(LotHeader_LT."Quantity per Lot") + LotTxt, 1, 200);

            if LotLine_LT.FindFirst() then begin
                LotLine2_LT.Reset();
                LotLine2_LT.SetRange("Item No.", LotHeader_LT."Item No.");
                LotLine2_LT.SetRange("Lot Code", LotHeader_LT."Lot Code");
                LotLine2_LT.SetRange("Line Type", LotLine2_LT."Line Type"::Colour);
                LotLine2_LT.SetFilter(Colour, '<>%1', LotLine_LT.Colour);
                if LotLine2_LT.IsEmpty() then
                    LotDescription := CopyStr(LotDescription + DelChr(LotLine_LT.Text, '>', ' '), 1, 200)
                else begin
                    LotLine2_LT.SetRange(Colour);
                    LotLine2_LT.SetCurrentKey("Item No.", "Line Type", "Lot Code", Colour);
                    if LotLine2_LT.Find('-') then begin
                        repeat
                            if LotLine2_LT.Colour <> xColour_L then begin
                                ColoursTemp_L := CopyStr(ColoursTemp_L + DelChr(LotLine2_LT.Text, '>', ' ') + '/', 1, MaxStrLen(ColoursTemp_L));
                                xColour_L := LotLine2_LT.Colour;
                            end
                        until LotLine2_LT.Next() = 0;

                        ColoursTemp_L := DelChr(ColoursTemp_L, '>', '/');
                        LotDescription := CopyStr(LotDescription + ' ' + ColoursTemp_L, 1, 200);
                    end;
                end;
            end;
        end;

        LotDescription := CopyStr(LotDescription, 1, 23);  // Anzeige in Caption auf max 30 Zeichen begrenzt
    end;

    local procedure CheckLotDetailLines(LotHeader_PT: Record "BET FN Lot Header")
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        SizeRangeDeletionErr: Label 'You can not delete the size range. Ther are still lot lines.';
    begin
        // BEDAV THK 14.04.16
        if (LotHeader_PT."Size Run" = '') and (LotHeader_PT."Size Run Group" = '') then begin
            LotDetailLine_LT.Reset();
            LotDetailLine_LT.SetRange("Item No.", LotHeader_PT."Item No.");
            LotDetailLine_LT.SetRange("Lot Code", LotHeader_PT."Lot Code");
            if not LotDetailLine_LT.IsEmpty() then
                Error(SizeRangeDeletionErr);
        end;
    end;
}

