/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407712 "BET FN EDI Export Line"
{
    Caption = 'EDI Export Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Export Entry" = rm,
                      tabledata "BET FN EDI Export Header" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(21; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Item Variant Code.';
        }
        field(22; "Vendor Item No."; Code[35])
        {
            Caption = 'Vendor Item No.';
            TableRelation = Item."No. 2" where("No." = field("Item No."));
            ObsoleteState = Removed;
            ObsoleteReason = '#29271 Removed - field will be replaced with field Vendor Item No 50';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(23; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter('')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(24; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(26; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(27; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(28; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(29; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(30; EAN; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."),
                                            "Variant Code" = field("Variant Code"));
            ToolTip = 'Specifies the EAN.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: Replaced by GTIN. Move to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(32; GTIN; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"), "Item No." = field("Item No."), "Variant Code" = field("Variant Code"));
            ToolTip = 'Specifies the GTIN.';
        }
        field(31; Brand; Code[10])
        {

            CalcFormula = lookup(Item."BET FN Brand" where("No." = field("Item No.")));
            Caption = 'Brand Code';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Brand.';
        }
        field(40; "Realized Gross Sales Price"; Decimal)
        {
            Caption = 'Realized Gross Sales Amount';
            ToolTip = 'Specifies the Realized Gross Sales Price.';
        }
        field(41; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(42; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(50; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(51; "Location Name"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Location Name.';
        }
        field(52; "Vendor Item No. 50"; Code[50])
        {
            Caption = 'Vendor Item No.';
            TableRelation = Item."No. 2" where("No." = field("Item No."));
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(100; "Source Entry No."; Integer)
        {
            Caption = 'OUT SLSRPT Entry No.';
        }
        field(101; "Source Type"; Integer)
        {
        }
        field(102; "Source Subtype"; Integer)
        {
            ObsoleteState = Removed;
            ObsoleteReason = '#37397 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(103; "Source No."; Code[20])
        {
            ObsoleteState = Removed;
            ObsoleteReason = '#37397 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(104; "Source Line No."; Integer)
        {
            ObsoleteState = Removed;
            ObsoleteReason = '#37397 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", EAN, Quantity)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: Replaced by GTIN. Move to the new key immediately.';
            ObsoleteTag = '26.3';
        }
        key(Key3; "Document No.", GTIN, Quantity)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
    begin
        if "Source Type" = Database::"BET FN EDI Export Entry" then begin
            EDIExportEntry_LT.Get("Source Entry No.");
            EDIExportEntry_LT."EDI Export Document Created" := false;
            EDIExportEntry_LT."EDI Export Document No." := '';
            EDIExportEntry_LT.Modify();
        end;
    end;

    trigger OnModify()
    begin
        TestExportDocumentCreated();
    end;

    trigger OnRename()
    begin
#pragma warning disable LC0048
        Error('Verboten.');
#pragma warning restore LC0048
    end;

    var
        EDIExportHeader_GT: Record "BET FN EDI Export Header";

    local procedure GetHeader()
    begin
        if EDIExportHeader_GT."No." <> "Document No." then
            EDIExportHeader_GT.Get("Document No.");
    end;

    local procedure TestExportDocumentCreated()
    begin
        GetHeader();
        EDIExportHeader_GT.TestField("EDI Export Entry Created", false);
    end;
}