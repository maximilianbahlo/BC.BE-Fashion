table 5407835 "Posted Purchase Component Line"
{
    // beterna MTH 25.07.18 erstellt für Komponentenbeistellung (KBS)

    Caption = 'Purchase Component Line';

    fields
    {
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(11; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(12; "Component Buy-from Vendor No."; Code[20])
        {
            Caption = 'Component Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(13; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(14; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(15; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(16; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(18; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(19; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(20; "Production BOM No."; Code[20])
        {
            Caption = 'Production BOM No.';
            DataClassification = ToBeClassified;
            NotBlank = true;
            TableRelation = "Production BOM Header";
        }
        field(21; "Production BOM Version Code"; Code[20])
        {
            Caption = 'Production BOM Version Code';
            DataClassification = ToBeClassified;
            TableRelation = "Production BOM Version"."Version Code" WHERE("Production BOM No." = FIELD("Production BOM No."));
        }
        field(22; "Production BOM Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Production BOM Line No.';
            DataClassification = ToBeClassified;
        }
        field(25; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = ToBeClassified;
        }
        field(26; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(30; "Purchase Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Purchase Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(31; "Component Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Component Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(32; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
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
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(36; "Consumed Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Consumed Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(37; "Original Component Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Original Component Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(40; "Purchase Quantity (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Purchase Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(41; "Component Quantity (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Component Quantity (Base)';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(42; "Quantity (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity (Base)';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(44; "Quantity Provided (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Provided (Base)';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(46; "Consumed Quantity (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Consumed Quantity (Base)';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(50; "Component Location Code"; Code[10])
        {
            Caption = 'Component Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }
        field(51; "Vendor Component Location Code"; Code[10])
        {
            Caption = 'Vendor Component Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }
        field(60; "Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Cost (LCY)';
            DataClassification = ToBeClassified;
        }
        field(61; "Unit Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(70; "Providing Date"; Date)
        {
            Caption = 'Providing Date';
            DataClassification = ToBeClassified;
        }
        field(71; "Manual changed"; Boolean)
        {
            Caption = 'Manual changed';
            DataClassification = ToBeClassified;
        }
        field(72; "Manual Created"; Boolean)
        {
            Caption = 'Manual Created';
            DataClassification = ToBeClassified;
        }
        field(80; "Model No."; Code[20])
        {
            Caption = 'Model No.';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(81; "Model Variant Code"; Code[10])
        {
            Caption = 'Model Variant Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Model No."));
        }
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(101; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(103; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            DataClassification = ToBeClassified;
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

