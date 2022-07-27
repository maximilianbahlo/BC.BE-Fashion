/// <summary>
/// [advice]
/// Modules: 
/// </summary>
table 5079420 "BET FN Posted Advice Line"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV DAN 18.11.16 Felder 45,49,50 zugefügt                                                       ^
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Posted Advice Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Advice Header"."No.";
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
        }
        field(4; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(5; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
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
        field(12; "Quantity Received"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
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
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(17; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(19; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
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
        field(24; "Ignore in Availability"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore in Availability';
        }
        field(29; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(30; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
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
        }
        field(36; "Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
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
        field(200; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
            SumIndexFields = "Quantity Received";
        }
        key(Key2; "Item No.", Colour, "Size Run", "Expected Receipt Date")
        {
        }
        key(Key3; "Item No.", "Variant Code", "Location Code", "Expected Receipt Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Quantity Received";
        }
        key(Key4; "Source No.", "Source Line No.")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Quantity Received";
        }
    }

    fieldgroups
    {
    }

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

