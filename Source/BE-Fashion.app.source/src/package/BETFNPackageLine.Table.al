/// <summary>
/// [package]
/// Modules: 
/// </summary>
table 5079416 "BET FN Package Line"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV FL 13.05.14 Fkt. PackageLinesExistingForWhseDoc
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Package Line';
    DrillDownPageID = "BET FN Package Line List";
    LookupPageID = "BET FN Package Line List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Package Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Editable = false;
            TableRelation = "Warehouse Shipment Header";
        }
        field(4; "Shipment Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Line No.';
        }
        field(5; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'USC 13.04.11 Code13 => Code20';
            TableRelation = "BET FN EAN";
        }
        field(6; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(8; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(9; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(10; "Variant Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(11; "Sequence Size"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence Size';
            Editable = false;
        }
        field(12; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(50; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(100; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(103; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(104; "Source Document"; Enum "Warehouse Activity Source Document")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
            Editable = false;
        }
        field(105; "Create from User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Create from User';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(106; "Create at Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Create at Date';
        }
        field(107; "Create at Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Create at Time';
        }
        field(5407507; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407508; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(5407509; "Manual Packageline"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Packageline';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Source Type", "Source Subtype", "Source No.", "Source Line No.")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity;
        }
        key(Key3; "Shipment No.", "Shipment Line No.")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = Quantity;
        }
        key(Key4; "Location Code", "Create at Date")
        {
            SumIndexFields = Quantity;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        PackageHeader_LT.Get("Document No.");
        PackageHeader_LT.TestField(Status, PackageHeader_LT.Status::Open);
        "Shipment No." := PackageHeader_LT."Shipment No.";

        "Create from User" := UserId();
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

