/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138633 "BET FN Purchase Statistic Ent"
{
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Purchase Statistic Entries';
    DrillDownPageID = "BET FN Fashion Statistic Entrs";
    LookupPageID = "BET FN Fashion Statistic Entrs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Description = 'PK';
        }
        field(2; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
        }
        field(4; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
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
            TableRelation = "BET FN Size Runs Total";
        }
        field(8; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(9; "Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            Description = 'BEDAV ASH 141103';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(10; "Location Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Group';
            TableRelation = "BET FN Location Group";
        }
        field(11; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
        }
        field(22; "Price Range"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Range';
            TableRelation = "BET FN Sizes Assigned";
        }
        field(24; "Fashion Grade"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Fashion Grade';
        }
        field(101; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Division';
            TableRelation = "BET FN Division";
        }
        field(102; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup';
            TableRelation = "BET FN Main Waregroup";
        }
        field(103; Brand; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(110; Customer; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer';
        }
        field(111; Agent; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent';
        }
        field(201; FDim1; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(202; FDim2; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(203; FDim3; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(204; FDim4; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(205; FDim5; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(206; FDim6; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(207; FDim7; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(208; FDim8; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(209; FDim9; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(210; FDim10; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(1001; "Outstanding Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Quantity';
            Description = 'Orders';
        }
        field(1002; "Outst. Gross Sales Amt. (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Cost Amount';
            Description = 'Orders';
        }
        field(1003; "Net Outstanding Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Inventory Value Sales (LCY)';
            Description = 'Orders';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Expected Receipt Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; Season, "Location Code", Division, "Main Waregroup", "Item Category Code", Brand, "Expected Receipt Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Outstanding Quantity", "Outst. Gross Sales Amt. (LCY)", "Net Outstanding Amount (LCY)";
        }
        key(Key4; Division, "Main Waregroup", "Item Category Code", "Location Code", Brand, "Expected Receipt Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Outstanding Quantity", "Outst. Gross Sales Amt. (LCY)", "Net Outstanding Amount (LCY)";
        }
        key(Key5; "Main Waregroup", "Location Code", Brand, "Expected Receipt Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key6; "Item Category Code", "Location Code", Brand, "Expected Receipt Date")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

