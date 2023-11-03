/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407712 "BET FN EDI Export Line"
{
    Caption = 'EDI Export Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(20; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(21; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = field("Item No."));
        }
        field(22; "Vendor Item No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            TableRelation = Item."No. 2" where("No." = field("Item No."));
        }
        field(23; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter('')) "BET FN Size Runs Total";
        }
        field(24; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(26; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(27; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(30; EAN; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."),
                                            "Variant Code" = field("Variant Code"));
        }
        field(31; Brand; Code[10])
        {

            CalcFormula = lookup(Item."BET FN Brand" where("No." = field("Item No.")));
            Caption = 'Brand Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "Realized Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Amount';
        }
        field(41; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(42; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(50; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(51; "Location Name"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Source Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT Entry No.';
        }
        field(101; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(102; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(103; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(104; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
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
        Error('Verboten.');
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