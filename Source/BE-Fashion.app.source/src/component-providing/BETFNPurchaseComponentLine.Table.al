/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407831 "BET FN Purchase Component Line"
{
    // beterna MTH 25.07.18 erstellt für Komponentenbeistellung (KBS)
    // beterna CLI 16.04.2019 #1278 Ermittlung Restmengen in Fkt. InitOutstandingQty angepasst
    // beterna CLI 09.07.2019 #1313 Anpassung Mengenberechnung im Component Quantity - OnValidate-Trigger

    Caption = 'Purchase Component Line';
    DrillDownPageID = "BET FN Purchase Comp Lns Lt";
    LookupPageID = "BET FN Purchase Comp Lns Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(2; "Document No."; Code[20])
        {

            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(3; "Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Line No.';
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(10; "Item No."; Code[20])
        {

            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ProdBOMLine_LT: Record "Production BOM Line";
                UnitofMeasureManagement_LC: Codeunit "Unit of Measure Management";
            begin
                TestProviding();

                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    Item_LT.TestField("Vendor No.");

                    "Component Buy-from Vendor No." := Item_LT."Vendor No.";
                    if "Production BOM No." <> '' then begin
                        ProdBOMLine_LT.Get("Production BOM No.", "Production BOM Version Code", "Production BOM Line No.");
                        ProdBOMLine_LT.TestField(ProdBOMLine_LT."Unit of Measure Code");
                        "Unit of Measure Code" := ProdBOMLine_LT."Unit of Measure Code";
                    end else
                        //### manuell eingefügte Zeilen: Einheit von Artikel (Zutat) verwenden
                        "Unit of Measure Code" := Item_LT."Base Unit of Measure";

                    "Qty. per Unit of Measure" := UnitofMeasureManagement_LC.GetQtyPerUnitOfMeasure(Item_LT, "Unit of Measure Code");
                    "Ident Numbers Type" := Item_LT."BET FN Identification Nos Type";
                    "Item No. 2" := Item_LT."No. 2";
                    Description := Item_LT.Description;

                    GetSingleFashionAttributes();
                end else begin
                    "Component Buy-from Vendor No." := '';
                    "Vendor Component Location Code" := '';
                    "Unit of Measure Code" := '';
                    "Qty. per Unit of Measure" := 0;
                    "Ident Numbers Type" := 0;
                    "Item No. 2" := '';
                    Description := '';
                    Validate("Variant Code", '');
                end;
            end;
        }
        field(11; "Variant Code"; Code[10])
        {

            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ProductionMgt_LC: Codeunit "BET FN Purchase Component Mgt";
            begin

                if "Variant Code" <> '' then begin
                    Clear(ProductionMgt_LC);
                    Validate("Unit Cost (LCY)", ProductionMgt_LC.UnitCostDeployBom(Rec));
                end else
                    Validate("Unit Cost (LCY)", 0);

                VerifyFashionAttributes(FieldNo("Variant Code"));
            end;
        }
        field(12; "Component Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Component Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(13; "Unit of Measure Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(14; "Qty. per Unit of Measure"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(15; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Colour Code"));
            end;
        }
        field(16; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Size Run"));
            end;
        }
        field(18; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo(Size));
            end;
        }
        field(19; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(20; "Production BOM No."; Code[20])
        {

            Caption = 'Production BOM No.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Production BOM Header";
        }
        field(21; "Production BOM Version Code"; Code[20])
        {

            Caption = 'Production BOM Version Code';
            DataClassification = CustomerContent;
            TableRelation = "Production BOM Version"."Version Code" WHERE("Production BOM No." = FIELD("Production BOM No."));
        }
        field(22; "Production BOM Line No."; Integer)
        {

            BlankZero = true;
            Caption = 'Production BOM Line No.';
            DataClassification = CustomerContent;
        }
        field(25; "Item No. 2"; Code[20])
        {

            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
        }
        field(26; Description; Text[100])
        {

            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(30; "Purchase Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(31; "Component Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Component Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            var
                PurchaseLine_LT: Record "Purchase Line";
                ProductionMgt_LC: Codeunit "BET FN Purchase Component Mgt";
            begin
                if CurrFieldNo <> 0 then
                    TestProviding();

                // beterna CLI 09.07.2019 #1313...
                // statt: Quantity := "Purchase Quantity (Base)" * "Component Quantity";
                Quantity := "Purchase Quantity" * "Component Quantity";
                // ...beterna CLI 09.07.2019

                "Manual changed" := "Component Quantity" <> "Original Component Quantity";
                if ("Manual changed" <> xRec."Manual changed") and not "Manual changed" then begin
                    PurchaseLine_LT.Get("Document Type", "Document No.", "Document Line No.");
                    "Purchase Quantity" := PurchaseLine_LT.Quantity;
                    "Purchase Quantity (Base)" := PurchaseLine_LT."Quantity (Base)";
                    "Purchase Outstanding Qty." := PurchaseLine_LT."Outstanding Quantity";
                    "Purch. Outstanding Qty. (Base)" := PurchaseLine_LT."Outstanding Qty. (Base)";
                end;

                Clear(ProductionMgt_LC);
                Validate("Unit Cost (LCY)", ProductionMgt_LC.UnitCostDeployBom(Rec));

                InitOutstandingQty();
            end;
        }
        field(32; Quantity; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                //wenn bereits etwas beigestellt / verbraucht wurde, kann die Komponentenmenge nicht mehr berechnet werden
                //eine Betrachtung auf Bestellrestmenge würde dann die Komponentenmenge für die Faktura negativ beeinflussen
                TestProviding();

                "Component Quantity" := 0;
                if "Purchase Quantity (Base)" <> 0 then
                    "Component Quantity" := Round(Quantity / "Purchase Quantity (Base)", 0.00001);
                "Manual changed" := "Component Quantity" <> "Original Component Quantity";

                InitOutstandingQty();
            end;
        }
        field(33; "Outstanding Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Outstanding Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(34; "Quantity Provided"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                InitOutstandingQty();
            end;
        }
        field(35; "Canceled Qty. to Provide"; Decimal)
        {

            BlankZero = true;
            Caption = 'Canceled Qty. to Provide';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                InitOutstandingQty();
            end;
        }
        field(36; "Consumed Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Consumed Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                InitOutstandingQty();
            end;
        }
        field(37; "Original Component Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Original Component Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(38; "Quantity Provided not Consumed"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided not Consumed';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(39; "Purchase Outstanding Qty."; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Outstanding Qty.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(40; "Purchase Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(41; "Component Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Component Quantity (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(42; "Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(43; "Outstanding Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Outstanding Quantity (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(44; "Quantity Provided (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(45; "Cancel. Qty. to Provide (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Cancel. Qty. to Provide (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(46; "Consumed Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Consumed Quantity (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(48; "Qty. Prov. not Consumed (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Qty. Prov. not Consumed (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(49; "Purch. Outstanding Qty. (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Outstanding Qty. (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(50; "Component Location Code"; Code[10])
        {

            Caption = 'Component Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(51; "Vendor Component Location Code"; Code[10])
        {

            Caption = 'Vendor Component Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(52; "In Providing Document"; Boolean)
        {

            Caption = 'In Providing Document';
            DataClassification = CustomerContent;
        }
        field(60; "Unit Cost (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Cost (LCY)';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Unit Amount (LCY)" := "Unit Cost (LCY)" * Quantity;
                "Outstanding Unit Amount (LCY)" := "Unit Cost (LCY)" * "Outstanding Quantity";
            end;
        }
        field(61; "Unit Amount (LCY)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Unit Amount (LCY)';
            DataClassification = CustomerContent;
        }
        field(62; "Outstanding Unit Amount (LCY)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Outstanding Unit Amount (LCY)';
            DataClassification = CustomerContent;
        }
        field(63; "Unit Cost last Invoice (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Cost last Invoice (LCY)';
            DataClassification = CustomerContent;
        }
        field(64; "Unit Amount last Invoice (LCY)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Unit Amount last Invoice (LCY)';
            DataClassification = CustomerContent;
        }
        field(70; "Providing Date"; Date)
        {

            Caption = 'Providing Date';
            DataClassification = CustomerContent;
        }
        field(71; "Manual changed"; Boolean)
        {

            Caption = 'Manual changed';
            DataClassification = CustomerContent;
        }
        field(72; "Manual Created"; Boolean)
        {

            Caption = 'Manual Created';
            DataClassification = CustomerContent;
        }
        field(80; "Model No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
            TableRelation = Item;
        }
        field(81; "Model Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Model No."));
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code", "Providing Date")
        {
            SumIndexFields = Quantity, "Quantity (Base)", "Outstanding Quantity", "Outstanding Quantity (Base)", "Quantity Provided", "Quantity Provided (Base)", "Consumed Quantity", "Consumed Quantity (Base)", "Quantity Provided not Consumed", "Qty. Prov. not Consumed (Base)";
        }
        key(Key3; "Vendor Component Location Code", "In Providing Document")
        {
        }
        key(Key4; "Item No.", "Variant Code", "Vendor Component Location Code")
        {
            SumIndexFields = "Quantity Provided not Consumed", "Qty. Prov. not Consumed (Base)";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestProviding();
        if not "Manual Created" then
            TestField("Manual changed", false);
    end;

    trigger OnInsert()
    var
        Vendor_LT: Record Vendor;
        PurchaseLine_LT: Record "Purchase Line";
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
    begin

        ProvidingSetup_LT.Get();
        ProvidingSetup_LT.TestField("Prod. Component Location Code");

        PurchaseLine_LT.Get("Document Type", "Document No.", "Document Line No.");

        Vendor_LT.Get(PurchaseLine_LT."Buy-from Vendor No.");
        Vendor_LT.TestField("BET FN Prodctn Comp Loc Code");

        "Purchase Quantity" := PurchaseLine_LT.Quantity;
        "Purchase Quantity (Base)" := PurchaseLine_LT."Quantity (Base)";
        "Purchase Outstanding Qty." := PurchaseLine_LT."Outstanding Quantity";
        "Purch. Outstanding Qty. (Base)" := PurchaseLine_LT."Outstanding Qty. (Base)";
        "Providing Date" := PurchaseLine_LT."BET FN Component Providing D";
        "Component Location Code" := ProvidingSetup_LT."Prod. Component Location Code";
        "Vendor Component Location Code" := Vendor_LT."BET FN Prodctn Comp Loc Code";
        "Model No." := PurchaseLine_LT."No.";
        "Model Variant Code" := PurchaseLine_LT."Variant Code";

        if "Manual Created" then begin
            PurchaseComponentLine_LT.Reset();
            PurchaseComponentLine_LT.SetRange("Document Type", "Document Type");
            PurchaseComponentLine_LT.SetRange("Document No.", "Document No.");
            PurchaseComponentLine_LT.SetRange("Document Line No.", "Document Line No.");
            if not PurchaseComponentLine_LT.FindLast() then
                Clear(PurchaseComponentLine_LT);

            "Line No." := PurchaseComponentLine_LT."Line No." + 10000;
        end;

        TestPurchStatus();
    end;

    trigger OnModify()
    begin
        TestPurchStatus();
    end;

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        TestField("Qty. per Unit of Measure");
        exit(Round(Qty * "Qty. per Unit of Measure", 0.00001));
    end;

    local procedure TestProviding()
    begin
        TestField("Quantity Provided", 0);
        TestField("Consumed Quantity", 0);
        TestField("In Providing Document", false);

        TestPurchStatus();
    end;

    local procedure TestPurchStatus()
    var
        PurchaseHeader_LT: Record "Purchase Header";
    begin

        PurchaseHeader_LT.Get("Document Type", "Document No.");
        PurchaseHeader_LT.TestStatusOpen();
    end;

    local procedure InitOutstandingQty()
    begin
        // beterna CLI 16.04.2019...
        // statt:
        // if "Quantity Provided" > "Consumed Quantity" then begin
        //  "Outstanding Quantity" := Quantity - "Quantity Provided" - "Canceled Qty. to Provide";
        // end else begin
        //  "Outstanding Quantity" := Quantity - "Consumed Quantity" - "Canceled Qty. to Provide";
        // end;
        if "Quantity Provided" > "Consumed Quantity" then
            "Outstanding Quantity" := Quantity - "Quantity Provided"
        else
            "Outstanding Quantity" := Quantity - "Consumed Quantity";
        // ...beterna CLI 16.04.2019

        //"Outstanding Quantity" := "Purchase Outstanding Qty." * "Component Quantity";

        "Quantity Provided not Consumed" := ("Quantity Provided" - "Consumed Quantity") - "Canceled Qty. to Provide";

        if "Outstanding Quantity" < 0 then
            "Outstanding Quantity" := 0;
        if "Quantity Provided not Consumed" < 0 then
            "Quantity Provided not Consumed" := 0;

        if "Purchase Outstanding Qty." = 0 then begin
            "Outstanding Quantity" := 0;
            if (("Quantity Provided" <> 0) or ("Consumed Quantity" <> 0)) then
                "Quantity Provided not Consumed" := 0;
        end;

        "Component Quantity (Base)" := CalcBaseQty("Component Quantity");
        "Quantity (Base)" := CalcBaseQty(Quantity);
        "Outstanding Quantity (Base)" := CalcBaseQty("Outstanding Quantity");
        "Consumed Quantity (Base)" := CalcBaseQty("Consumed Quantity");
        "Quantity Provided (Base)" := CalcBaseQty("Quantity Provided");
        "Qty. Prov. not Consumed (Base)" := CalcBaseQty("Quantity Provided not Consumed");
        "Cancel. Qty. to Provide (Base)" := CalcBaseQty("Canceled Qty. to Provide");

        Validate("Unit Cost (LCY)");
    end;

    local procedure GetSingleFashionAttributes()
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
        SizesAssi_LT: Record "BET FN Sizes Assigned";
    begin
        if "Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", "Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", "Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                Validate("Colour Code", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", "Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                Validate("Size Run", SizeRunsAssigned_LT."Size Run");
                SizesAssi_LT.Reset();
                SizesAssi_LT.SetRange(SizesAssi_LT."Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
                    Validate(Size, SizesAssi_LT.Size);
            end;
        end;
    end;

    local procedure VerifyFashionAttributes(CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if "Item No." = '' then
            exit;

        TestProviding();

        if "Ident Numbers Type" = "Ident Numbers Type"::Default then
            exit;

        case true of
            CalledByFieldNo_P in [FieldNo("Variant Code")]:
                if "Variant Code" <> '' then begin
                    ItemVariant_LT.Get("Item No.", "Variant Code");
                    ItemVariant_LT.TestField("BET FN Blocked For Purchase", false);
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                    "Colour Code" := ItemVariant_LT."BET FN Colour";
                end else begin
                    Validate("Size Run", '');
                    Validate(Size, '');
                    Validate("Colour Code", '');
                end;
            (CalledByFieldNo_P = FieldNo("Size Run")) or
            (CalledByFieldNo_P = FieldNo(Size)) or
            (CalledByFieldNo_P = FieldNo("Colour Code")):
                if ("Size Run" <> '') and
                    (Size <> '') and
                    ("Colour Code" <> '')
                then begin
                    CheckItemVariantExists(ItemVariant_LT, "Item No.", "Size Run", Size, "Colour Code", true);

                    if ItemVariant_LT.Code <> "Variant Code" then
                        ItemVariant_LT.TestField("BET FN Blocked For Purchase", false);

                    Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if "Variant Code" <> '' then
                        Validate("Variant Code", '');
        end;
    end;

    local procedure CheckItemVariantExists(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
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
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;
}

