/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079279 "BET FN Price Mgt Location"
{
    // BEDAV USC 12.06.13 Anpassungen für Entwicklungs-DB vorgenommen
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Price Management Location';
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = '#23321 Pending removal. Table will be replaced with BET FN Price Notif. Entry';
    ObsoleteTag = '21.4';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Description = 'BEDAV USC 18.12.14 Code10 => Code20';
            TableRelation = "BET FN Posted Price Mgt Header";
        }
        field(2; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            TableRelation = Item;
        }
        field(4; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5; "Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; Inventory; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(7; "Transfer Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Transfer Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(8; "Current Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Current Gross Sales Price';
        }
        field(9; "New Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'New Gross Sales Price';
        }
        field(20; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
        }
        field(22; "Line Type"; Enum "BET FN Price Mgt Line Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
        }
        field(23; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(24; Status; Enum "BET FN Price Mgt Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
        }
        field(25; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Location Code", "Item No.", "Colour Code")
        {
            Clustered = true;
        }
        key(Key2; "Location Code", "Item No.", "Colour Code")
        {
        }
        key(Key3; "Entry No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

}

