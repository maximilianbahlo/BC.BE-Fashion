/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
table 5407654 "BET FN Logistic Correction Ln"
{
    // BEDAV SCH ASH 160125 : Basiseinheit von Artikel übernehmen
    // BEDAV FD 29.04.16  - Feldlänge neues Farbdatenmodell Code10 --> Code35
    // BEDAV USC 19.01.17 - Feldlänge von Colour Text Text30=>Text50 (#823)
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna SFI 11.06.18 1118 Unit Cost, new fkt.CalcCosts
    // beterna MTH 15.08.18 div. Optimierungen #1186

    Caption = 'Logistic Correction Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Logistic Correction Hdr";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
            Caption = 'Line No.';
            Editable = false;
        }
        field(4; "Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry Type';
            OptionCaption = 'Positive Adjmt.,Negative Adjmt.';
            OptionMembers = "Positive Adjmt.","Negative Adjmt.";
        }
        field(5; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> xRec."Item No." then begin   //beterna MTH 15.08.18 statt: "Item No." = ''
                    Validate("Variant Code", '');    //beterna MTH 15.08.18

                    "Item No. 2" := '';
                    "Item Description" := '';
                end;

                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                    "Item Description" := Item_LT.Description;

                    GetSingleFashionAttributes(Rec);

                    Item_LT.TestField("Base Unit of Measure");    //beterna MTH 15.08.18
                    "Unit of Measure Code" := Item_LT."Base Unit of Measure";     //### BEDAV SCH ASH 160125

                    CreateDim(Database::Item, "Item No.",
                              Database::Location, "Location Code");

                    CalcCosts(Rec); // Fashion beterna SFI 11.06.18
                end;
            end;
        }
        field(6; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Variant Code"));
                GetEAN(Rec);
                CalcCosts(Rec); // Fashion beterna SFI 11.06.18
            end;
        }
        field(7; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;

            trigger OnValidate()
            begin
                CreateDim(Database::Item, "Item No.",
                          Database::Location, "Location Code");
                CalcCosts(Rec); // Fashion beterna SFI 11.06.18
            end;
        }
        field(8; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(9; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."))
            else
            if ("Item No." = FILTER('')) "BET FN Size Runs Total";

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(10; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Size));
            end;
        }
        field(11; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV FD 29.04.16 Code10 -> Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(12; "Colour Text"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 19.01.17 Text30=>Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Vendor Item No."; Text[50])
        {

            CalcFormula = Lookup(Item."Vendor Item No." WHERE("No." = FIELD("Item No.")));
            Caption = 'Vendor Item No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = if ("Item No." = FILTER(<> ''),
                                "Variant Code" = FILTER(= '')) "BET FN EAN" WHERE("Item No." = FIELD("Item No."))
            else
            if ("Item No." = FILTER(<> ''),
                                         "Variant Code" = FILTER(<> '')) "BET FN EAN" WHERE("Item No." = FIELD("Item No."),
                                                                                 "Variant Code" = FIELD("Variant Code"));

            trigger OnValidate()
            var
                EAN_LT: Record "BET FN EAN";
            begin
                if "EAN-Code" <> '' then begin
                    if not EAN_LT.Get("EAN-Code") then
                        Clear(EAN_LT);
                    "Item No." := EAN_LT."Item No.";
                    "EAN-Code" := EAN_LT.Code;
                    Validate("Variant Code", EAN_LT."Variant Code");
                end;
            end;
        }
        field(16; "Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
        }
        field(17; "Reason Description"; Text[100])
        {

            CalcFormula = Lookup("Reason Code".Description WHERE(Code = FIELD("Reason Code")));
            Caption = 'Reason Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) <> Action::LookupOK then
                    exit;

                Validate("Item No.", Item_LT."No.");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end else
                    Validate("Item No.", '');
            end;
        }
        field(19; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(20; "Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Business Posting Group";
        }
        field(21; "Unit Cost (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Unit Cost (LCY)';
        }
        field(22; "Dimension Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
        field(23; "Shortcut Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            end;
        }
        field(24; "Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
            end;
        }
        field(25; "Unit of Measure Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                //SCH AxS 14.03.16... Es wird immer mit der Basiseinheit des Artikels gearbeitet
                TestField("Item No.");
                Item_LT.Get("Item No.");
                TestField("Unit of Measure Code", Item_LT."Base Unit of Measure");
            end;
        }
        #region [pmde]
        field(26; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            DataClassification = CustomerContent;
            Description = 'beterna THK 06.05.2020';
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));

            trigger OnValidate()
            begin
                // beterna THK 06.05.20
                if "Zone Code" <> xRec."Zone Code" then
                    "Bin Code" := '';
            end;
        }
        field(27; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            DataClassification = CustomerContent;
            Description = 'beterna THK 06.05.2020';
            TableRelation = if ("Zone Code" = FILTER(<> '')) Bin.Code WHERE("Location Code" = FIELD("Location Code"),
                                                                          "Zone Code" = FIELD("Zone Code"))
            else
            if ("Zone Code" = FILTER('')) Bin.Code WHERE("Location Code" = FIELD("Location Code"));

            trigger OnValidate()
            var
                Bin_LT: Record Bin;
            begin
                // beterna THK 06.05.20
                if "Bin Code" <> xRec."Bin Code" then
                    if Bin_LT.Get("Location Code", "Bin Code") then
                        "Zone Code" := Bin_LT."Zone Code";
            end;
        }
        #endregion [pmde]
        field(100; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(103; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        //beterna MTH 15.08.18...
        GetHeader();

        LogisticCorrectionHeader_GT.TestField("Gen. Bus. Posting Group");
        LogisticCorrectionHeader_GT.TestField("Location Code");

        "Entry Type" := LogisticCorrectionHeader_GT."Entry Type";
        "Location Code" := LogisticCorrectionHeader_GT."Location Code";
        "Reason Code" := LogisticCorrectionHeader_GT."Reason Code";
        "Gen. Bus. Posting Group" := LogisticCorrectionHeader_GT."Gen. Bus. Posting Group";
        "Posting Date" := LogisticCorrectionHeader_GT."Posting Date";
        //...beterna CM MTH 15.08.18
    end;

    var
        LogisticCorrectionHeader_GT: Record "BET FN Logistic Correction Hdr";

    local procedure GetHeader()
    begin
        LogisticCorrectionHeader_GT.Get("Document No.");
    end;

    local procedure VerifyFashionAttributes(var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if LogisticCorrectionLine_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [LogisticCorrectionLine_PT.FieldNo("Variant Code")]:
                if LogisticCorrectionLine_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(LogisticCorrectionLine_PT."Item No.", LogisticCorrectionLine_PT."Variant Code");
                    LogisticCorrectionLine_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
                    LogisticCorrectionLine_PT.Size := ItemVariant_LT."BET FN Size";
                    LogisticCorrectionLine_PT.Colour := ItemVariant_LT."BET FN Colour";
                    LogisticCorrectionLine_PT.Validate("Size Run");
                    LogisticCorrectionLine_PT.Validate(Size);
                    LogisticCorrectionLine_PT.Validate(Colour);
                end else begin
                    LogisticCorrectionLine_PT.Validate("Size Run", '');
                    LogisticCorrectionLine_PT.Validate(Size, '');
                    LogisticCorrectionLine_PT.Validate(Colour, '');
                end;

            CalledByFieldNo_P in [LogisticCorrectionLine_PT.FieldNo("Size Run"),
                                  LogisticCorrectionLine_PT.FieldNo(Size),
                                  LogisticCorrectionLine_PT.FieldNo(Colour)]:
                if (LogisticCorrectionLine_PT."Size Run" <> '') and (LogisticCorrectionLine_PT.Size <> '') and (LogisticCorrectionLine_PT.Colour <> '') then begin
                    GetItemVariant(ItemVariant_LT,
                                    LogisticCorrectionLine_PT."Item No.",
                                    LogisticCorrectionLine_PT."Size Run",
                                    LogisticCorrectionLine_PT.Size,
                                    LogisticCorrectionLine_PT.Colour, true);
                    if ItemVariant_LT.Code <> LogisticCorrectionLine_PT."Variant Code" then
                        LogisticCorrectionLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if LogisticCorrectionLine_PT."Variant Code" <> '' then
                        LogisticCorrectionLine_PT.Validate("Variant Code", '');
        end;
    end;

    local procedure GetItemVariant(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    local procedure GetSingleFashionAttributes(var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
        SizesAss_LT: Record "BET FN Sizes Assigned";
    begin
        if LogisticCorrectionLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", LogisticCorrectionLine_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            LogisticCorrectionLine_PT.Validate(LogisticCorrectionLine_PT."Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", LogisticCorrectionLine_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                LogisticCorrectionLine_PT.Validate(LogisticCorrectionLine_PT.Colour, ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", LogisticCorrectionLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                LogisticCorrectionLine_PT.Validate(LogisticCorrectionLine_PT."Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    LogisticCorrectionLine_PT.Validate(LogisticCorrectionLine_PT.Size, SizesAss_LT.Size);
            end;
        end;

    end;

    local procedure GetEAN(var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
    begin


        if (LogisticCorrectionLine_PT."Variant Code" = '') then
            exit;
        //BEDAV SF 22.02.16...
        if EAN_LT.GetEAN_FN(LogisticCorrectionLine_PT."Item No.", LogisticCorrectionLine_PT."Variant Code", EAN_LT) then
            LogisticCorrectionLine_PT."EAN-Code" := EAN_LT.Code

    end;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, "Dimension Set ID");
    end;

    procedure ShowDimensions()
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        "Dimension Set ID" :=
          DimMgt_LC.EditDimensionSet(
            "Dimension Set ID", StrSubstNo('%1 %2 %3', TableCaption(), "Document No.", "Line No."),
            "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    local procedure CreateDim(Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20])
    var
        SourceCodeSetup_LT: Record "Source Code Setup";
        DimMgt_LC: Codeunit DimensionManagement;
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        GetHeader();
        SourceCodeSetup_LT.Get();
        TableID[1] := Type1;
        No[1] := No1;
        TableID[2] := Type2;
        No[2] := No2;

        "Shortcut Dimension 1 Code" := '';
        "Shortcut Dimension 2 Code" := '';

        "Dimension Set ID" := DimMgt_LC.GetDefaultDimID(TableID, No,
                                                        SourceCodeSetup_LT."Item Journal",
                                                        "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code",
                                                        LogisticCorrectionHeader_GT."Dimension Set ID", Database::Item);

        DimMgt_LC.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    procedure CalcCosts(var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln")
    var
        ItemJnlLine: Record "Item Journal Line";
        UnknownEntryTypeErr: Label 'Unknown Entry Type.';
    begin
        // Fashion beterna SFI 11.06.18 1118
        if LogisticCorrectionLine_PT."Item No." = '' then
            exit;

        if LogisticCorrectionLine_PT."Variant Code" = '' then
            exit;

        if LogisticCorrectionLine_PT."Location Code" = '' then
            exit;

        ItemJnlLine.Init();
        ItemJnlLine."Posting Date" := LogisticCorrectionLine_PT."Posting Date";
        case LogisticCorrectionLine_PT."Entry Type" of
            LogisticCorrectionLine_PT."Entry Type"::"Positive Adjmt.":
                ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Positive Adjmt.";
            LogisticCorrectionLine_PT."Entry Type"::"Negative Adjmt.":
                ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Negative Adjmt.";
            else
                Error(UnknownEntryTypeErr);
        end;

        ItemJnlLine.Validate("Item No.", LogisticCorrectionLine_PT."Item No.");
        ItemJnlLine.Validate("Variant Code", LogisticCorrectionLine_PT."Variant Code");
        ItemJnlLine.Validate("Location Code", LogisticCorrectionLine_PT."Location Code");

        LogisticCorrectionLine_PT.Validate("Unit Cost (LCY)", ItemJnlLine."Unit Cost");
    end;
}

