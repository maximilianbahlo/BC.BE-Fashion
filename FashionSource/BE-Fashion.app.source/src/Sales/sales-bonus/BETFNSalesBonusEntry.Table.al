/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
table 5079349 "BET FN Sales Bonus Entry"
{

    Caption = 'Sales Bonus Entry';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Sales Bonus Entries";
    DrillDownPageId = "BET FN Sales Bonus Entries";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Line No"; Integer)
        {
            Caption = 'Line No';
            ToolTip = 'Specifies the Line No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(6; "Salespers./Purch. Code"; Code[20])
        {
            Caption = 'Salespers./Purch. Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Salespers./Purch. Code.';
        }
        field(7; "User ID"; Code[50])
        {
            Caption = 'User ID';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the User ID.';
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(8; "External Document No."; Code[20])
        {
            Caption = 'External Document No.';
            ToolTip = 'Specifies the External Document No.';
        }
        field(9; "Serial No."; Code[20])
        {
            Caption = 'Serial No.';
            TableRelation = "BET FN Identification Card";
            ToolTip = 'Specifies the Serial No.';
        }
        field(10; "Realized Gross Sales Amount"; Decimal)
        {
            Caption = 'Realized Gross Sales Amount';
            ToolTip = 'Specifies the Realized Gross Sales Amount.';
        }
        field(11; "Bonus Code"; Code[10])
        {
            Caption = 'Bonus Code';
            TableRelation = "BET FN Sales Bonus";
            ToolTip = 'Specifies the Bonus Code.';
        }
        field(12; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(13; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the Amount.';
        }
        field(14; "Item Ledger Entry No."; Integer)
        {
            Caption = 'Item Ledger Entry No.';
            Editable = false;
            ToolTip = 'Specifies the Item Ledger Entry No.';
        }
        field(15; "Value Entry No."; Integer)
        {
            Caption = 'Value Entry No.';
            ToolTip = 'Specifies the Value Entry No.';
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

