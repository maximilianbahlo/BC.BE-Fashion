/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
table 5407605 "BET FN In Season Item Trkg"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna FD 04.09.2018  - Merge JF/ML-Erweiterungen aus NAV2017
    //                        - DataPerCompany wieder aktiviert

    Caption = 'In-Season Item Tracking';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'beterna FD 04.09.18 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(5; "Is Branch"; Boolean)
        {
            Caption = 'Is Branch';
        }
        field(6; Year; Integer)
        {
            Caption = 'Year';
            MinValue = 0;
        }
        field(7; "Calendar Week"; Integer)
        {
            Caption = 'Calendar Week';
            MinValue = 1;
        }
        field(8; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(9; "To Date"; Date)
        {
            Caption = 'To Date';
        }
        field(10; "Inventory Modification"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Modification';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Sales Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(18; "Gross Sales Price (LCY)"; Decimal)
        {
            Caption = 'Gross Sales Price (LCY)';
        }
        field(19; "Purchase Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Purchase Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(20; "Pos. Adjmt. Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Pos. Adjmt. Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(21; "Neg. Adjmt. Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Neg. Adjmt. Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(23; "Swimming Goods"; Boolean)
        {
            Caption = 'Swimming Goods';
        }
        field(24; "Transfer Receipt Qty."; Decimal)
        {
            Caption = 'Transfer Receipt Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(25; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(26; "Sales Quantity (IC)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Quantity (IC)';
            DecimalPlaces = 0 : 5;
            Description = 'beterna FD 04.09.18';
        }
        field(27; "Company Name"; Text[30])
        {
            Caption = 'Company Name';
            Description = 'beterna FD 04.09.18';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Code", Year, "Calendar Week", "Location Code", "Company Name")
        {
            Clustered = true;
            MaintainSiftIndex = false;
            SumIndexFields = "Sales Quantity", "Inventory Modification", "Purchase Quantity", "Pos. Adjmt. Quantity", "Neg. Adjmt. Quantity", "Transfer Receipt Qty.";
        }
        key(Key2; "Item No.", "Colour Code", Year, "Calendar Week", "To Date", "Is Branch")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "Sales Quantity", "Sales Quantity (IC)", "Inventory Modification", "Purchase Quantity", "Pos. Adjmt. Quantity", "Neg. Adjmt. Quantity", "Transfer Receipt Qty.";
        }
        key(Key3; "Item No.", "Colour Code", "Location Code", "To Date")
        {
            MaintainSiftIndex = false;
            SqlIndex = "Location Code", "Item No.", "Colour Code", "To Date";
            SumIndexFields = "Sales Quantity", "Inventory Modification", "Purchase Quantity", "Pos. Adjmt. Quantity", "Neg. Adjmt. Quantity", "Transfer Receipt Qty.";
        }
        key(Key4; "Item Category Code", "Item No.", "Colour Code", Year, "Calendar Week", "To Date", "Is Branch")
        {
            MaintainSiftIndex = false;
            SqlIndex = "Item No.", "Item Category Code", "Colour Code", Year, "Calendar Week", "To Date", "Is Branch";
            SumIndexFields = "Sales Quantity", "Inventory Modification", "Purchase Quantity", "Pos. Adjmt. Quantity", "Neg. Adjmt. Quantity", "Transfer Receipt Qty.";
        }
        key(Key5; "Item Category Code", "Item No.", Year, "Calendar Week", "To Date", "Is Branch")
        {
            MaintainSiftIndex = false;
            SqlIndex = "Item No.", "Item Category Code", Year, "Calendar Week", "To Date", "Is Branch";
            SumIndexFields = "Sales Quantity", "Inventory Modification", "Purchase Quantity", "Pos. Adjmt. Quantity", "Neg. Adjmt. Quantity", "Transfer Receipt Qty.";
        }
        key(Key6; "Item Category Code", Year, "Calendar Week", "To Date", "Is Branch")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "Sales Quantity", "Inventory Modification", "Purchase Quantity", "Pos. Adjmt. Quantity", "Neg. Adjmt. Quantity", "Transfer Receipt Qty.";
        }
        key(Key7; "Item No.", "Colour Code", "To Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "Sales Quantity", "Inventory Modification", "Purchase Quantity", "Pos. Adjmt. Quantity", "Neg. Adjmt. Quantity", "Transfer Receipt Qty.";
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    begin
        Error('Umbenennen nicht erlaubt.');
    end;
}

