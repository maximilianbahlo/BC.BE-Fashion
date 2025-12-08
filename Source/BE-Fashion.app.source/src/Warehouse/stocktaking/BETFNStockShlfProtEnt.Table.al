/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079286 "BET FN Stock Shlf Prot Ent"
{

    Caption = 'Stockt. Shelf Protocol Entry';
    DrillDownPageId = "BET FN Stock Shlf Prot Ent";
    LookupPageId = "BET FN Stock Shlf Prot Ent";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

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
            ToolTip = 'Specifies the Location Code.';
        }
        field(4; "Counting Date"; Date)
        {
            Caption = 'Counting Date';
            ToolTip = 'Specifies the Counting Date.';
        }
        field(5; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
            ObsoleteTag = '27.0';
        }
        field(5079206; "Ident Numbers Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            ToolTip = 'Specifies the Ident Numbers Type.';
        }
        field(7; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the Serial No.';
        }
        field(8; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the Lot No.';
        }
        field(9; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(10; "Shelf/Bin No."; Code[10])
        {
            Caption = 'Shelf/Bin No.';
            ToolTip = 'Specifies the Shelf/Bin No.';
        }
        field(11; "User ID"; Code[50])
        {
            Caption = 'User';
            ToolTip = 'Specifies the User ID.';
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
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code, switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(16; "GTIN Code"; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(15; "Unknown Barcode"; Code[20])
        {
            Caption = 'Unknown Barcode';
            ToolTip = 'Specifies the Unknown Barcode.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Shelf/Bin No.", "Unknown Barcode")
        {
            IncludedFields = Quantity;
        }
    }

    fieldgroups
    {
    }
}

