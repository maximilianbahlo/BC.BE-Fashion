/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
table 5079300 "BET FN Package Scan Line Arch"
{
    Caption = 'Package Scan Line Arch';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Package Scan Header";
        }
        field(2; "Document Type"; Enum "BET FN Package Scan Type")
        {
            Caption = 'Document Type';
            DataClassification = CustomerContent;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(4; "Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Date';
            Editable = false;
        }
        field(5; "Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Time';
            Editable = false;
        }
        field(6; "Created by user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by user';
            Editable = false;
        }
        field(10; "Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Warehouse Shipment No.';
            TableRelation = "Warehouse Shipment Header";
        }
        field(11; "Package No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Package No.';
            TableRelation = "BET FN Package Header Archive";
        }
        field(12; Weight; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight';
            MinValue = 0;
        }
        field(13; "Tracking ID"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Tracking ID';
        }
        field(14; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(15; "Ship-to Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name';
        }
        field(16; "Ship-to Name 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Name 2';
        }
        field(17; "Ship-to Address"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address';
        }
        field(18; "Ship-to Address 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Address 2';
        }
        field(19; "Ship-to City"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to City';
        }
        field(20; "Ship-to Contact"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Contact';
        }
        field(21; "Ship-to Post Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Post Code';
            TableRelation = "Post Code";
            ValidateTableRelation = false;
        }
        field(22; "Ship-to County"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to County';
        }
        field(23; "Ship-to Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(24; "Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            Editable = false;
        }
        field(25; "Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
        }
        field(26; "External Document No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'External Document No.';
        }
        field(100; "Archived at Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Archived at Date';
        }
        field(101; "Archived at Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Archived at Time';
        }
        field(102; "Archived by user"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived by user';
        }
    }
    keys
    {
        key(PK; "Document No.", "Document Type", "Line No.")
        {
            Clustered = true;
        }
    }
}
