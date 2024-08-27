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
    DrillDownPageId = "BET FN EAN List";
    LookupPageId = "BET FN EAN List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;

            trigger OnValidate()
            var
                LengthInvalidErr: Label 'You have to enter 12 figures. Check digit will be added.';
                IsHandled: Boolean;
            begin
                OnValidateEANCode(Rec, xRec, IsHandled);
                if IsHandled then
                    exit;

                if Code = '' then begin
                    FashSetup_GT.Get();
                    FashSetup_GT.TestField(FashSetup_GT."EAN Codes");
                    if NoSeries.AreRelated(FashSetup_GT."EAN Codes", CopyStr(xRec."Vendor Item No. 50", 1, 20)) then
                        "No. Series" := xRec."No. Series"
                    else
                        "No. Series" := FashSetup_GT."EAN Codes";
                    Code := NoSeries.GetNextNo("No. Series", WorkDate());
                end;

                if (StrLen(Code) <> 12) then
                    Error(LengthInvalidErr)
                else
                    CreateNewEAN();
            end;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                GetItem();

                "Item Category Code" := Item_GT."Item Category Code";
                "Vendor No." := Item_GT."Vendor No.";
#pragma warning disable AL0432
                "Vendor Item No." := CopyStr(Item_GT."Vendor Item No.", 1, MaxStrLen("Vendor Item No."));
