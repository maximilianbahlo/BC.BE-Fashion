/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
table 5138700 "BET FN Bundle Line"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV USC 29.10.15 Copy + Paste - Fehler behoben

    Caption = 'Bundle Line';
    DataCaptionFields = "Bundle No.", "Item No.";

    fields
    {
        field(1; "Bundle No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bundle No.';
            TableRelation = Item;
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(5; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Colour,Size';
            OptionMembers = Colour,Size;
        }
        field(6; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                SizeRunsAssi_LT: Record "BET FN Size Runs Assigned";
            begin
                if Colour <> '' then begin
                    ColAssi.Get("Item No.", Colour);
                    if Text = '' then
                        Text := ColAssi."Colour Description";
                    SizeRunsAssi_LT.Reset();
                    SizeRunsAssi_LT.SetCurrentKey(SizeRunsAssi_LT."Item No.");
                    SizeRunsAssi_LT.SetRange(SizeRunsAssi_LT."Item No.", "Item No.");
                    if SizeRunsAssi_LT.FindFirst() and (SizeRunsAssi_LT.Count() = 1) then
                        Validate("Size Run", SizeRunsAssi_LT."Size Run");
                end;
            end;
        }
        field(7; "Packing Units"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Packing Units';

            trigger OnValidate()
            var
                DoNotWriteQuantityInSizeLineErr: Label 'Don''t write quantity in the size line.';
            begin
                if "Line Type" = "Line Type"::Size then
                    if "Packing Units" <> 0 then
                        Error(DoNotWriteQuantityInSizeLineErr);

                CalculateSum(Rec);

                Lotmatrix2.SetRange("Item No.", "Item No.");
                Lotmatrix2.SetRange(Lotmatrix2."Line Type", "Line Type"::Colour);
                Lotmatrix2.SetRange(Lotmatrix2."Lot Code", "Lot Code");
                Lotmatrix2.SetFilter(Lotmatrix2."Line No.", '<>%1', "Line No.");
                if Lotmatrix2.Find('-') then
                    repeat
                        Lotmatrix2."Packing Units" := "Packing Units";
                        CalculateSum(Lotmatrix2);
                        Lotmatrix2.Modify();
                    until Lotmatrix2.Next() = 0;
            end;
        }
        field(8; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("Lot Code") then begin
                    if "Line Type" <> "Line Type"::Size then begin
                        LotmatrixOld.SetRange(LotmatrixOld."Item No.", "Item No.");
                        LotmatrixOld.SetRange(LotmatrixOld."Line Type", 0);
                        LotmatrixOld.SetRange(LotmatrixOld."Lot Code", "Lot Code");
                        if LotmatrixOld.Find('-') then begin
                            "Packing Units" := LotmatrixOld."Packing Units";
                        end;
                    end;
                end;
            end;
        }
        field(9; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                BundlLine_LT: Record "BET FN Bundle Line";
            begin
                if "Line Type" = "Line Type"::Colour then
                    if not BundlLine_LT.Get("Bundle No.", "Item No.", "Line No." - 1) then begin
                        BundlLine_LT.Init();
                        BundlLine_LT."Bundle No." := "Bundle No.";
                        BundlLine_LT."Item No." := "Item No.";
                        BundlLine_LT."Line No." := "Line No." - 1;
                        BundlLine_LT."Line Type" := BundlLine_LT."Line Type"::Size;
                        BundlLine_LT.Colour := Colour;
                        BundlLine_LT."Size Run" := "Size Run";
                        FillSizes(BundlLine_LT);
                        BundlLine_LT.Insert();
                    end;
            end;
        }
        field(10; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(11; "Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Cost';

            trigger OnValidate()
            begin
                CalculateSum(Rec);
            end;
        }
        field(12; "Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Gross Sales Price';
        }
        field(13; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
        }
        field(30; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 1") then begin
                                "Field 1" := '';
                                NewQty := 0;
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 1" <> xRec."Field 1" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 1" := xRec."Field 1";
                end;
            end;
        }
        field(31; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 2") then begin
                                NewQty := 0;
                                "Field 2" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 2" <> xRec."Field 2" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 2" := xRec."Field 2";
                end;
            end;
        }
        field(32; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 3") then begin
                                NewQty := 0;
                                "Field 3" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 3" <> xRec."Field 3" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 3" := xRec."Field 3";
                end;
            end;
        }
        field(33; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 4") then begin
                                NewQty := 0;
                                "Field 4" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 4" <> xRec."Field 4" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 4" := xRec."Field 4";
                end;
            end;
        }
        field(34; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 5") then begin
                                NewQty := 0;
                                "Field 5" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 5" <> xRec."Field 5" then begin
                            LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 5" := xRec."Field 5";
                end;
            end;
        }
        field(35; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 6") then begin
                                NewQty := 0;
                                "Field 6" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 6" <> xRec."Field 6" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 6" := xRec."Field 6";
                end;
            end;
        }
        field(36; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 7") then begin
                                NewQty := 0;
                                "Field 7" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 7" <> xRec."Field 7" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 7" := xRec."Field 7";
                end;
            end;
        }
        field(37; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 8") then begin
                                NewQty := 0;
                                "Field 8" := ''
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 8" <> xRec."Field 8" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 8" := xRec."Field 8";
                end;
            end;
        }
        field(38; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 9") then begin
                                NewQty := 0;
                                "Field 9" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 9" <> xRec."Field 9" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 9" := xRec."Field 9";
                end;
            end;
        }
        field(39; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 10") then begin
                                NewQty := 0;
                                "Field 10" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 10" <> xRec."Field 10" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 10" := xRec."Field 10";
                end;
            end;
        }
        field(40; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 11") then begin
                                NewQty := 0;
                                "Field 11" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 11" <> xRec."Field 11" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 11" := xRec."Field 11";
                end;
            end;
        }
        field(41; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 12") then begin
                                NewQty := 0;
                                "Field 12" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 12" <> xRec."Field 12" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 12" := xRec."Field 12";
                end;
            end;
        }
        field(42; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 13") then begin
                                NewQty := 0;
                                "Field 13" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 13" <> xRec."Field 13" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 13" := xRec."Field 13";
                end;
            end;
        }
        field(43; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 14") then begin
                                NewQty := 0;
                                "Field 14" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 14" <> xRec."Field 14" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 14" := xRec."Field 14";
                end;
            end;
        }
        field(44; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 15") then begin
                                NewQty := 0;
                                "Field 15" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 15" <> xRec."Field 15" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 15" := xRec."Field 15";
                end;
            end;
        }
        field(45; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 16") then begin
                                NewQty := 0;
                                "Field 16" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 16" <> xRec."Field 16" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 16" := xRec."Field 16";
                end;
            end;
        }
        field(46; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 17") then begin
                                NewQty := 0;
                                "Field 17" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 17" <> xRec."Field 17" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 17" := xRec."Field 17";
                end;
            end;
        }
        field(47; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 18") then begin
                                NewQty := 0;
                                "Field 18" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 18" <> xRec."Field 18" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 18" := xRec."Field 18";
                end;
            end;
        }
        field(48; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 19") then begin
                                NewQty := 0;
                                "Field 19" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 19" <> xRec."Field 19" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 19" := xRec."Field 19";
                end;
            end;
        }
        field(49; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Colour:
                        begin
                            if not Evaluate(NewQty, "Field 20") then begin
                                NewQty := 0;
                                "Field 20" := '';
                            end;
                            CalculateSum(Rec);
                        end;
                    "Line Type"::Size:
                        begin
                            if "Field 20" <> xRec."Field 20" then begin
                                LotLineSizeRun.Modify();
                            end;
                        end;
                    else
                        "Field 20" := xRec."Field 20";
                end;
            end;
        }
        field(60; "Qty. per Lot Colour"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. per Lot Colour';
            DecimalPlaces = 0 : 3;
            Description = 'Anzahl=1';
            Editable = false;
        }
        field(61; "Quantity per Lot"; Decimal)
        {

            CalcFormula = Sum("BET FN Bundle Line"."Qty. per Lot Colour" WHERE("Bundle No." = FIELD("Bundle No."),
                                                                         "Line Type" = CONST(Colour)));
            Caption = 'Quantity per Lot';
            DecimalPlaces = 0 : 3;
            Description = 'Anzahl=1 FF';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "Amount per Lot Colour"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Amount per Lot Colour';
            Description = 'Anzahl=1';
            Editable = false;
        }
        field(63; "Sales Amount per Lot"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            CalcFormula = Sum("BET FN Bundle Line"."Amount per Lot Colour" WHERE("Bundle No." = FIELD("Bundle No."),
                                                                           "Line Type" = CONST(Colour)));
            Caption = 'Sales Amount per Lot';
            Description = 'Anzahl=1 FF';
            Editable = false;
            FieldClass = FlowField;
        }
        field(65; "Total Quantity (Colour,Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Quantity (Colour,Base)';
            Description = 'Anzahl>1';
            Editable = false;
        }
        field(66; "Sales Amount (Colour,Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Sales Amount (Colour,Base)';
            Description = 'Anzahl>1';
            Editable = false;
        }
        field(68; "Purchase Amount (Colour,Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Purchase Amount (Colour,Base)';
            Description = 'Anzahl>1';
            Editable = false;
        }
        field(72; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Unit Price';
            Description = 'pro Teil';
        }
        field(73; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
    }

    keys
    {
        key(Key1; "Bundle No.", "Item No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = "Packing Units", "Qty. per Lot Colour", "Amount per Lot Colour";
        }
        key(Key2; "Bundle No.", "Item No.", "Line Type", Colour)
        {
            SumIndexFields = "Packing Units", "Qty. per Lot Colour", "Amount per Lot Colour", "Total Quantity (Colour,Base)", "Sales Amount (Colour,Base)";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        RecRefToCheck_GTR.GetTable(Rec);
        FashCheckMgt_GC.CheckDelete(RecRefToCheck_GTR);
    end;

    trigger OnInsert()
    begin
        LotMatrix.SetRange("Item No.", "Item No.");
        LotMatrix.SetRange("Line Type", LotMatrix."Line Type"::Size);
        if LotMatrix.Find('-') then begin
            "Unit Cost" := LotMatrix."Unit Cost";
            "Unit Price" := LotMatrix."Unit Price";
        end;
        if ("Line Type" = "Line Type"::Colour) and ("Packing Units" = 0) then begin
            "Packing Units" := 1;
        end;
    end;

    trigger OnModify()
    begin
        RecRefToCheck_GTR.GetTable(Rec);
        FashCheckMgt_GC.CheckModify(RecRefToCheck_GTR);
    end;

    var
        ColAssi: Record "BET FN Colours Assigned";
        LotLineSizeRun: Record "BET FN Bundle Line";
        LotMatrix: Record "BET FN Bundle Line";
        Lotmatrix2: Record "BET FN Bundle Line";
        LotmatrixOld: Record "BET FN Bundle Line";
        FashCheckMgt_GC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_GTR: RecordRef;
        NewQty: Decimal;
        s: Decimal;

    [Scope('OnPrem')]
    procedure CalculateSum(var "20LotZeile": Record "BET FN Bundle Line"): Decimal
    begin
        "20LotZeile"."Qty. per Lot Colour" := 0;
        if Evaluate(s, "20LotZeile"."Field 1") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 2") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 3") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 4") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 5") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 6") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 7") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 8") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 9") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 10") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 11") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 12") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 13") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 14") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 15") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 16") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 17") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 18") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 19") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;
        if Evaluate(s, "20LotZeile"."Field 20") then
            "20LotZeile"."Qty. per Lot Colour" := "20LotZeile"."Qty. per Lot Colour" + s;

        "20LotZeile"."Sales Amount (Colour,Base)" := "20LotZeile"."Qty. per Lot Colour" * "20LotZeile"."Unit Price";
        "20LotZeile"."Total Quantity (Colour,Base)" := "20LotZeile"."Qty. per Lot Colour" * "20LotZeile"."Packing Units";
        "20LotZeile"."Sales Amount (Colour,Base)" := "20LotZeile"."Sales Amount (Colour,Base)" * "20LotZeile"."Packing Units";
        "20LotZeile"."Sales Amount (Colour,Base)" := "20LotZeile"."Unit Cost" * "20LotZeile"."Qty. per Lot Colour"
          * "20LotZeile"."Packing Units";
    end;

    [Scope('OnPrem')]
    procedure FillSizes(var BundleLine_PT: Record "BET FN Bundle Line")
    var
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        Counter_L: Integer;
        SizeTab_L: array[20] of Code[10];
    begin
        SizesAssi_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssi_LT.SetRange(SizesAssi_LT."Size Run", BundleLine_PT."Size Run");
        Counter_L := 1;
        if SizesAssi_LT.Find('-') then
            repeat
                SizeTab_L[Counter_L] := SizesAssi_LT.Size;
                Counter_L := Counter_L + 1;
            until SizesAssi_LT.Next() = 0;

        BundleLine_PT."Lot Code" := '';
        BundleLine_PT."Field 1" := SizeTab_L[1];
        BundleLine_PT."Field 2" := SizeTab_L[2];
        BundleLine_PT."Field 3" := SizeTab_L[3];
        BundleLine_PT."Field 4" := SizeTab_L[4];
        BundleLine_PT."Field 5" := SizeTab_L[5];
        BundleLine_PT."Field 6" := SizeTab_L[6];
        BundleLine_PT."Field 7" := SizeTab_L[7];
        BundleLine_PT."Field 8" := SizeTab_L[8];
        BundleLine_PT."Field 9" := SizeTab_L[9];
        BundleLine_PT."Field 10" := SizeTab_L[10];
        BundleLine_PT."Field 11" := SizeTab_L[11];
        BundleLine_PT."Field 12" := SizeTab_L[12];
        BundleLine_PT."Field 13" := SizeTab_L[13];
        BundleLine_PT."Field 14" := SizeTab_L[14];
        BundleLine_PT."Field 15" := SizeTab_L[15];
        BundleLine_PT."Field 16" := SizeTab_L[16];
        BundleLine_PT."Field 17" := SizeTab_L[17];
        BundleLine_PT."Field 18" := SizeTab_L[18];
        BundleLine_PT."Field 19" := SizeTab_L[19];
        BundleLine_PT."Field 20" := SizeTab_L[20];

    end;

    [Scope('OnPrem')]
    procedure CreateBOM(Bundle_PT: Record "BET FN Bundle Line")
    var
        SizeRuns_LT: Record "BET FN Size Runs Total";
        SizeRunsAssi_LT: Record "BET FN Size Runs Assigned";
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        BundleColour_LT: Record "BET FN Bundle Line";
        BundleSize_LT: Record "BET FN Bundle Line";
        BOM_LT: Record "BOM Component";
        Item_LT: Record Item;
        ItemVar_LT: Record "Item Variant";
        BundleColourRef_L: RecordRef;
        BundleColourFieldRef_L: FieldRef;
        BundleSizeRef_L: RecordRef;
        BundleSizeFieldRef_L: FieldRef;
        Qty_L: Decimal;
        i: Integer;
        Size_L: Code[10];
        LineNo_L: Integer;
    begin
        TestField(Status, Status::Open);

        BOM_LT.Reset();
        BOM_LT.SetRange(BOM_LT."Parent Item No.", Bundle_PT."Bundle No.");
        BOM_LT.DeleteAll(true);

        BundleColour_LT.Reset();
        BundleColour_LT.SetRange(BundleColour_LT."Bundle No.", Bundle_PT."Bundle No.");
        BundleColour_LT.SetRange(BundleColour_LT."Line Type", BundleColour_LT."Line Type"::Colour);
        BundleColour_LT.SetFilter(BundleColour_LT."Item No.", '<>%1', '');
        if BundleColour_LT.Find('-') then
            repeat
                BundleSize_LT.Get(BundleColour_LT."Bundle No.", BundleColour_LT."Item No.", BundleColour_LT."Line No." - 1);
                BundleColourRef_L.GetTable(BundleColour_LT);
                for i := Bundle_PT.FieldNo(Bundle_PT."Field 1") to Bundle_PT.FieldNo(Bundle_PT."Field 20") do begin
                    BundleColourFieldRef_L := BundleColourRef_L.Field(i);
                    if not Evaluate(Qty_L, Format(BundleColourFieldRef_L.Value())) then
                        Qty_L := 0;
                    if Qty_L <> 0 then begin
                        Size_L := '';
                        BundleSizeRef_L.GetTable(BundleSize_LT);
                        BundleSizeFieldRef_L := BundleSizeRef_L.Field(i);
                        Size_L := Format(BundleSizeFieldRef_L.Value());
                        SizeRunsAssi_LT.Get(BundleColour_LT."Size Run", BundleColour_LT."Item No.");
                        SizeRuns_LT.Get(BundleColour_LT."Size Run");
                        SizesAssi_LT.Get(BundleColour_LT."Size Run", Size_L);
                        ItemVar_LT.Reset();
                        ItemVar_LT.SetCurrentKey(ItemVar_LT."Item No.", ItemVar_LT."BET FN Size Run", ItemVar_LT."BET FN Size", ItemVar_LT."BET FN Colour");
                        ItemVar_LT.SetRange(ItemVar_LT."Item No.", BundleColour_LT."Item No.");
                        ItemVar_LT.SetRange(ItemVar_LT."BET FN Colour", BundleColour_LT.Colour);
                        ItemVar_LT.SetRange(ItemVar_LT."BET FN Size Run", BundleColour_LT."Size Run");
                        ItemVar_LT.SetRange(ItemVar_LT."BET FN Size", Size_L);
                        ItemVar_LT.FindFirst();
                        Item_LT.Get(BundleColour_LT."Item No.");
                        BOM_LT.Reset();
                        BOM_LT.Init();
                        BOM_LT."Parent Item No." := Bundle_PT."Bundle No.";
                        LineNo_L := LineNo_L + 1000;
                        BOM_LT."Line No." := LineNo_L;
                        BOM_LT.Type := BOM_LT.Type::Item;
                        BOM_LT."No." := BundleColour_LT."Item No.";
                        BOM_LT.Description := Item_LT.Description;
                        BOM_LT."Unit of Measure Code" := Item_LT."Purch. Unit of Measure";
                        BOM_LT."Quantity per" := Qty_L;
                        BOM_LT."Variant Code" := ItemVar_LT.Code;
                        BOM_LT."BET FN Component Colour" := BundleColour_LT.Colour;
                        BOM_LT."BET FN Component Size Run" := BundleColour_LT."Size Run";
                        BOM_LT."BET FN Component Size" := Size_L;
                        BOM_LT.Insert();
                    end;
                end;
                BundleColour_LT.Status := BundleColour_LT.Status::Released;
                BundleColour_LT.Modify();
                BundleSize_LT.Status := BundleSize_LT.Status::Released;
                BundleSize_LT.Modify();
            until BundleColour_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure DeleteBOM(Bundle_PT: Record "BET FN Bundle Line")
    var
        BOM_LT: Record "BOM Component";
        Bundle_LT: Record "BET FN Bundle Line";
    begin
        TestField(Status, Status::Released);

        BOM_LT.Reset();
        BOM_LT.SetRange(BOM_LT."Parent Item No.", Bundle_PT."Bundle No.");
        BOM_LT.DeleteAll(true);

        Bundle_LT.SetRange(Bundle_LT."Bundle No.", Bundle_PT."Bundle No.");
        Bundle_PT.ModifyAll(Bundle_PT.Status, Bundle_PT.Status::Open);
    end;
}

