/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407835 "BET FN Posted Purchase Comp Ln"
{
    // beterna MTH 25.07.18 erstellt für Komponentenbeistellung (KBS)

    Caption = 'Purchase Component Line';
    DataClassification = CustomerContent;

    fields
    {
        field(2; "Document No."; Code[20])
        {

            Caption = 'Document No.';
            DataClassification = CustomerContent;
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
        }
        field(11; "Variant Code"; Code[10])
        {

            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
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
        }
        field(18; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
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
        field(26; Description; Text[50])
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
                "Quantity (Base)" := CalcBaseQty(Quantity);
            end;
        }
        field(34; "Quantity Provided"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(36; "Consumed Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Consumed Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(37; "Original Component Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Original Component Quantity';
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
        field(44; "Quantity Provided (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided (Base)';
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
        field(60; "Unit Cost (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Cost (LCY)';
            DataClassification = CustomerContent;
        }
        field(61; "Unit Amount (LCY)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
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

            Caption = 'Model No.';
            DataClassification = CustomerContent;
            TableRelation = Item;
        }
        field(81; "Model Variant Code"; Code[10])
        {

            Caption = 'Model Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Model No."));
        }
        field(100; "Source Type"; Integer)
        {

            Caption = 'Source Type';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(103; "Source Line No."; Integer)
        {

            Caption = 'Source Line No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        exit(Round(Qty * "Qty. per Unit of Measure", 0.00001));
    end;
}

