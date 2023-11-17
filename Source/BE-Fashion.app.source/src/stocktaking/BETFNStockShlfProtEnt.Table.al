/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079286 "BET FN Stock Shlf Prot Ent"
{
    // BEDAV DAN 05.10.16 Table Relation für Seriennummer und Lotnummer entfernt

    Caption = 'Stockt. Shelf Protocol Entry';
    DrillDownPageId = "BET FN Stock Shlf Prot Ent";
    LookupPageId = "BET FN Stock Shlf Prot Ent";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Stock Shlf Prot Hdr"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
        }
        field(4; "Counting Date"; Date)
        {
            Caption = 'Counting Date';
        }
        field(5; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(7; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
        }
        field(8; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(9; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(10; "Shelf/Bin No."; Code[10])
        {
            Caption = 'Shelf/Bin No.';
        }
        field(11; "User ID"; Code[50])
        {
            Caption = 'User';
        }
        field(13; Exported; Boolean)
        {
            Caption = 'Exported';
        }
        field(14; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(15; "Unknown Barcode"; Code[20])
        {
            Caption = 'Unknown Barcode';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Document No.", "Shelf/Bin No.", "Unknown Barcode")
        {
            MaintainSiftIndex = false;
            SumIndexFields = Quantity;
        }
    }

    fieldgroups
    {
    }
}

