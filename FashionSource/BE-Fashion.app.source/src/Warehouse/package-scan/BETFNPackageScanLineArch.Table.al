/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
table 5079300 "BET FN Package Scan Line Arch"
{
    Caption = 'Package Scan Line Arch';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Package Scan Header";
        }
        field(2; "Document Type"; Enum "BET FN Package Scan Type")
        {
            Caption = 'Document Type';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "Created Date"; Date)
        {
            Caption = 'Created Date';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(5; "Created Time"; Time)
        {
            Caption = 'Created Time';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(6; "Created by user"; Code[50])
        {
            Caption = 'Created by user';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(10; "Shipment No."; Code[20])
        {
            Caption = 'Warehouse Shipment No.';
            TableRelation = "Warehouse Shipment Header";
            ToolTip = 'Specifies the Warehouse Shipment No.';
        }
        field(11; "Package No."; Code[20])
        {
            Caption = 'Package No.';
            TableRelation = "BET FN Package Header Archive";
            ToolTip = 'Specifies the Package No.';
        }
        field(12; Weight; Decimal)
        {
            Caption = 'Weight';
            MinValue = 0;
            ToolTip = 'Specifies the Package Weight.';
        }
        field(13; "Tracking ID"; Code[20])
        {
            Caption = 'Tracking ID';
            ToolTip = 'Specifies the Tracking ID.';
        }
        field(14; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(15; "Ship-to Name"; Text[100])
        {
            Caption = 'Ship-to Name';
            ToolTip = 'Specifies the Ship-to name.';
        }
        field(16; "Ship-to Name 2"; Text[50])
        {
            Caption = 'Ship-to Name 2';
            ToolTip = 'Specifies the Ship-to name 2.';
        }
        field(17; "Ship-to Address"; Text[100])
        {
            Caption = 'Ship-to Address';
            ToolTip = 'Specifies the Ship-to address.';
        }
        field(18; "Ship-to Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
            ToolTip = 'Specifies the Ship-to address 2.';
        }
        field(19; "Ship-to City"; Text[30])
        {
            Caption = 'Ship-to City';
            ToolTip = 'Specifies the Ship-to city.';
        }
        field(20; "Ship-to Contact"; Text[100])
        {
            Caption = 'Ship-to Contact';
        }
        field(21; "Ship-to Post Code"; Code[20])
        {
            Caption = 'Ship-to Post Code';
            TableRelation = "Post Code";
            ValidateTableRelation = false;
        }
        field(22; "Ship-to County"; Text[30])
        {
            Caption = 'Ship-to County';
        }
        field(23; "Ship-to Country/Region Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(24; "Destination No."; Code[20])
        {
            Caption = 'Destination No.';
            Editable = false;
        }
        field(25; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
        }
        field(26; "External Document No."; Code[35])
        {
            Caption = 'External Document No.';
            ToolTip = 'Specifies the External Document No.';
        }
        field(100; "Archived at Date"; Date)
        {
            Caption = 'Archived at Date';
        }
        field(101; "Archived at Time"; Time)
        {
            Caption = 'Archived at Time';
        }
        field(102; "Archived by user"; Code[50])
        {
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
