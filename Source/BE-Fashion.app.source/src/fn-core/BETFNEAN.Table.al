/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079220 "BET FN EAN"
{
    // BEDAV USC 30.07.15 Korrektur in Variant Code - OnValidate
    // BEDAV USC 14.10.15 - Feld Vendor Colour: Code10 => Code35, TableRealtion geändert
    //                    - Feld Vendor Colour Description: Text30 => Text50, deutsche Caption geändert
    //                    - neues Feld Colour Code
    //                    - neues Feld Statistic Colour Code
    //                    - diverse Anpassungen an neues Farbdatenmodell
    // BEDAV THK 29.01.16 - Ticket 600: Löschung von EANs überprüfen
    // BEDAV SF 22.02.16 Zentrale GetEAN Fkt. GetEAN_FN
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 09.12.2018 - Feld 11 Product Group Code im Zuge Upgrade auf BC130 gelöscht
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 5 No. Series

    Caption = 'EAN Code';
    DataCaptionFields = "Code", "Item No.";
    DrillDownPageID = "BET FN EAN List";
    LookupPageID = "BET FN EAN List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;

            trigger OnValidate()
            var
                LengthInvalidErr: Label 'You have to enter 12 figures. Check digit will be added.';
            begin
                if Code = '' then begin
                    FashSetup_GT.Get();
                    FashSetup_GT.TestField(FashSetup_GT."EAN Codes");
                    NoSeriesMgmt_GC.InitSeries(FashSetup_GT."EAN Codes", xRec."Vendor Item No.", 0D, Code, "Vendor Item No.");
                end;

                if StrLen(Code) <> 12 then
                    Error(LengthInvalidErr)
                else
                    CreateNewEAN();
            end;
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                GetItem();

                "Item Category Code" := Item_GT."Item Category Code";
                "Vendor No." := Item_GT."Vendor No.";
                "Vendor Item No." := Item_GT."Vendor Item No.";
                Description := Item_GT.Description;
                Season := Item_GT."BET FN Season";
                "Unit Cost (LCY)" := Item_GT."Standard Cost";
                Brand := Item_GT."BET FN Brand";
                if Item_GT."Price Includes VAT" then
                    "Gross Sales Price (LCY)" := Item_GT."Unit Price";

                // BEDAV USC 14.10.15...
                ColoursAssigned_GT.SetRange("Item No.", "Item No.");
                if ColoursAssigned_GT.Find('-') and (ColoursAssigned_GT.Next() = 0) then begin
                    "Colour Code" := ColoursAssigned_GT."Colour Code";
                    "Statistic Colour Code" := ColoursAssigned_GT."Statistic Colour Code";
                end;
                // ...BEDAV USC 14.10.15

                SizeRunsAssigned_GT.SetRange("Item No.", "Item No.");
                if SizeRunsAssigned_GT.Find('-') and (SizeRunsAssigned_GT.Next() = 0) then
                    "Size Run" := SizeRunsAssigned_GT."Size Run";
            end;
        }
        field(3; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ItemVariant: Record "Item Variant";
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                if "Variant Code" <> '' then
                    ItemVariant.Get("Item No.", "Variant Code");

                "Size Run" := ItemVariant."BET FN Size Run";
                Size := ItemVariant."BET FN Size";

                // BEDAV USC 30.07.15...
                ColoursAssigned_LT.Reset();
                ColoursAssigned_LT.SetRange("Item No.", ItemVariant."Item No.");
                ColoursAssigned_LT.SetRange("Colour Code", ItemVariant."BET FN Colour");
                if ColoursAssigned_LT.FindFirst() then begin
                    "Colour Code" := ColoursAssigned_LT."Colour Code";  // BEDAV USC 14.10.15
                    "Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";  // BEDAV USC 14.10.15
                end;
                // ...BEDAV USC 30.07.15
            end;
        }
        field(4; "Unit of Measure Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                if "Item No." <> '' then
                    GetItemUnitOfMeasure();
            end;
        }
        field(5; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(6; "EAN Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Type';
            Editable = false;
            OptionCaption = 'Item Variant,Lot';
            OptionMembers = "Item Variant",Lot;
        }
        field(7; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(10; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(12; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."))
            else
            if ("Item No." = FILTER(= '')) "BET FN Size Runs Total";
        }
        field(13; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = if ("Size Run" = FILTER(<> '')) "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"))
            else
            if ("Size Run" = FILTER(= '')) "BET FN Sizes Total".Code;
        }
        field(15; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(16; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'USC 11.06.14 Text30 => Text50';
        }
        field(17; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'USC 14.10.15';
            TableRelation = "BET FN Colour";
        }
        field(18; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'USC 14.10.15';
            TableRelation = "BET FN Statistic Colour";
        }
        field(20; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
        }
        field(21; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(22; "Vendor Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour';
            Description = 'Fashion Code 10 -> Code 35';
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" WHERE("Vendor No." = FIELD("Vendor No."));

            trigger OnValidate()
            var
                VendorColourAss_LT: Record "BET FN Vendor Colours Assigned";
            begin
                // BEDAV USC 14.10.15 ..
                if "Vendor Colour" = '' then
                    "Vendor Colour Desription" := ''
                else begin
                    if VendorColourAss_LT.Get("Item No.", "Colour Code", "Vendor No.", "Vendor Colour") then
                        "Vendor Colour Desription" := VendorColourAss_LT."Vendor Colour Description";
                end;
                // .. BEDAV USC 14.10.15
            end;
        }
        field(23; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Vendor Size Run"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Size Run';
        }
        field(25; "Vendor Size"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Size';
        }
        field(26; "Vendor Colour Desription"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Desription';
            Description = 'USC 14.10.15 Text30 => Text50';
        }
        field(30; "Unit Cost (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Cost (LCY)';
        }
        field(31; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Amount (LCY)';
        }
        field(32; "Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
        }
        field(40; "First Possible Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Possible Order Date';
        }
        field(41; "Last Possible Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Possible Order Date';
        }
        field(42; "Earliest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Earliest Shipment Date';
        }
        field(43; "Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
        }
        field(44; "Lead Time Calculation"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Lead Time Calculation';
        }
        field(50; "Document No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(51; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(52; "Transfer To Cash Reg."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer To Cash Reg.';
            Editable = false;
        }
        field(53; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(54; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';
        }
        field(55; "Manual EAN-Code"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual EAN-Code';
            InitValue = true;
        }
        field(56; "Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type";
        }
        field(60; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = "BET FN Brand";
        }
        field(61; FDim1; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(62; FDim2; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(63; FDim3; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(64; FDim4; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(65; FDim5; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(66; FDim6; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(67; FDim7; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(68; FDim8; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(69; FDim9; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(70; FDim10; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10".Code;
        }
        field(75; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(76; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(80; Inventory; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item No." = FIELD("Item No."),
                                                                                "Location Code" = FIELD("Location Filter"),
                                                                                "Posting Date" = FIELD(UPPERLIMIT("Date Filter")),
                                                                                "Variant Code" = FIELD("Variant Code")));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(81; "Sales (Qty.)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = - Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                                 "Item No." = FIELD("Item No."),
                                                                                 "Posting Date" = FIELD("Date Filter"),
                                                                                 "Location Code" = FIELD("Location Filter"),
                                                                                 "Variant Code" = FIELD("Variant Code")));
            Caption = 'Sales (Qty.)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(83; "Purchases (Qty.)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST(Purchase),
                                                                                "Item No." = FIELD("Item No."),
                                                                                "Posting Date" = FIELD("Date Filter"),
                                                                                "Location Code" = FIELD("Location Filter"),
                                                                                "Variant Code" = FIELD("Variant Code")));
            Caption = 'Purchases (Qty.)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Depository Item"; Boolean)
        {

            CalcFormula = Lookup(Item."BET FN Depository Item" WHERE("No." = FIELD("Item No.")));
            Caption = 'Depository Item';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "From EDI Import"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'From EDI Import';
            Editable = false;
        }
        field(5079207; Tmp2; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Tmp2';
        }
        field(5079225; Tmp; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Tmp';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code", "Unit of Measure Code")
        {
        }
        key(Key3; "Item No.", "Vendor Colour", "Size Run", Size, "Vendor No.")
        {
        }
        key(Key4; "Vendor No.", "Vendor Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        FashCheckMgt_GC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_GTR: RecordRef;
    begin
        // BEDAV THK 29.01.16...
        RecRefToCheck_GTR.GetTable(Rec);
        FashCheckMgt_GC.CheckDelete(RecRefToCheck_GTR);
        // ...BEDAV THK 29.01.16
    end;

    trigger OnInsert()
    begin
        if (Code = '') or (StrLen(Code) < 13) then
            CreateNewEAN();
    end;

    trigger OnModify()
    begin
        "Transfer To Cash Reg." := false;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        Item_GT: Record Item;
        ItemUnitOfMeasure_GT: Record "Item Unit of Measure";
        EAN2_GT: Record "BET FN EAN";
        FashSetup_GT: Record "BET FN Fashion Setup";
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_GT: Record "BET FN Size Runs Assigned";
        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;
        CreateEAN_GC: Codeunit "BET FN Create Vrnts And More";

    local procedure GetItem()
    begin
        if Item_GT."No." <> "Item No." then begin
            Item_GT.Get("Item No.");
        end;
    end;

    procedure GetItemUnitOfMeasure()
    begin
        GetItem();
        Item_GT.TestField("No.");
        if (Item_GT."No." <> ItemUnitOfMeasure_GT."Item No.") or
           ("Unit of Measure Code" <> ItemUnitOfMeasure_GT.Code)
        then
            if not ItemUnitOfMeasure_GT.Get(Item_GT."No.", "Unit of Measure Code") then
                ItemUnitOfMeasure_GT.Get(Item_GT."No.", Item_GT."Base Unit of Measure");
    end;

    procedure VerifyItem(): Boolean
    var
        ItemIdent_LT: Record "BET FN EAN";
    begin
        ItemIdent_LT.SetCurrentKey("Item No.");
        ItemIdent_LT.SetRange("Item No.", "Item No.");
        ItemIdent_LT.SetRange("Variant Code", "Variant Code");
        ItemIdent_LT.SetRange("Unit of Measure Code", "Unit of Measure Code");
        if not ItemIdent_LT.IsEmpty() then
            exit(false)
        else
            exit(true);
    end;

    procedure AssistEdit(OldEAN_PT: Record "BET FN EAN"): Boolean
    begin
        EAN2_GT.Reset();
        EAN2_GT := Rec;
        FashSetup_GT.Get();
        FashSetup_GT.TestField("EAN Codes");
        if NoSeriesMgmt_GC.SelectSeries(FashSetup_GT."EAN Codes", OldEAN_PT."Vendor Item No.", EAN2_GT."Vendor Item No.")
        then begin
            FashSetup_GT.Get();
            FashSetup_GT.TestField("EAN Codes");
            NoSeriesMgmt_GC.SetSeries(EAN2_GT.Code);
            Rec := EAN2_GT;
            exit(true);
        end;

    end;

    procedure CreateNewEAN()
    var
        EANAlreadyExistsErr: Label 'EAN %1 already exists.', Comment = '%1';
    begin
        Code := CreateEAN_GC.CreateNewEAN(Code);
        EAN2_GT.Reset();
        EAN2_GT.SetRange(EAN2_GT.Code, Code);
        if EAN2_GT.Find('-') then
            Error(EANAlreadyExistsErr, Code);
    end;

    procedure GetEAN_FN(ItemNo_P: Code[20]; ItemVariantCode_P: Code[10]; var EAN_PT: Record "BET FN EAN"): Boolean
    begin
        // BEDAV SF 22.02.16
        if ItemNo_P = '' then
            exit(false);

        if ItemVariantCode_P = '' then
            exit(false);

        EAN_PT.Reset();
        EAN_PT.SetCurrentKey("Item No.", "Variant Code");
        EAN_PT.SetRange("Item No.", ItemNo_P);
        EAN_PT.SetRange("Variant Code", ItemVariantCode_P);
        if EAN_PT.Find('-') and (EAN_PT.Next() = 0) then begin
            exit(true);
        end;

        exit(false);
    end;
}

