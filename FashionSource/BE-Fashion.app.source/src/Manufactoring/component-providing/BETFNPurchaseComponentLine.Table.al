/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407831 "BET FN Purchase Component Line"
{

    Caption = 'Purchase Component Line';
    DrillDownPageId = "BET FN Purchase Comp Lns Lt";
    LookupPageId = "BET FN Purchase Comp Lns Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Size Runs Assigned" = r,
        tabledata "BET FN Sizes Assigned" = r,
        tabledata "Item Tracking Code" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Production BOM Line" = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = r,
        tabledata "Reservation Entry" = rimd,
        tabledata "Tracking Specification" = rimd;

    fields
    {
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
        }
        field(2; "Document No."; Code[20])
        {

            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
        }
        field(3; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            ToolTip = 'Specifies the Document Line No.';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the value of the Line No. field.';
        }
        field(10; "Item No."; Code[20])
        {

            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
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
                    "Ident Numbers Type Enum" := Item_LT."BET FN Ident Nos Type Enum";
                    "Item No. 2" := Item_LT."No. 2";
                    Description := Item_LT.Description;

                    GetSingleFashionAttributes();
                end else begin
                    "Component Buy-from Vendor No." := '';
                    "Vendor Component Location Code" := '';
                    "Unit of Measure Code" := '';
                    "Qty. per Unit of Measure" := 0;
                    "Ident Numbers Type Enum" := "Ident Numbers Type Enum"::Default;
                    "Item No. 2" := '';
                    Description := '';
                    Validate("Variant Code", '');
                end;
            end;
        }
        field(11; "Variant Code"; Code[10])
        {

            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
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
            Caption = 'Component Buy-from Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Component Buy-from Vendor No.';
        }
        field(13; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Unit of Measure Code.';
        }
        field(14; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
            ToolTip = 'Specifies the quantity per Unit of Measure.';
        }
        field(15; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Colour Code"));
            end;
        }
        field(16; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(17; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo("Size Run"));
            end;
        }
        field(18; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            begin
                VerifyFashionAttributes(FieldNo(Size));
            end;
        }
        field(19; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
        field(5079204; "Ident Numbers Type Enum"; Enum "BET FN Identification Nos Type")
        {
            Caption = 'Ident Numbers Type';
            ToolTip = 'Specifies the Ident Numbers Type.';
        }
        field(20; "Production BOM No."; Code[20])
        {

            Caption = 'Production BOM No.';
            NotBlank = true;
            TableRelation = "Production BOM Header";
            ToolTip = 'Specifies the Production BOM No.';
        }
        field(21; "Production BOM Version Code"; Code[20])
        {

            Caption = 'Production BOM Version Code';
            TableRelation = "Production BOM Version"."Version Code" where("Production BOM No." = field("Production BOM No."));
            ToolTip = 'Specifies the Production BOM Version Code.';
        }
        field(22; "Production BOM Line No."; Integer)
        {

            BlankZero = true;
            Caption = 'Production BOM Line No.';
            ToolTip = 'Specifies the Production BOM Line No.';
        }
        field(25; "Item No. 2"; Code[20])
        {

            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(26; Description; Text[100])
        {

            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(30; "Purchase Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Purchase Quantity.';
        }
        field(31; "Component Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Component Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Component Quantity.';
            trigger OnValidate()
            var
                PurchaseLine_LT: Record "Purchase Line";
                ProductionMgt_LC: Codeunit "BET FN Purchase Component Mgt";
            begin
                if CurrFieldNo <> 0 then
                    TestProviding();
                // statt: Quantity := "Purchase Quantity (Base)" * "Component Quantity";
                Quantity := "Purchase Quantity" * "Component Quantity";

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
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity.';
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
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Outstanding Quantity.';
        }
        field(34; "Quantity Provided"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity Provided.';
            trigger OnValidate()
            begin
                InitOutstandingQty();
            end;
        }
        field(35; "Canceled Qty. to Provide"; Decimal)
        {

            BlankZero = true;
            Caption = 'Canceled Qty. to Provide';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Canceled Qty. to Provide.';
            trigger OnValidate()
            begin
                InitOutstandingQty();
            end;
        }
        field(36; "Consumed Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Consumed Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Consumed Quantity.';
            trigger OnValidate()
            begin
                InitOutstandingQty();
            end;
        }
        field(37; "Original Component Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Original Component Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(38; "Quantity Provided not Consumed"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided not Consumed';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Provided not Consumed.';
        }
        field(39; "Purchase Outstanding Qty."; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Outstanding Qty.';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Purchase Outstanding Qty.';
        }
        field(40; "Purchase Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Purchase Quantity (Base).';
        }
        field(41; "Component Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Component Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Component Quantity (Base).';
        }
        field(42; "Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity (Base).';
        }
        field(43; "Outstanding Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Outstanding Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Outstanding Quantity (Base).';
        }
        field(44; "Quantity Provided (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Provided (Base).';
        }
        field(45; "Cancel. Qty. to Provide (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Cancel. Qty. to Provide (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Cancel. Qty. to Provide (Base).';
        }
        field(46; "Consumed Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Consumed Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Consumed Quantity (Base).';
        }
        field(48; "Qty. Prov. not Consumed (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Qty. Prov. not Consumed (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity Prov. not Consumed (Base).';
        }
        field(49; "Purch. Outstanding Qty. (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Outstanding Qty. (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Purch. Outstanding Qty. (Base).';
        }
        field(50; "Component Location Code"; Code[10])
        {

            Caption = 'Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Component Location Code.';
        }
        field(51; "Vendor Component Location Code"; Code[10])
        {

            Caption = 'Vendor Component Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Vendor Component Location Code.';
        }
        field(52; "In Providing Document"; Boolean)
        {

            Caption = 'In Providing Document';
            ToolTip = 'Specifies the In Providing Document.';
        }
        field(60; "Unit Cost (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Cost (LCY)';
            ToolTip = 'Specifies the Unit Cost (LCY).';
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
            ToolTip = 'Specifies the Unit Amount (LCY).';
        }
        field(62; "Outstanding Unit Amount (LCY)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Outstanding Unit Amount (LCY)';
            ToolTip = 'Specifies the Outstanding Unit Amount (LCY).';
        }
        field(63; "Unit Cost last Invoice (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Cost last Invoice (LCY)';
            ToolTip = 'Specifies the Unit Cost last Invoice (LCY).';
        }
        field(64; "Unit Amount last Invoice (LCY)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Unit Amount last Invoice (LCY)';
            ToolTip = 'Specifies the Unit Amount last Invoice (LCY).';
        }
        field(70; "Providing Date"; Date)
        {

            Caption = 'Providing Date';
            ToolTip = 'Specifies the Providing Date.';
        }
        field(71; "Manual changed"; Boolean)
        {

            Caption = 'Manual changed';
            ToolTip = 'Specifies the Manual changed.';
        }
        field(72; "Manual Created"; Boolean)
        {

            Caption = 'Manual Created';
            ToolTip = 'Specifies the Manual Created.';
        }
        field(80; "Model No."; Code[20])
        {
            Caption = 'Model No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Model No.';
        }
        field(81; "Model Variant Code"; Code[10])
        {
            Caption = 'Model Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Model No."));
            ToolTip = 'Specifies the Model Variant Code.';
        }
        field(82; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the Lot No.';
            TableRelation = "Lot No. Information"."Lot No." where("Item No." = field("Item No."), "Variant Code" = field("Variant Code"));
        }
        field(83; "Additional Prov. Qty."; Decimal)
        {
            Caption = 'Additional Providing Quantity';
            ToolTip = 'Specifies the quantity to provide additionaly.';
            BlankZero = true;
            DecimalPlaces = 0 : 5;
            trigger OnValidate()
            begin
                InitOutstandingQty();
            end;
        }
        field(84; "Cons. Add. Prov. Qty."; Decimal)
        {
            Caption = 'Consumed Additional Providing Quantity';
            ToolTip = 'Specifies the value of the Consumed Additional Providing Quantity field.';
            BlankZero = true;
            DecimalPlaces = 0 : 5;
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key3; "Vendor Component Location Code", "In Providing Document")
        {
        }

        key(Key5; "Item No.", "Variant Code", "Providing Date")
        {
            IncludedFields = Quantity, "Quantity (Base)", "Outstanding Quantity", "Outstanding Quantity (Base)", "Quantity Provided", "Quantity Provided (Base)", "Consumed Quantity", "Consumed Quantity (Base)", "Quantity Provided not Consumed", "Qty. Prov. not Consumed (Base)";
        }
        key(Key6; "Item No.", "Variant Code", "Vendor Component Location Code")
        {
            Enabled = false;
            IncludedFields = "Quantity Provided not Consumed", "Qty. Prov. not Consumed (Base)";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestProviding();
        DeleteItemTrackingLines();
    end;

    trigger OnInsert()
    var
        PurchaseLine_LT: Record "Purchase Line";
        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
    begin
        BETFNPurchaseComponentMgt.InitValuesFromPurchaseLine(Rec, PurchaseLine_LT, true);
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
        if "Quantity Provided" > "Consumed Quantity" then
            "Outstanding Quantity" := Quantity - "Quantity Provided"
        else
            "Outstanding Quantity" := Quantity - "Consumed Quantity";

        "Quantity Provided not Consumed" := ("Quantity Provided" - "Consumed Quantity") - "Canceled Qty. to Provide";

        if "Outstanding Quantity" < 0 then
            "Outstanding Quantity" := 0;
        if "Quantity Provided not Consumed" < 0 then
            "Quantity Provided not Consumed" := 0;

        if "Purchase Outstanding Qty." = 0 then
            "Outstanding Quantity" := 0;

        "Component Quantity (Base)" := CalcBaseQty("Component Quantity");
        "Quantity (Base)" := CalcBaseQty(Quantity);
        "Outstanding Quantity (Base)" := CalcBaseQty("Outstanding Quantity");
        "Consumed Quantity (Base)" := CalcBaseQty("Consumed Quantity");
        "Quantity Provided (Base)" := CalcBaseQty("Quantity Provided");
        "Qty. Prov. not Consumed (Base)" := CalcBaseQty("Quantity Provided not Consumed");
        "Cancel. Qty. to Provide (Base)" := CalcBaseQty("Canceled Qty. to Provide");

        Validate("Unit Cost (LCY)");

        OnAfterInitOutstandingQty(Rec);
    end;

    procedure RegisterItemTrackingFromReservationEntries(var TempReservationEntry: Record "Reservation Entry" temporary; TrackingQuantityBase: Decimal)
    var
        SourceTrackingSpecification: Record "Tracking Specification";
        TempTrackingSpecification: Record "Tracking Specification" temporary;
        ItemTrackingLines: Page "Item Tracking Lines";
        EntryNo: Integer;
    begin
        if not HasLotItemTracking() then
            exit;

        DeleteItemTrackingLines();

        if TrackingQuantityBase = 0 then begin
            ClearLotNoHelper();
            exit;
        end;

        if not TempReservationEntry.FindSet() then begin
            ClearLotNoHelper();
            exit;
        end;

        InitSourceTrackingSpecification(SourceTrackingSpecification, TrackingQuantityBase);
        repeat
            EntryNo += 1;
            TempTrackingSpecification := SourceTrackingSpecification;
            TempTrackingSpecification."Entry No." := EntryNo;
            TempTrackingSpecification."Lot No." := TempReservationEntry."Lot No.";
            TempTrackingSpecification."Serial No." := TempReservationEntry."Serial No.";
            TempTrackingSpecification."Quantity (Base)" := Abs(TempReservationEntry."Quantity (Base)");
            TempTrackingSpecification."Qty. to Handle (Base)" := Abs(TempReservationEntry."Quantity (Base)");
            TempTrackingSpecification."Qty. to Invoice (Base)" := Abs(TempReservationEntry."Quantity (Base)");
            TempTrackingSpecification."Qty. to Handle" := CalcQty(Abs(TempReservationEntry."Quantity (Base)"));
            TempTrackingSpecification."Qty. to Invoice" := CalcQty(Abs(TempReservationEntry."Quantity (Base)"));
            TempTrackingSpecification.Insert();
        until TempReservationEntry.Next() = 0;

        ItemTrackingLines.SetSignFactor(-1);
        ItemTrackingLines.RegisterItemTrackingLines(SourceTrackingSpecification, WorkDate(), TempTrackingSpecification);
        SetItemTrackingNonAvailabilityRelevant();
        ClearLotNoHelper();
    end;

    procedure AppendItemTrackingFromReservationEntries(var TempReservationEntry: Record "Reservation Entry" temporary; TrackingQuantityBase: Decimal)
    var
        ReservationEntry: Record "Reservation Entry";
        TempCombinedReservationEntry: Record "Reservation Entry" temporary;
        EntryNo: Integer;
    begin
        if not HasLotItemTracking() then
            exit;

        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if ReservationEntry.FindSet() then
            repeat
                EntryNo += 1;
                TempCombinedReservationEntry := ReservationEntry;
                TempCombinedReservationEntry."Entry No." := EntryNo;
                TempCombinedReservationEntry.Insert();
            until ReservationEntry.Next() = 0;

        if TempReservationEntry.FindSet() then
            repeat
                EntryNo += 1;
                TempCombinedReservationEntry := TempReservationEntry;
                TempCombinedReservationEntry."Entry No." := EntryNo;
                TempCombinedReservationEntry.Insert();
            until TempReservationEntry.Next() = 0;

        RegisterItemTrackingFromReservationEntries(TempCombinedReservationEntry, GetItemTrackingAssignedQtyBase() + TrackingQuantityBase);
    end;

    procedure OpenItemTrackingLinesReadOnly()
    var
        SourceTrackingSpecification: Record "Tracking Specification";
        ItemTrackingLines: Page "Item Tracking Lines";
    begin
        if not HasLotItemTracking() then
            exit;

        if Rec.IsTemporary() then begin
            OpenSummaryItemTrackingEntries();
            exit;
        end;

        if not HasItemTrackingAssignment() then
            exit;

        InitSourceTrackingSpecification(SourceTrackingSpecification, GetItemTrackingAssignedQtyBase());

        ItemTrackingLines.SetSignFactor(-1);
        ItemTrackingLines.SetInbound(true);
        ItemTrackingLines.SetSourceSpec(SourceTrackingSpecification, WorkDate());
        ItemTrackingLines.Editable(false);
        ItemTrackingLines.RunModal();
    end;

    local procedure OpenSummaryItemTrackingEntries()
    var
        TempTrackingSpecification: Record "Tracking Specification" temporary;
        BETFNPurchCompTrkgSummary: Page "BET FN Purch.Comp. Trkg. Sum";
        EntryNo: Integer;
    begin
        CollectSummaryTrackingSpecification(TempTrackingSpecification, EntryNo);

        if TempTrackingSpecification.IsEmpty() then
            exit;

        BETFNPurchCompTrkgSummary.SetTrackingSpecification(TempTrackingSpecification, "Item No.", Description, "Quantity Provided", "Additional Prov. Qty.");
        BETFNPurchCompTrkgSummary.RunModal();
    end;

    local procedure CollectSummaryTrackingSpecification(var TempTrackingSpecification: Record "Tracking Specification" temporary; var EntryNo: Integer)
    var
        PurchaseComponentLine: Record "BET FN Purchase Component Line";
        ReservationEntry: Record "Reservation Entry";
    begin
        SetSummarySourceFilter(PurchaseComponentLine);
        if not PurchaseComponentLine.FindSet() then
            exit;

        repeat
            PurchaseComponentLine.SetItemTrackingSourceFilter(ReservationEntry);
            ReservationEntry.SetRange(Positive, false);
            ReservationEntry.SetFilter("Lot No.", '<>%1', '');
            if ReservationEntry.FindSet() then
                repeat
                    UpsertSummaryTrackingSpecification(
                        TempTrackingSpecification,
                        ReservationEntry,
                        PurchaseComponentLine,
                        PurchaseComponentLine."Qty. per Unit of Measure",
                        EntryNo);
                until ReservationEntry.Next() = 0;
        until PurchaseComponentLine.Next() = 0;
    end;

    procedure DeleteItemTrackingLines()
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilter(ReservationEntry);
        if ReservationEntry.IsEmpty() then
            exit;

        ReservationEntry.DeleteAll(true);
    end;

    procedure SetItemTrackingSourceFilter(var ReservationEntry: Record "Reservation Entry")
    begin
        ReservationEntry.SetSourceFilter(Database::"BET FN Purchase Component Line", GetItemTrackingSourceSubtype(), "Document No.", "Line No.", true);
        ReservationEntry.SetSourceFilter('', "Document Line No.");
    end;

    local procedure SetSummarySourceFilter(var PurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
        PurchaseComponentLine.SetRange("Document Type", "Document Type");
        PurchaseComponentLine.SetRange("Document No.", "Document No.");
        PurchaseComponentLine.SetRange("Item No.", "Item No.");
        PurchaseComponentLine.SetRange("Variant Code", "Variant Code");
        PurchaseComponentLine.SetRange("Colour Code", "Colour Code");
        PurchaseComponentLine.SetRange("Size Run", "Size Run");
        PurchaseComponentLine.SetRange(Size, Size);
    end;

    local procedure UpsertSummaryTrackingSpecification(var TempTrackingSpecification: Record "Tracking Specification" temporary; ReservationEntry: Record "Reservation Entry"; PurchaseComponentLine: Record "BET FN Purchase Component Line"; QtyPerUnitOfMeasure: Decimal; var EntryNo: Integer)
    var
        QuantityBase: Decimal;
    begin
        QuantityBase := Abs(ReservationEntry."Quantity (Base)");

        TempTrackingSpecification.Reset();
        TempTrackingSpecification.SetRange("Lot No.", ReservationEntry."Lot No.");
        TempTrackingSpecification.SetRange("Serial No.", ReservationEntry."Serial No.");
        TempTrackingSpecification.SetRange("Package No.", ReservationEntry."Package No.");
        TempTrackingSpecification.SetRange("Expiration Date", ReservationEntry."Expiration Date");
        TempTrackingSpecification.SetRange("Warranty Date", ReservationEntry."Warranty Date");
        if TempTrackingSpecification.FindFirst() then begin
            TempTrackingSpecification."Quantity (Base)" += QuantityBase;
            TempTrackingSpecification."Qty. to Handle (Base)" += QuantityBase;
            TempTrackingSpecification."Qty. to Invoice (Base)" += QuantityBase;
            TempTrackingSpecification."Qty. to Handle" := CalcQtyByUOM(TempTrackingSpecification."Qty. to Handle (Base)", QtyPerUnitOfMeasure);
            TempTrackingSpecification."Qty. to Invoice" := CalcQtyByUOM(TempTrackingSpecification."Qty. to Invoice (Base)", QtyPerUnitOfMeasure);
            TempTrackingSpecification.Modify();
            TempTrackingSpecification.Reset();
            exit;
        end;

        TempTrackingSpecification.Reset();
        TempTrackingSpecification.Init();
        EntryNo += 1;
        TempTrackingSpecification."Entry No." := EntryNo;
        TempTrackingSpecification."Item No." := PurchaseComponentLine."Item No.";
        TempTrackingSpecification.Description := PurchaseComponentLine.Description;
        TempTrackingSpecification.Positive := false;
        TempTrackingSpecification."Lot No." := ReservationEntry."Lot No.";
        TempTrackingSpecification."Serial No." := ReservationEntry."Serial No.";
        TempTrackingSpecification."Package No." := ReservationEntry."Package No.";
        TempTrackingSpecification."Expiration Date" := ReservationEntry."Expiration Date";
        TempTrackingSpecification."Warranty Date" := ReservationEntry."Warranty Date";
        TempTrackingSpecification."Quantity (Base)" := QuantityBase;
        TempTrackingSpecification."Qty. to Handle (Base)" := QuantityBase;
        TempTrackingSpecification."Qty. to Invoice (Base)" := QuantityBase;
        TempTrackingSpecification."Qty. to Handle" := CalcQtyByUOM(QuantityBase, QtyPerUnitOfMeasure);
        TempTrackingSpecification."Qty. to Invoice" := CalcQtyByUOM(QuantityBase, QtyPerUnitOfMeasure);
        TempTrackingSpecification.Insert();
    end;

    local procedure CalcQtyByUOM(QtyBase: Decimal; QtyPerUnitOfMeasure: Decimal): Decimal
    begin
        if QtyPerUnitOfMeasure = 0 then
            exit(0);

        exit(Round(QtyBase / QtyPerUnitOfMeasure, 0.00001));
    end;

    procedure HasItemTrackingAssignment(): Boolean
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        exit(not ReservationEntry.IsEmpty());
    end;

    local procedure GetItemTrackingAssignedQtyBase(): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if ReservationEntry.IsEmpty() then
            exit(0);

        ReservationEntry.CalcSums("Quantity (Base)");
        exit(Abs(ReservationEntry."Quantity (Base)"));
    end;

    local procedure SetItemTrackingNonAvailabilityRelevant()
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        if ReservationEntry.FindSet(true) then
            repeat
                ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
                ReservationEntry.Modify();
            until ReservationEntry.Next() = 0;
    end;

    procedure ClearLotNoHelper()
    begin
        if "Lot No." = '' then
            exit;

        Clear("Lot No.");
        if not Rec.IsTemporary() then
            Modify();
    end;

    local procedure InitSourceTrackingSpecification(var SourceTrackingSpecification: Record "Tracking Specification"; TrackingQuantityBase: Decimal)
    begin
        Clear(SourceTrackingSpecification);
        SourceTrackingSpecification.InitTrackingSpecification(
            Database::"BET FN Purchase Component Line",
            GetItemTrackingSourceSubtype(),
            "Document No.",
            '',
            "Document Line No.",
            "Line No.",
            "Variant Code",
            "Vendor Component Location Code",
            "Qty. per Unit of Measure");
        SourceTrackingSpecification."Item No." := "Item No.";
        SourceTrackingSpecification.Description := Description;
        SourceTrackingSpecification.Positive := false;
        SourceTrackingSpecification."Quantity (Base)" := TrackingQuantityBase;
        SourceTrackingSpecification."Qty. to Handle (Base)" := TrackingQuantityBase;
        SourceTrackingSpecification."Qty. to Invoice (Base)" := TrackingQuantityBase;
        SourceTrackingSpecification."Qty. to Handle" := CalcQty(TrackingQuantityBase);
        SourceTrackingSpecification."Qty. to Invoice" := CalcQty(TrackingQuantityBase);
    end;

    procedure HasLotItemTracking(): Boolean
    var
        Item: Record Item;
        ItemTrackingCode: Record "Item Tracking Code";
        TempItemTrackingSetup: Record "Item Tracking Setup" temporary;
        ItemTrackingManagement: Codeunit "Item Tracking Management";
    begin
        if not IsExtendedComponentProvidingLogicEnabled() then
            exit(false);

        if "Item No." = '' then
            exit(false);

        if not Item.Get("Item No.") then
            exit(false);

        if (Item."Item Tracking Code" = '') or (not ItemTrackingCode.Get(Item."Item Tracking Code")) then
            exit(false);

        ItemTrackingManagement.GetItemTrackingSetup(
            ItemTrackingCode,
            Enum::"Item Ledger Entry Type"::"Negative Adjmt.",
            false,
            TempItemTrackingSetup);

        exit(TempItemTrackingSetup."Lot No. Required" or TempItemTrackingSetup."Lot No. Info Required");
    end;

    procedure IsExtendedComponentProvidingLogicEnabled(): Boolean
    var
        ProvidingSetup: Record "BET FN Providing Setup";
    begin
        if not ProvidingSetup.Get() then
            exit(false);

        exit(ProvidingSetup."Enable Ext. Comp. Prov. Logic");
    end;

    local procedure GetItemTrackingSourceSubtype(): Integer
    begin
        exit("Document Type".AsInteger());
    end;

    local procedure CalcQty(Qty: Decimal): Decimal
    begin
        TestField("Qty. per Unit of Measure");
        exit(Round(Qty / "Qty. per Unit of Measure", 0.00001));
    end;

    local procedure GetSingleFashionAttributes()
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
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
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if "Item No." = '' then
            exit;

        TestProviding();

        if "Ident Numbers Type Enum" = "Ident Numbers Type Enum"::Default then
            exit;

        case true of
            CalledByFieldNo_P in [FieldNo("Variant Code")]:
                if "Variant Code" <> '' then begin
                    ItemVariant_LT.Get("Item No.", "Variant Code");
                    if BETFNFeatureKeyMgt.IsPurchasingBlockedEnabled() then
                        ItemVariant_LT.TestField("Purchasing Blocked", false)
                    else
#pragma warning disable AL0432
                        ItemVariant_LT.TestField("BET FN Blocked For Purchase", false);
#pragma warning restore AL0432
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
                        ItemVariant_LT.TestField("Purchasing Blocked", false);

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

    [Obsolete('Replaced by OnAfterInitOutstandingQty event to support extensibility', '27.2')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeResetQtyProvNotConsumed(var BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitOutstandingQty(var BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
    end;
}

