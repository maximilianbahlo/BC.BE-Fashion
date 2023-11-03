/// <summary>
/// [package]
/// Modules: 
/// </summary>
table 5079424 "BET FN Package Line Archive"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV USC 22.11.16 fehlende Felder von Package Line angelegt

    Caption = 'Package Line Archive';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Editable = false;
            TableRelation = "BET FN Package Header Archive";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            Editable = false;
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
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(8; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(9; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            Editable = false;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(10; "Variant Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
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
        field(104; "Source Document"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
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
        field(1000; "Archived from user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived from user';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(1001; "Archived at Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Archived at Date';
        }
        field(1002; "Archived at Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Archived at Time';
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
}

