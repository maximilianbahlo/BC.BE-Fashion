/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5079420 "BET FN Posted Advice Line"
{
    Caption = 'Posted Advice Line';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Posted Advice Lines";
    DrillDownPageId = "BET FN Posted Advice Lines";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Advice Header"."No.";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(7; "EAN-Code"; Code[20])
        {
            Caption = 'Barcode';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by "BET FN GTIN Code", switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }

        field(56; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference" where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(8; "Posted Whse. Receipt No."; Code[20])
        {
            Caption = 'Posted Whse. Receipt No.';
            TableRelation = "Posted Whse. Receipt Header";
            ToolTip = 'Specifies the Posted Whse. Receipt No.';
        }
        field(9; "Posted Whse. Receipt Line No."; Integer)
        {
            Caption = 'Posted Whse. Receipt Line No.';
            ToolTip = 'Specifies the Posted Whse. Receipt Line No.';
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(12; "Quantity Received"; Decimal)
        {
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the received quantity.';
        }
        field(14; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(15; "Expected Receipt Date"; Date)
        {
            Caption = 'ETA';
            ToolTip = 'Specifies the Expected Receipt Date.';
        }
        field(16; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(17; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(19; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(20; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order),
                                                           "No." = field("Source No."));
            ToolTip = 'Specifies the Source No.';
        }
        field(21; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            ToolTip = 'Specifies the Source Line No.';
        }
        field(22; "Not orderd"; Boolean)
        {
            Caption = 'Not orderd';
            ToolTip = 'Specifies if the item was not ordered.';
        }
        field(24; "Ignore in Availability"; Boolean)
        {
            Caption = 'Ignore in Availability';
        }
        field(29; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(30; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(32; "Qty. Received Part QM"; Decimal)
        {
            Caption = 'Qty. Received Part QM';
            ToolTip = 'Specifies the proportion of the quantity received that is intended for QM.';
        }
        field(33; Comment; Boolean)
        {

            CalcFormula = exist("Purch. Comment Line" where("Document Type" = filter(Order),
                                                             "No." = field("Source No."),
                                                             "Document Line No." = field("Source Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the Order Type (variable).';
        }
        field(35; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(36; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(37; "Dimension Set ID"; Integer)
        {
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
            Caption = 'Receiving Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(39; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies if the line is canceled.';
        }
        field(40; "Canceled Qty."; Decimal)
        {
            Caption = 'Qty. Canceled';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the cancelled quantity.';
        }
        field(41; "Origin Order No."; Code[20])
        {
            Caption = 'Origin Order No.';
        }
        field(42; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group.';
        }
        field(43; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code.';
        }
        field(44; "Missing Qty. in Adv.Finished"; Decimal)
        {
            BlankZero = true;
            Caption = 'Missing Qty. in Advice Finished';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the missing quantity.';
        }
        field(45; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(49; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
        }
        field(50; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(51; "Miss. Qty. in Adv. Fin. (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Miss. Qty. in Adv. Fin. (Base)';
            Editable = false;
            DecimalPlaces = 0 : 2;
        }
        field(53; "Qty. Received Part QM (Base)"; Decimal)
        {
            Caption = 'Qty. Received Part QM (Base)';
            Editable = false;
            DecimalPlaces = 0 : 2;
        }
        field(54; "Canceled Qty. (Base)"; Decimal)
        {
            Caption = 'Canceled Qty. (Base)';
            Editable = false;
            DecimalPlaces = 0 : 5;
        }
        field(200; Finished; Boolean)
        {
            Caption = 'Finished';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Colour, "Size Run", "Expected Receipt Date")
        {
        }
        key(Key3; "Item No.", "Variant Code", "Location Code", "Expected Receipt Date")
        {
            IncludedFields = "Quantity Received";
        }
        key(Key4; "Source No.", "Source Line No.")
        {
            IncludedFields = "Quantity Received";
        }
    }

    fieldgroups
    {
    }

    /// <summary>
    /// ShowDimensions.
    /// </summary>
    procedure ShowDimensions()
    var
        DimMgt_LC: Codeunit DimensionManagement;
        AdviceLbl: Label 'Advice';
    begin
        "Dimension Set ID" :=
          DimMgt_LC.EditDimensionSet("Dimension Set ID", StrSubstNo('%1 %2 %3', AdviceLbl, "Document No.", "Line No."));
        DimMgt_LC.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;
}

