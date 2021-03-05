/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5079407 "BET FN Advice Line"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 21.10.15 + 29.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV CLI 05.04.16 Ticket 636
    //               - Felder für Einheitencode und Basismengen hinzugefügt
    //                 45            Quantity (Base)                 Menge (Basis)                          Decimal
    //                 46            Outstanding Quantity (Base)     Restmenge (Basis)                      Decimal
    //                 47            Qty. to Receive (Base)          Menge akt. Lieferung (Basis)           Decimal
    //                 48            Qty. Received (Base)            Bereits gelief. Menge (Basis)          Decimal
    //                 49            Unit of Measure Code            Einheitencode                          Code10
    //                 50            Qty. per Unit of Measure        Menge pro Einheit                      Decimal
    //               - Fkt. "CalcBaseQty" hinzugefügt
    //               - diverse Anpassungen für Basismengenberechnung
    // BEDAV CLI 06.04.16 SumIndexFields für Feld "Outstanding Quantity (Base)" angelegt
    // BEDAV SF 09.06.16 Korrektur Basismengen
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Advice Line';
    DrillDownPageID = "BET FN Advice Lines";
    LookupPageID = "BET FN Advice Lines";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Advice Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnLookup()
            begin
                LookUpModelCard(Rec);
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    Description := Item_LT.Description;
                    "Item No. 2" := Item_LT."No. 2";

                    if CurrFieldNo = FieldNo("Item No.") then
                        GetSingleFashionAttributes(Rec);

                end else begin
                    Description := '';
                    "Item No. 2" := '';
                    Validate("Variant Code", '');
                end;
            end;
        }
        field(4; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Variant Code"));
            end;
        }
        field(5; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(6; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                "Quantity (Base)" := CalcBaseQty(Quantity); //BEDAV CLI 05.04.16
                InitOutstandingQtys();
            end;
        }
        field(7; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Barode';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(8; "Posted Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whse. Receipt No.';
            TableRelation = "Posted Whse. Receipt Header";
        }
        field(9; "Posted Whse. Receipt Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whse. Receipt Line No.';
        }
        field(10; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(11; "Qty. to Receive Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Receive';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestField("Item No.");
                TestField("Variant Code");

                CheckQuantites(Rec);

                //BEDAV CLI 05.04.16 ...
                if "Qty. to Receive Total" > "Outstanding Quantity" then begin
                    //BEDAV SF 09.06.16 Für AVIS nicht nötig, Menge muss gleich bleiben wird mit Zugang korrigiert Quantity := "Qty. to Receive Total" + "Quantity Received Total";
                    "Outstanding Quantity" := Quantity - "Quantity Received Total";
                    "Quantity (Base)" := CalcBaseQty(Quantity);
                    "Outstanding Quantity (Base)" := CalcBaseQty("Outstanding Quantity");
                end;
                //... BEDAV CLI 05.04.16
            end;
        }
        field(12; "Quantity Received Total"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                "Qty. Received (Base)" := CalcBaseQty("Quantity Received Total"); //BEDAV CLI 05.04.16

                //BEDAV SF 09.06.16...
                "Outstanding Quantity" := Quantity - "Quantity Received Total";
                "Quantity (Base)" := CalcBaseQty(Quantity);
                "Outstanding Quantity (Base)" := CalcBaseQty("Outstanding Quantity");
                //...BEDAV SF 09.06.16
            end;
        }
        field(13; "Outstanding Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                //BEDAV CLI 05.04.16 ...
                "Outstanding Quantity (Base)" := CalcBaseQty("Outstanding Quantity");
                Validate("Qty. to Receive Total", "Outstanding Quantity");
                //... BEDAV CLI 05.04.16
            end;
        }
        field(14; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(15; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'ETA';
        }
        field(16; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Colour));
            end;
        }
        field(17; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo("Size Run"));
            end;
        }
        field(19; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                VerifyFashionAttributes(Rec, FieldNo(Size));
            end;
        }
        field(20; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order),
                                                           "No." = FIELD("Source No."));
        }
        field(21; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
        field(22; "Not orderd"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Not orderd';
        }
        field(23; "Purch. Order Outst. Quantity"; Decimal)
        {

            CalcFormula = Sum("Purchase Line"."Outstanding Quantity" WHERE("Document Type" = CONST(Order),
                                                                            "Document No." = FIELD("Source No."),
                                                                            "Line No." = FIELD("Source Line No.")));
            Caption = 'Purch. Order Outst. Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Ignore in Availability"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore in Availability';
        }
        field(25; "Planned Quality Quantity TMP"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Planned Quality Quantity TMP';
        }
        field(26; "Quantity (Order)"; Decimal)
        {

            CalcFormula = Sum("Purchase Line".Quantity WHERE("Document Type" = CONST(Order),
                                                              "Document No." = FIELD("Source No."),
                                                              "Line No." = FIELD("Source Line No.")));
            Caption = 'Quantity (Order)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "Quantity Canceled (Order)"; Decimal)
        {

            CalcFormula = Sum("Purchase Line"."BET FN Canceled Quantity" WHERE("Document Type" = CONST(Order),
                                                                         "Document No." = FIELD("Source No."),
                                                                         "Line No." = FIELD("Source Line No.")));
            Caption = 'Quantity Canceled (Order)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Whse. Outstanding Qty. (Base)"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("Warehouse Receipt Line"."Qty. Outstanding (Base)" WHERE("Source Type" = CONST(5079407),
                                                                                        "Source Subtype" = CONST("0"),
                                                                                        "Source No." = FIELD("Document No."),
                                                                                        "Source Line No." = FIELD("Line No.")));
            Caption = 'Whse. Outstanding Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';

            trigger OnLookup()
            begin
                LookUpModelCard(Rec);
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
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then begin
                        Validate("Item No.", Item_LT."No.");

                        if CurrFieldNo = FieldNo("Item No. 2") then
                            GetSingleFashionAttributes(Rec);

                    end else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(30; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "Qty.to Receive Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty.to Receive Part QM';

            trigger OnValidate()
            begin
                CheckQuantites(Rec);
            end;
        }
        field(32; "Qty. Received Part QM"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Received Part QM';
        }
        field(33; Comment; Boolean)
        {

            CalcFormula = Exist("Purch. Comment Line" WHERE("Document Type" = FILTER(Order),
                                                             "No." = FIELD("Source No."),
                                                             "Document Line No." = FIELD("Source Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(35; "Shortcut Dimension 1 Code"; Code[20])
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
        field(36; "Shortcut Dimension 2 Code"; Code[20])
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
        field(37; "Dimension Set ID"; Integer)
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
        field(38; "Target Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(39; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Storniert';
        }
        field(40; "Canceled Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Menge storniert';
            DecimalPlaces = 0 : 5;
        }
        field(41; "Origin Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ursprungsbestellnr.';
        }
        field(42; "Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Business Posting Group";
        }
        field(43; "Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
        }
        field(44; "Missing Qty. in Adv.Finished"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Missing Qty. in Advice Finished';
            DecimalPlaces = 0 : 2;
        }
        field(45; "Quantity (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(46; "Outstanding Quantity (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(47; "Qty. to Receive (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Receive (Base)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                //BEDAV CLI 05.04.16
                TestField("Qty. per Unit of Measure", 1);
                Validate("Qty. to Receive Total", "Qty. to Receive (Base)");
            end;
        }
        field(48; "Qty. Received (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Received (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                "Qty. Received (Base)" := CalcBaseQty("Quantity Received Total"); //BEDAV CLI 05.04.16
            end;
        }
        field(49; "Unit of Measure Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(50; "Qty. per Unit of Measure"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size)
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Quantity Received Total", "Outstanding Quantity", "Outstanding Quantity (Base)";
        }
        key(Key3; "Item No.", "Variant Code", "Location Code", "Expected Receipt Date", "Ignore in Availability")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Outstanding Quantity", "Outstanding Quantity (Base)";
        }
        key(Key4; "Document No.", "Source No.", "Item No.", Colour, "Size Run")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity;
        }
        key(Key5; "Source No.", "Source Line No.")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Quantity Received Total";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
    begin
        AdviceHeader_LT.Get("Document No.");

        if (CurrFieldNo = 0) and ("Posted Whse. Receipt No." <> '') then
            AdviceHeader_LT.TestField("Automatically created", false);

        if (CurrFieldNo = 0) and ("Posted Whse. Receipt No." = '') then begin
            TestField("Qty. to Receive Total", 0);
            TestField("Quantity Received Total", 0);
        end;
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes(var AdviceLine_PT: Record "BET FN Advice Line"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if AdviceLine_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [AdviceLine_PT.FieldNo("Variant Code")]:
                begin
                    if AdviceLine_PT."Variant Code" <> '' then begin
                        ItemVariant_LT.Get(AdviceLine_PT."Item No.", AdviceLine_PT."Variant Code");
                        AdviceLine_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
                        AdviceLine_PT.Size := ItemVariant_LT."BET FN Size";
                        AdviceLine_PT.Colour := ItemVariant_LT."BET FN Colour";
                        AdviceLine_PT.Validate("Size Run");
                        AdviceLine_PT.Validate(Size);
                        AdviceLine_PT.Validate(Colour);
                    end else begin
                        AdviceLine_PT.Validate("Size Run", '');
                        AdviceLine_PT.Validate(Size, '');
                        AdviceLine_PT.Validate(Colour, '');
                    end;
                end;
            (CalledByFieldNo_P = AdviceLine_PT.FieldNo("Size Run")) or
            (CalledByFieldNo_P = AdviceLine_PT.FieldNo(Size)) or
            (CalledByFieldNo_P = AdviceLine_PT.FieldNo(Colour)):
                begin
                    if (AdviceLine_PT."Size Run" <> '') and (AdviceLine_PT.Size <> '')
                    and (AdviceLine_PT.Colour <> '')
                    then begin
                        GetItemVariant(ItemVariant_LT, AdviceLine_PT."Item No.", AdviceLine_PT."Size Run",
                                    AdviceLine_PT.Size, AdviceLine_PT.Colour, true);
                        if ItemVariant_LT.Code <> AdviceLine_PT."Variant Code" then
                            AdviceLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end else
                        if AdviceLine_PT."Variant Code" <> '' then
                            AdviceLine_PT.Validate("Variant Code", '');
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetItemVariant(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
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
        end else begin
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetSingleFashionAttributes(var AdviceLine_PT: Record "BET FN Advice Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
        SizesAss_LT: Record "BET FN Sizes Assigned";
    begin
        if AdviceLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", AdviceLine_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            AdviceLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", AdviceLine_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                AdviceLine_PT.Validate(Colour, ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", AdviceLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                AdviceLine_PT.Validate("Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    AdviceLine_PT.Validate(Size, SizesAss_LT.Size);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckQuantites(AdviceLine_PT: Record "BET FN Advice Line")
    var
        CannotBeLargerThanErr: Label '%1 cannot be larger than %2.', Comment = '%1, %2';
    begin
        if AdviceLine_PT."Qty.to Receive Part QM" > AdviceLine_PT."Qty. to Receive Total" then
            Error(CannotBeLargerThanErr, AdviceLine_PT.FieldCaption("Qty.to Receive Part QM"),
                            AdviceLine_PT.FieldCaption("Qty. to Receive Total"));
    end;

    [Scope('OnPrem')]
    procedure LookUpModelCard(AdviceLine_PT: Record "BET FN Advice Line")
    var
        Item_LT: Record Item;
        ModelCard_LP: Page "BET FN Model Card";
    begin
        Clear(Item_LT);
        Item_LT.SetRange("No.", AdviceLine_PT."Item No.");
        Clear(ModelCard_LP);
        ModelCard_LP.SetTableView(Item_LT);
        ModelCard_LP.RunModal();
    end;

    [Scope('OnPrem')]
    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, "Dimension Set ID");
    end;

    [Scope('OnPrem')]
    procedure LookupShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.LookupDimValueCode(FieldNumber, ShortcutDimCode);
        ValidateShortcutDimCode(FieldNumber, ShortcutDimCode);
    end;

    [Scope('OnPrem')]
    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.GetShortcutDimensions("Dimension Set ID", ShortcutDimCode);
    end;

    [Scope('OnPrem')]
    procedure ShowDimensions()
    var
        DimMgt_LC: Codeunit DimensionManagement;
        AdviceLbl: Label 'Advice';
    begin
        "Dimension Set ID" :=
          DimMgt_LC.EditDimensionSet("Dimension Set ID", StrSubstNo('%1 %2 %3', AdviceLbl, "Document No.", "Line No."));
        DimMgt_LC.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        //BEDAV CLI 05.04.16
        TestField("Qty. per Unit of Measure");
        exit(Round(Qty * "Qty. per Unit of Measure", 0.00001));
    end;

    [Scope('OnPrem')]
    procedure InitOutstandingQtys()
    begin
        Validate("Outstanding Quantity", Quantity - "Quantity Received Total");
        "Outstanding Quantity (Base)" := "Quantity (Base)" - "Qty. Received (Base)";
    end;
}

