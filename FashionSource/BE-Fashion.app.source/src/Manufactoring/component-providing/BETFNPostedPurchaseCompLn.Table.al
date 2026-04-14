/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
table 5407835 "BET FN Posted Purchase Comp Ln"
{

    Caption = 'Purchase Component Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(2; "Document No."; Code[20])
        {

            Caption = 'Document No.';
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
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(11; "Variant Code"; Code[10])
        {

            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(12; "Component Buy-from Vendor No."; Code[20])
        {
            Caption = 'Component Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(13; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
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
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(16; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(18; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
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
        }
#pragma warning disable AS0086
        field(26; Description; Text[100])
        {

            Caption = 'Description';
        }
#pragma warning restore AS0086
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
                "Quantity (Base)" := CalcBaseQty(Quantity);
            end;
        }
        field(34; "Quantity Provided"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity Provided.';
        }
        field(36; "Consumed Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Consumed Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Consumed Quantity.';
        }
        field(37; "Original Component Quantity"; Decimal)
        {

            BlankZero = true;
            Caption = 'Original Component Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(40; "Purchase Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Purchase Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(41; "Component Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Component Quantity (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(42; "Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(44; "Quantity Provided (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Quantity Provided (Base)';
            DecimalPlaces = 0 : 5;
        }
        field(46; "Consumed Quantity (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Consumed Quantity (Base)';
            DecimalPlaces = 0 : 5;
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
        field(60; "Unit Cost (LCY)"; Decimal)
        {

            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Cost (LCY)';
            ToolTip = 'Specifies the Unit Cost (LCY).';
        }
        field(61; "Unit Amount (LCY)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            ToolTip = 'Specifies the Unit Amount (LCY).';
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
        }
        field(81; "Model Variant Code"; Code[10])
        {

            Caption = 'Model Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Model No."));
        }
        field(100; "Source Type"; Integer)
        {

            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            Editable = false;
        }
        field(103; "Source Line No."; Integer)
        {

            Caption = 'Source Line No.';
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

