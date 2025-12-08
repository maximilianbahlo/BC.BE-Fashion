/// <summary>
/// [package]
/// Modules: 
/// </summary>
table 5079416 "BET FN Package Line"
{

    Caption = 'Package Line';
    DrillDownPageId = "BET FN Package Line List";
    LookupPageId = "BET FN Package Line List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Package Header" = r,
                      tabledata "BET FN Package Line" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Package Header";
            ToolTip = 'Specifies the Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            Editable = false;
            TableRelation = "Warehouse Shipment Header";
            ToolTip = 'Specifies the Shipment No.';
        }
        field(4; "Shipment Line No."; Integer)
        {
            Caption = 'Shipment Line No.';
            ToolTip = 'Specifies the Shipment Line No.';
        }
        field(5; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(13; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(6; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(8; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(9; Size; Code[10])
        {
            Caption = 'Size Code';
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(10; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(11; "Sequence Size"; Integer)
        {
            Caption = 'Sequence Size';
            Editable = false;
            ToolTip = 'Specifies the Sequence Size.';
        }
        field(12; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(50; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(101; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(103; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
            ToolTip = 'Specifies the Source Line No.';
        }
        field(104; "Source Document"; Enum "Warehouse Activity Source Document")
        {
            Caption = 'Source Document';
            Editable = false;
            ToolTip = 'Specifies the Source Document.';
        }
        field(105; "Create from User"; Code[50])
        {
            Caption = 'Create from User';
            ToolTip = 'Specifies the user that has created the package.';
        }
        field(106; "Create at Date"; Date)
        {
            Caption = 'Create at Date';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(107; "Create at Time"; Time)
        {
            Caption = 'Create at Time';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(5407507; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407508; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(5407509; "Manual Packageline"; Boolean)
        {
            Caption = 'Manual Packageline';
            ToolTip = 'Specifies the Manual Packageline.';
        }
        field(5407510; "Identification Nos Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            InitValue = EAN;
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Identification Nos Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Identification Nos Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
        field(5079201; "Identification Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            Caption = 'Ident Numbers Type';
            InitValue = GTIN;
            ToolTip = 'Specifies the Identification Nos Type.';
        }
        field(5407511; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the Serial No.';
        }
        field(5407512; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the Lot No.';
        }
        field(5407513; "Reference No."; Code[50])
        {
            Caption = 'Reference No.';
            ToolTip = 'Specifies the Reference No.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source Subtype", "Source No.", "Source Line No.")
        {
            IncludedFields = Quantity;
        }
        key(Key3; "Shipment No.", "Shipment Line No.")
        {
            IncludedFields = Quantity;
        }
        key(Key4; "Location Code", "Create at Date")
        {
            IncludedFields = Quantity;
        }
    }

    fieldgroups
    {
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnInsert()
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        PackageHeader_LT.Get("Document No.");
        PackageHeader_LT.TestField(Status, PackageHeader_LT.Status::Open);
        "Shipment No." := PackageHeader_LT."Shipment No.";

        "Create from User" := BETFNHelpersGeneral.ReturnUserId();
        "Create at Date" := WorkDate();
        "Create at Time" := Time();
    end;

    procedure PackageLinesExistingForWhseDoc(WhseShipmentDocumentNo_P: Code[20]): Boolean
    var
        PackageLine_LT: Record "BET FN Package Line";
    begin
        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Shipment No.");
        PackageLine_LT.SetRange("Shipment No.", WhseShipmentDocumentNo_P);
        exit(not PackageLine_LT.IsEmpty());
    end;
}