#pragma warning restore AL0432
                "Vendor Item No. 50" := Item_GT."Vendor Item No.";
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
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
                ItemVariant: Record "Item Variant";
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
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));

            trigger OnValidate()
            begin
                if "Item No." <> '' then
                    GetItemUnitOfMeasure();
            end;
        }
        field(5; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(6; "EAN Type"; Option)
        {
            Caption = 'EAN Type';
            Editable = false;
            OptionCaption = 'Item Variant,Lot';
            OptionMembers = "Item Variant",Lot;
        }
        field(7; "Lot Code"; Code[10])
        {
            Caption = 'Lot Code';
            TableRelation = "BET FN Lot Header"."Lot Code" where("Item No." = field("Item No."));
        }
        field(10; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(12; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total";
        }
        field(13; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
        }
        field(15; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(16; Description; Text[100])
        {
            Caption = 'Description';
            Description = 'USC 11.06.14 Text30 => Text50';
        }
        field(17; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'USC 14.10.15';
            TableRelation = "BET FN Colour";
        }
        field(18; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            Description = 'USC 14.10.15';
            TableRelation = "BET FN Statistic Colour";
        }
        field(20; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code20 -> Code35';
            ObsoleteState = Pending;
            ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
        }
        field(21; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(22; "Vendor Colour"; Code[35])
        {
            Caption = 'Vendor Colour';
            Description = 'Fashion Code 10 -> Code 35';
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" where("Vendor No." = field("Vendor No."));

            trigger OnValidate()
            var
                VendorColourAss_LT: Record "BET FN Vendor Colours Assigned";
            begin
                // BEDAV USC 14.10.15 ..
                if "Vendor Colour" = '' then
                    "Vendor Colour Desription" := ''
                else
                    if VendorColourAss_LT.Get("Item No.", "Colour Code", "Vendor No.", "Vendor Colour") then
                        "Vendor Colour Desription" := VendorColourAss_LT."Vendor Colour Description";
                // .. BEDAV USC 14.10.15
            end;
        }
        field(23; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Vendor Size Run"; Text[35])
        {
            Caption = 'Vendor Size Run';
        }
        field(25; "Vendor Size"; Text[35])
        {
            Caption = 'Vendor Size';
        }
        field(26; "Vendor Colour Desription"; Text[50])
        {
            Caption = 'Vendor Colour Desription';
            Description = 'USC 14.10.15 Text30 => Text50';
        }
        field(27; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            Description = 'Fashion Code35 -> Code50';
        }
        field(30; "Unit Cost (LCY)"; Decimal)
        {
            Caption = 'Unit Cost (LCY)';
        }
        field(31; "Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Gross Sales Amount (LCY)';
        }
        field(32; "Label Price (LCY)"; Decimal)
        {
            Caption = 'Label Price (LCY)';
        }
        field(40; "First Possible Order Date"; Date)
        {
            Caption = 'First Possible Order Date';
        }
        field(41; "Last Possible Order Date"; Date)
        {
            Caption = 'Last Possible Order Date';
        }
        field(42; "Earliest Shipment Date"; Date)
        {
            Caption = 'Earliest Shipment Date';
        }
        field(43; "Latest Shipment Date"; Date)
        {
            Caption = 'Latest Shipment Date';
        }
        field(44; "Lead Time Calculation"; Code[20])
        {
            Caption = 'Lead Time Calculation';
        }
        field(50; "Document No."; Text[35])
        {
            Caption = 'Document No.';
        }
        field(51; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(52; "Transfer To Cash Reg."; Boolean)
        {
            Caption = 'Transfer To Cash Reg.';
            Editable = false;
        }
        field(53; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(54; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(55; "Manual EAN-Code"; Boolean)
        {
            Caption = 'Manual EAN-Code';
            InitValue = true;
        }
        field(56; "Label Type"; Code[10])
        {
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type";
        }
        field(60; Brand; Code[10])
        {
            Caption = 'Brand Code';
            Description = 'USC 30.11.11 Text => Code';
            TableRelation = "BET FN Brand";
        }
        field(61; FDim1; Code[20])
        {
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(62; FDim2; Code[20])
        {
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(63; FDim3; Code[20])
        {
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(64; FDim4; Code[20])
        {
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(65; FDim5; Code[20])
        {
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(66; FDim6; Code[20])
        {
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(67; FDim7; Code[20])
        {
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(68; FDim8; Code[20])
        {
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(69; FDim9; Code[20])
        {
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(70; FDim10; Code[20])
        {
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
            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("Item No." = field("Item No."),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Posting Date" = field(upperlimit("Date Filter")),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(81; "Sales (Qty.)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = - sum("Value Entry"."Item Ledger Entry Quantity" where("Item Ledger Entry Type" = const(Sale),
                                                                                 "Item No." = field("Item No."),
                                                                                 "Posting Date" = field("Date Filter"),
                                                                                 "Location Code" = field("Location Filter"),
                                                                                 "Variant Code" = field("Variant Code")));
            Caption = 'Sales (Qty.)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(83; "Purchases (Qty.)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("Item Ledger Entry Type" = const(Purchase),
                                                                                "Item No." = field("Item No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Purchases (Qty.)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Depository Item"; Boolean)
        {

            CalcFormula = lookup(Item."BET FN Depository Item" where("No." = field("Item No.")));
            Caption = 'Depository Item';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "From EDI Import"; Boolean)
        {
            Caption = 'From EDI Import';
            Editable = false;
        }
        field(5079207; Tmp2; Code[10])
        {
            Caption = 'Tmp2';
        }
        field(5079225; Tmp; Code[10])
        {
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
#pragma warning disable AL0432
        key(Key4; "Vendor No.", "Vendor Item No.")
        {
        }
#pragma warning restore AL0432
        key(Key5; "Vendor No.", "Vendor Item No. 50")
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
    var
        IsHandled: Boolean;
    begin
        OnInsertEAN(Rec, xRec, IsHandled);
        if IsHandled then
            exit;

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
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        EAN2_GT: Record "BET FN EAN";
        FashSetup_GT: Record "BET FN Fashion Setup";
        SizeRunsAssigned_GT: Record "BET FN Size Runs Assigned";
        Item_GT: Record Item;
        ItemUnitOfMeasure_GT: Record "Item Unit of Measure";
        CreateEAN_GC: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";

    local procedure GetItem()
    begin
        if Item_GT."No." <> "Item No." then
            Item_GT.Get("Item No.");
    end;

    /// <summary>
    /// GetItemUnitOfMeasure.
    /// </summary>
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

    /// <summary>
    /// VerifyItem.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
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

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="OldEAN_PT">Record "BET FN EAN".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(OldEAN_PT: Record "BET FN EAN"): Boolean
    begin
        EAN2_GT.Reset();
        EAN2_GT := Rec;
        FashSetup_GT.Get();
        FashSetup_GT.TestField("EAN Codes");
        if NoSeries.LookupRelatedNoSeries(FashSetup_GT."EAN Codes", CopyStr(OldEAN_PT."Vendor Item No. 50", 1, 20), EAN2_GT."Vendor Item No. 50")
        then begin
            FashSetup_GT.Get();
            FashSetup_GT.TestField("EAN Codes");
            NoSeries.GetNextNo(EAN2_GT.Code);
            Rec := EAN2_GT;
            exit(true);
        end;

    end;

    /// <summary>
    /// CreateNewEAN.
    /// </summary>
    procedure CreateNewEAN()
    var
        EANAlreadyExistsErr: Label 'EAN %1 already exists.', Comment = '%1';
    begin
        Code := CreateEAN_GC.CreateNewEAN(CopyStr(Code, 1, 12));
        EAN2_GT.Reset();
        EAN2_GT.SetRange(EAN2_GT.Code, Code);
        if EAN2_GT.Find('-') then
            Error(EANAlreadyExistsErr, Code);
    end;

    /// <summary>
    /// GetEAN_FN.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="ItemVariantCode_P">Code[10].</param>
    /// <param name="EAN_PT">VAR Record "BET FN EAN".</param>
    /// <returns>Return value of type Boolean.</returns>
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
        if EAN_PT.Find('-') and (EAN_PT.Next() = 0) then
            exit(true);

        exit(false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidateEANCode(var BETFNEAN: Record "BET FN EAN"; var xBETFNEAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertEAN(var BETFNEAN: Record "BET FN EAN"; var xBETFNEAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;
}