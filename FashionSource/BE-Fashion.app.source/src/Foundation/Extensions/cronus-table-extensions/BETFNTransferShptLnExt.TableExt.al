/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232671 "BET FN Transfer Shpt Ln Ext" extends "Transfer Shipment Line"
{
    // Fashion neue Felder 5407541..5407545
    // Fashion [consignment]
    // Fashion WHS
    // 

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Enum "BET FN Identification Nos Type" (field 5079206) for extensibility.';
            ObsoleteTag = '27.0';
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            begin
#pragma warning disable AL0432
                "BET FN Identification Nos Type" := "BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = const("Item Reference Type"::"BET FN GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(5079223; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            TableRelation = "VAT Business Posting Group";
        }
        field(5079224; "BET FN VAT Prod Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
        }
        field(5079301; "BET FN New Shortcut Dim 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,New';
            Caption = 'New Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(5079302; "BET FN New Shortcut Dim 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,New';
            Caption = 'New Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(5079303; "BET FN Transit Shc Dim 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,1,Transit';
            Caption = 'Transit Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(5079304; "BET FN Transit Shc Dim 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '5079200,2,2,Transit';
            Caption = 'Transit Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(5079305; "BET FN New Dim Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'New Dimension Set ID';
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
        field(5079306; "BET FN Transit Dim Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
        field(5232650; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(5232651; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232652; "BET FN Inventory Quantity"; Decimal)
        {

            CalcFormula = sum("Value Entry"."Item Ledger Entry Quantity" where("Item No." = field("Item No."),
                                                                                "Variant Code" = field("Variant Code"),
                                                                                "Location Code" = field("Transfer-from Code")));
            Caption = 'Inventory Quantiy';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232654; "BET FN Transfer From Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Zone Code';
        }
        field(5232655; "BET FN Transfer To Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Zone Code';
        }
        field(5232658; "BET FN General Bus Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
        }
        field(5407541; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5407542; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(5407543; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(5407544; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(5407545; "BET FN Source Subline No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Editable = false;
        }
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
    }
    keys
    {
        key(BETFNKey1; "Document No.", Quantity)
        {
        }
    }
}
