/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
table 5079349 "BET FN Sales Bonus Entry"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Sales Bonus Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Line No"; Integer)
        {
            Caption = 'Line No';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(6; "Salespers./Purch. Code"; Code[20])
        {
            Caption = 'Salespers./Purch. Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(7; "User ID"; Code[50])
        {
            Caption = 'User ID';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(8; "External Document No."; Code[20])
        {
            Caption = 'External Document No.';
        }
        field(9; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
            TableRelation = "BET FN Identification Card";
        }
        field(10; "Realized Gross Sales Amount"; Decimal)
        {
            Caption = 'Realized Gross Sales Amount';
        }
        field(11; "Bonus Code"; Code[10])
        {
            Caption = 'Bonus Code';
            TableRelation = "BET FN Sales Bonus";
        }
        field(12; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(13; Amount; Decimal)
        {
            Caption = 'Amount';
        }
        field(14; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            Editable = false;
        }
        field(15; "Value Entry No."; Integer)
        {
            Caption = 'Value Entry No.';
        }
        field(17; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
        }
        field(18; Quantity; Decimal)
        {
            Caption = 'Quantity';
        }
        field(19; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Finished';
            OptionMembers = Open,Finished;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
            Clustered = true;
        }
        key(Key2; "Salespers./Purch. Code", "Location Code", "Posting Date")
        {
        }
    }

    fieldgroups
    {
    }
}

