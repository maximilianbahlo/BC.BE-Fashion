/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
table 5407607 "BET FN In Season Loc Cont Mtx"
{
    // beterna BB GVO 15.11.17 - Feld 67805 "Location Name" hinzugefügt
    //                         - Sec.-Key "Branch Sales Rate,Location Code" hinzugefügt

    Caption = 'In-Season Loc. Cont. Matrix';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(4; "Size Run Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(9; Brand; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(10; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(11; "From Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'From Date';
        }
        field(12; "To Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'To Date';
        }
        field(14; "Total Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Sales Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(16; "Total Ending Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Ending Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(18; "Colour Text"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(19; "Total Stock Turnover"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Stock Turnover';
        }
        field(23; "Branch Ending Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Branch Ending Inventory';
            DecimalPlaces = 0 : 5;
        }
        field(53; "Total Sales Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Sales Rate';
        }
        field(5; "Branch Sales Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Branch Sales Rate';
        }
        field(6; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;

            trigger OnValidate()
            var
                Location_LT: Record Location;
            begin
                if Location_LT.Get("Location Code") then
                    "Location Name" := Location_LT.Name;
            end;
        }
        field(7; "Branch Stock Turnover"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Branch Stock Turnover';
        }
        field(8; "Branch Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Branch Sales Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(13; "Location Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Name';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Branch Sales Rate", "Location Code")
        {
        }
    }

    fieldgroups
    {
    }
}

