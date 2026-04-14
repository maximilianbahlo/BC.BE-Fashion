/// <summary>
/// [ident]
/// Modules: 
/// </summary>
table 5079201 "BET FN Identification Card"
{
    //                        - Key "Product Group Code,Item Category Code,Vendor Item No.,Vendor No.,Posting Date" gelöscht

    Caption = 'Ident Card';
    DataCaptionFields = "No.";
    DrillDownPageId = "BET FN Identification Nos Lt";
    LookupPageId = "BET FN Identification Nos Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Identification Card" = rm,
                      tabledata "BET FN Price Mgt Detail Line" = rd,
                      tabledata "Item" = r,
                      tabledata "Item Entry Relation" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Location" = r,
                      tabledata "Purch. Inv. Header" = r,
                      tabledata "Reservation Entry" = r,
                      tabledata "Tracking Specification" = r,
                      tabledata "Value Entry" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
            ToolTip = 'Specifies the No.';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            Editable = false;
            ToolTip = 'Specifies the Posting Date.';
        }
        field(4; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(6; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(8; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(9; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(10; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(11; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(12; "Sum Inventory"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Lot No" = field("Main Ident No."),
                                                                                "Posting Date" = field(upperlimit("Date Filter")),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Sum Inventory';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Inventory.';
        }
        field(13; "Sum Purchases (Qty.)"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Lot No" = field("Main Ident No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item Ledger Entry Type" = const(Purchase),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Sum Purchases (Qty.)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of purchases.';
        }
        field(14; "Sum Sales (Qty.)"; Decimal)
        {

            CalcFormula = - sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Lot No" = field("Main Ident No."),
                                                                                 "Posting Date" = field("Date Filter"),
                                                                                 "Location Code" = field("Location Filter"),
                                                                                 "Item Ledger Entry Type" = const(Sale),
                                                                                 "Item No." = field("Item No."),
                                                                                 "Variant Code" = field("Variant Code")));
            Caption = 'Sum Sales (Qty.)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of sales.';
        }
        field(18; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            ObsoleteState = Removed;
            ObsoleteReason = '#29271 Removed - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(19; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(20; "Main Ident No."; Code[20])
        {
            Caption = 'Main Ident No.';
            ToolTip = 'Specifies the Main Ident No.';
        }
        field(21; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(22; "Serial No. Inventory"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Serial No" = field("No."),
                                                                                "Posting Date" = field(upperlimit("Date Filter")),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Serial No. Inventory';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Inventory.';
        }
        field(23; "Serial No. Purchases (Qty.)"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Serial No" = field("No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item Ledger Entry Type" = const(Purchase),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Sum Purchases (Qty.)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of purchases.';
        }
        field(24; "Serial No. Sales (Qty.)"; Decimal)
        {

            CalcFormula = - sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Serial No" = field("No."),
                                                                                 "Posting Date" = field("Date Filter"),
                                                                                 "Location Code" = field("Location Filter"),
                                                                                 "Item Ledger Entry Type" = const(Sale),
                                                                                 "Item No." = field("Item No."),
                                                                                 "Variant Code" = field("Variant Code")));
            Caption = 'Serial No. Sales (Qty.)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of sales.';
        }
        field(26; "Sum Pos Adjmt. (Qty.)"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Lot No" = field("Main Ident No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item Ledger Entry Type" = const("Positive Adjmt."),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Sum Pos Adjmt. (Qty.)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of positive adjustments.';
        }
        field(27; "Sum Neg Adjmt. (Qty.)"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Lot No" = field("Main Ident No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item Ledger Entry Type" = const("Negative Adjmt."),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Sum Neg Adjmt. (Qty.)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of negative adjustments.';
        }
        field(28; "Serial No. Pos Adjmt. (Qty)"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Serial No" = field("No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item Ledger Entry Type" = const("Positive Adjmt."),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Serial No. Pos Adjmt. (Qty)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of positive adjustments.';
        }
        field(29; "Serial No. Neg Adjmt. (Qty)"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Serial No" = field("No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item Ledger Entry Type" = const("Negative Adjmt."),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Serial No. Neg Adjmt. (Qty)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of negative adjustments.';
        }
        field(30; "Sum Transfer (Qty.)"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Lot No" = field("Main Ident No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item Ledger Entry Type" = const(Transfer),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Sum Transfer (Qty.)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of transfers.';
        }
        field(31; "Serial No. Transfer (Qty.)"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("BET FN Serial No" = field("No."),
                                                                                "Posting Date" = field("Date Filter"),
                                                                                "Location Code" = field("Location Filter"),
                                                                                "Item Ledger Entry Type" = const(Transfer),
                                                                                "Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code")));
            Caption = 'Serial No. Transfer (Qty.)';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of transfers.';
        }
        field(50; "Unit Cost (LCY)"; Decimal)
        {
            Caption = 'Unit Cost (LCY)';
        }
        field(51; "Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Gross Sales Amount (LCY)';
        }
        field(52; "Label Price (LCY)"; Decimal)
        {
            Caption = 'Label Price (LCY)';
        }
        field(54; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Editable = false;
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(55; "Inventory Posting Group"; Code[20])
        {
            Caption = 'Inventory Posting Group';
            TableRelation = "Inventory Posting Group";
        }
        field(56; "Label Type"; Code[10])
        {
            Caption = 'Label Type';
            TableRelation = "BET FN Label Type";
        }
        field(57; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            Editable = false;
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
        field(5079201; "Ident Numbers Type Enum"; Enum "BET FN Identification Nos Type")
        {
            Caption = 'Ident Numbers Type';
            Editable = false;
            ToolTip = 'Specifies the Ident Numbers Type.';
        }
        field(58; Season; Code[10])
        {
            Caption = 'Season Code';
            Editable = false;
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(59; "Campaign No."; Code[20])
        {
            Caption = 'Campaign No.';
            Editable = false;
            TableRelation = Campaign;
            ToolTip = 'Specifies the Campaign No.';
        }
        field(60; Brand; Code[10])
        {
            Caption = 'Brand Code';
            Editable = false;
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
        }
        field(61; FDim1; Code[20])
        {
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1";
            ToolTip = 'Specifies the Fashion Dimension 1.';
        }
        field(62; FDim2; Code[20])
        {
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2";
            ToolTip = 'Specifies the Fashion Dimension 2.';
        }
        field(63; FDim3; Code[20])
        {
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3";
            ToolTip = 'Specifies the Fashion Dimension 3.';
        }
        field(64; FDim4; Code[20])
        {
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4";
            ToolTip = 'Specifies the Fashion Dimension 4.';
        }
        field(65; FDim5; Code[20])
        {
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5";
            ToolTip = 'Specifies the Fashion Dimension 5.';
        }
        field(66; FDim6; Code[20])
        {
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6";
            ToolTip = 'Specifies the Fashion Dimension 6.';
        }
        field(67; FDim7; Code[20])
        {
            Caption = 'Fashion Dimension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7";
            ToolTip = 'Specifies the Fashion Dimension 7.';
        }
        field(68; FDim8; Code[20])
        {
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8";
            ToolTip = 'Specifies the Fashion Dimension 8.';
        }
        field(69; FDim9; Code[20])
        {
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9";
            ToolTip = 'Specifies the Fashion Dimension 9.';
        }
        field(70; FDim10; Code[20])
        {
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10";
            ToolTip = 'Specifies the Fashion Dimension 10.';
        }
        field(80; Division; Code[10])
        {
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division.';
        }
        field(81; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
            ToolTip = 'Specifies the Main Waregroup.';
        }
        field(99; "Transfer To Cash Reg."; Boolean)
        {
            Caption = 'Transfer To Cash Reg.';
            ObsoleteState = Pending;
            ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
            ObsoleteTag = '26.4';

        }
        field(102; Canceled; Boolean)
        {
            Caption = 'Canceled';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.")
        {
        }
        key(Key3; "Transfer To Cash Reg.")
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
            ObsoleteTag = '26.4';
        }
        key(Key4; "Vendor No.")
        {
        }
        key(Key5; "Item No.", Colour, "Size Run", Size)
        {
        }
        key(Key6; "Document No.")
        {
        }
#pragma warning disable AL0432
        key(Key7; "Ident Numbers Type", "Item Category Code", "Item No.")
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Key10 with Ident Numbers Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
        key(Key8; "Ident Numbers Type")
        {
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Key11 with Ident Numbers Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
#pragma warning restore AL0432
        key(Key9; Season, "Item Category Code")
        {
        }
        key(Key10; "Ident Numbers Type Enum", "Item Category Code", "Item No.")
        {
        }
        key(Key11; "Ident Numbers Type Enum")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        RecRefToCheck_GTR.GetTable(Rec);
        FashCheckMgt_GC.CheckDelete(RecRefToCheck_GTR);

        GrossSalesPriceRedEntry_GT.Reset();
        GrossSalesPriceRedEntry_GT.SetCurrentKey("Item No.");
        GrossSalesPriceRedEntry_GT.SetRange("Item No.", "No.");
        case "Ident Numbers Type Enum" of
            "Ident Numbers Type Enum"::"Single Ident":
                GrossSalesPriceRedEntry_GT.SetRange("Serial No.", "No.");
            "Ident Numbers Type Enum"::"Group Ident":
                GrossSalesPriceRedEntry_GT.SetRange("Lot No.", "No.");
        end;
        GrossSalesPriceRedEntry_GT.DeleteAll();
    end;

    trigger OnModify()
    begin
        if not SetChangeCheckOff_G then begin
            RecRefToCheck_GTR.GetTable(Rec);
            FashCheckMgt_GC.CheckModify(RecRefToCheck_GTR);
        end;

#pragma warning disable AL0432
        "Transfer To Cash Reg." := false;
#pragma warning restore AL0432
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename does not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        GrossSalesPriceRedEntry_GT: Record "BET FN Price Mgt Detail Line";
        FashCheckMgt_GC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_GTR: RecordRef;
        SetChangeCheckOff_G: Boolean;

    procedure FashionIdNoHasEntries() Empty: Boolean
    var
        ItemJourn_LT: Record "Item Journal Line";
        ItemEntry_LT: Record "Item Ledger Entry";
        // SalesLine_LT: Record "Sales Line";
        ReservEntry_LT: Record "Reservation Entry";
        TrackingSpecification_LT: Record "Tracking Specification";
    begin
        Empty := true;
        ItemEntry_LT.Reset();
        ItemEntry_LT.SetCurrentKey("Lot No.", "Serial No.");
        if "Ident Numbers Type Enum" = "Ident Numbers Type Enum"::"Single Ident" then begin
            ItemEntry_LT.SetRange(ItemEntry_LT."Serial No.", "No.");
            ItemEntry_LT.SetRange(ItemEntry_LT."Lot No.", "Main Ident No.");
        end else
            ItemEntry_LT.SetRange(ItemEntry_LT."Lot No.", "No.");
        if not ItemEntry_LT.IsEmpty() then
            Empty := false;
        if Empty then begin
            ItemJourn_LT.Reset();
            ItemJourn_LT.SetCurrentKey("Lot No.", "Serial No.");
            if "Ident Numbers Type Enum" = "Ident Numbers Type Enum"::"Single Ident" then begin
                ItemJourn_LT.SetRange("Serial No.", "No.");
                ItemJourn_LT.SetRange("Lot No.", "Main Ident No.");
            end else
                ItemJourn_LT.SetRange("Lot No.", "No.");
            if not ItemJourn_LT.IsEmpty() then
                Empty := false;
        end;
        /*
        if Empty then begin
          SalesLine_LT.Reset();
          SalesLine_LT.SetCurrentKey(LotsDistribution_FN,ExplodeLot_FN);
          if "Ident Numbers Type" = "Ident Numbers Type"::"Single Ident" then begin
            SalesLine_LT.SetRange(ExplodeLot_FN,"No.");
            SalesLine_LT.SetRange(LotsDistribution_FN,"Main Ident No.");
          end else
            SalesLine_LT.SetRange(LotsDistribution_FN,"No.");
          if SalesLine_LT.FindFirst() then
            Empty := false;
        end;
        */
        if Empty then begin
            TrackingSpecification_LT.Reset();
            TrackingSpecification_LT.SetCurrentKey("Lot No.", "Serial No.");
            if "Ident Numbers Type Enum" = "Ident Numbers Type Enum"::"Group Ident" then
                TrackingSpecification_LT.SetRange("Lot No.", "No.")
            else
                TrackingSpecification_LT.SetRange("Serial No.", "No.");
            if not TrackingSpecification_LT.IsEmpty() then
                Empty := false;
        end;
        if Empty then begin
            ReservEntry_LT.Reset();
            ReservEntry_LT.SetCurrentKey("Lot No.", "Serial No.");
            if "Ident Numbers Type Enum" = "Ident Numbers Type Enum"::"Single Ident" then begin
                ReservEntry_LT.SetRange("Serial No.", "No.");
                ReservEntry_LT.SetRange("Lot No.", "Main Ident No.");
            end else
                ReservEntry_LT.SetRange("Lot No.", "No.");
            if not ReservEntry_LT.IsEmpty() then
                Empty := false;
        end;
        exit(Empty);

    end;

    procedure UpdateIdentCardPrices(PurchaseReceiptLine_PT: Record "Purch. Rcpt. Line"; PurchaseLine_PT: Record "Purchase Line")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        Item_LT: Record Item;
        ItemEntryRelation_LT: Record "Item Entry Relation";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        ItemEntryRelation_LT.Reset();
        ItemEntryRelation_LT.SetCurrentKey("Source ID", "Source Type");
        ItemEntryRelation_LT.SetRange("Source Type", Database::"Purch. Rcpt. Line");
        ItemEntryRelation_LT.SetRange("Source Subtype", 0);
        ItemEntryRelation_LT.SetRange("Source ID", PurchaseReceiptLine_PT."Document No.");
        ItemEntryRelation_LT.SetRange("Source Batch Name", '');
        ItemEntryRelation_LT.SetRange("Source Prod. Order Line", 0);
        ItemEntryRelation_LT.SetRange("Source Ref. No.", PurchaseReceiptLine_PT."Line No.");
        if ItemEntryRelation_LT.FindSet() then
            repeat
                ItemLedgerEntry_LT.Get(ItemEntryRelation_LT."Item Entry No.");
                Item_LT.Get(ItemLedgerEntry_LT."Item No.");
                case Item_LT."BET FN Ident Nos Type Enum" of
                    Item_LT."BET FN Ident Nos Type Enum"::"Single Ident":
                        begin
                            IdentCard_LT.Get(CopyStr(ItemLedgerEntry_LT."Serial No.", 1, MaxStrLen(IdentCard_LT."No.")));

                            if IdentCard_LT."Unit Cost (LCY)" <> PurchaseLine_PT."Unit Cost (LCY)" then begin
                                IdentCard_LT."Unit Cost (LCY)" := PurchaseLine_PT."Unit Cost (LCY)";
                                IdentCard_LT.Modify(true);
                            end;
                        end;

                    Item_LT."BET FN Ident Nos Type Enum"::"Group Ident":
                        begin
                            IdentCard_LT.Get(CopyStr(ItemLedgerEntry_LT."Lot No.", 1, MaxStrLen(IdentCard_LT."No.")));

                            if IdentCard_LT."Unit Cost (LCY)" <> PurchaseLine_PT."Unit Cost (LCY)" then begin
                                IdentCard_LT."Unit Cost (LCY)" := PurchaseLine_PT."Unit Cost (LCY)";
                                IdentCard_LT.Modify(true);
                            end;
                        end;
                end;
            until ItemEntryRelation_LT.Next() = 0;
    end;

    procedure CalcInventoryPerLocation(IdentNo_P: Code[20]; Datefilter_P: Text[30]; var Location_P: array[20] of Code[10]; var InvQty_P: array[20] of Decimal)
    var
        IdentCard_LT: Record "BET FN Identification Card";
        Location_LT: Record Location;
        i_L: Integer;
    begin
        IdentCard_LT.Get(IdentNo_P);
        Clear(Location_P);
        Clear(InvQty_P);
        if Datefilter_P <> '' then
            IdentCard_LT.SetFilter("Date Filter", Datefilter_P);

        Location_LT.Reset();
        Location_LT.SetRange("Use As In-Transit", false);
        Location_LT.SetRange("BET FN Active", true);
        if Location_LT.FindSet() then
            repeat
                i_L := i_L + 1;
                Location_P[i_L] := Location_LT.Code;
                IdentCard_LT.SetFilter("Location Filter", Location_LT.Code);
                case IdentCard_LT."Ident Numbers Type Enum" of
                    IdentCard_LT."Ident Numbers Type Enum"::"Single Ident":
                        begin
                            IdentCard_LT.CalcFields("Serial No. Inventory");
                            InvQty_P[i_L] := IdentCard_LT."Serial No. Inventory";
                        end;

                    IdentCard_LT."Ident Numbers Type Enum"::"Group Ident":
                        begin
                            IdentCard_LT.CalcFields("Sum Inventory");
                            InvQty_P[i_L] := IdentCard_LT."Sum Inventory";
                        end;
                end;
            until (Location_LT.Next() = 0) or (i_L = 20);
    end;

    procedure GetInvoiceNo(IdentNo_P: Code[20]; var VendorInvoiceNo_P: Code[35]; var InvoiceDate_P: Date)
    var
        Identcard_LT: Record "BET FN Identification Card";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        ValueEntry_LT: Record "Value Entry";
        ValueEntryInv_LT: Record "Value Entry";
        InvoiceNo_L: Code[20];
    begin
        Identcard_LT.Reset();
        Identcard_LT.Get(IdentNo_P);
        case Identcard_LT."Ident Numbers Type Enum" of
            Identcard_LT."Ident Numbers Type Enum"::"Single Ident":
                begin
                    ValueEntry_LT.SetCurrentKey("BET FN Serial No", "BET FN Lot No", "Entry Type", "Posting Date", "Document No.", "Location Code");
                    ValueEntry_LT.SetRange("BET FN Serial No", Identcard_LT."No.");
                end;
            Identcard_LT."Ident Numbers Type Enum"::"Group Ident":
                begin
                    ValueEntry_LT.SetCurrentKey("BET FN Lot No", "BET FN Serial No", "Entry Type", "Posting Date", "Document No.", "Location Code");
                    ValueEntry_LT.SetRange("BET FN Lot No", Identcard_LT."No.");
                end;
        end;
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Purchase);
        ValueEntry_LT.SetRange("BET FN Shipment Posted", true);

        if ValueEntry_LT.FindFirst() then
            if ValueEntry_LT."Invoiced Quantity" = 0 then begin
                // Lieferung u. Rechnung getrennt gebucht
                ValueEntryInv_LT.Reset();
                case Identcard_LT."Ident Numbers Type Enum" of
                    Identcard_LT."Ident Numbers Type Enum"::"Single Ident":
                        ValueEntryInv_LT.SetCurrentKey("BET FN Serial No", "BET FN Lot No", "Entry Type", "Posting Date", "Document No.", "Location Code");
                    Identcard_LT."Ident Numbers Type Enum"::"Group Ident":
                        ValueEntryInv_LT.SetCurrentKey("BET FN Lot No", "BET FN Serial No", "Entry Type", "Posting Date", "Document No.", "Location Code");
                end;
                ValueEntryInv_LT.CopyFilters(ValueEntry_LT);
                ValueEntryInv_LT.SetRange("BET FN Shipment Posted", false);
                ValueEntryInv_LT.SetRange("Item Ledger Entry No.", ValueEntry_LT."Item Ledger Entry No.");
                ValueEntryInv_LT.SetFilter("Invoiced Quantity", '<>%1', 0);
                if ValueEntryInv_LT.FindFirst() then
                    InvoiceNo_L := ValueEntryInv_LT."Document No.";
            end;

        PurchInvHeader_LT.Reset();
        PurchInvHeader_LT.SetRange("No.", InvoiceNo_L);
        if PurchInvHeader_LT.FindFirst() then begin
            VendorInvoiceNo_P := PurchInvHeader_LT."Vendor Invoice No.";
            InvoiceDate_P := PurchInvHeader_LT."Document Date";
        end;
    end;

    procedure SetChangeCheckOff(SetChangeCheckOff_P: Boolean)
    begin
        SetChangeCheckOff_G := SetChangeCheckOff_P;
    end;

    [Obsolete('#48293 Pending removal - Reason deprecated (will be removed in version 30.5)', '27.5')]
    procedure ShowEntries(OnlyOpenEntries_P: Boolean)
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        PageManagement: Codeunit "Page Management";
    begin
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Lot No.", "Serial No.");
        ItemLedgerEntry_LT.SetRange("Item No.", "Item No.");
        ItemLedgerEntry_LT.SetRange("Variant Code", "Variant Code");
        case "Ident Numbers Type Enum" of
            "Ident Numbers Type Enum"::"Group Ident":
                ItemLedgerEntry_LT.SetRange("Lot No.", "No.");
            "Ident Numbers Type Enum"::"Single Ident":
                begin
                    ItemLedgerEntry_LT.SetRange("Lot No.", "Main Ident No.");
                    ItemLedgerEntry_LT.SetRange("Serial No.", "No.");
                end;
        end;
        if OnlyOpenEntries_P then begin
            ItemLedgerEntry_LT.SetRange(Open, true);
#pragma warning disable LC0027
            Page.Run(Page::"BET FN ID No Rem Qty", ItemLedgerEntry_LT);
#pragma warning restore LC0027
        end else
            Page.Run(PageManagement.GetDefaultLookupPageIDByVar(ItemLedgerEntry_LT), ItemLedgerEntry_LT);
    end;
}

