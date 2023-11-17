/// <summary>
/// [fashion-statistic]
/// Modules: 
/// </summary>
#pragma warning disable AL0432
table 5138632 "BET FN Fashion Statistic Entry"
{
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Fashion Statistic Entries';
    DrillDownPageId = "BET FN Fashion Statistic Entrs";
    LookupPageId = "BET FN Fashion Statistic Entrs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(4; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
        }
        field(6; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
        }
        field(8; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(9; "Season Type"; Option)
        {
            Caption = 'Season Type';
            Description = 'BEDAV ASH 130722';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(10; "Location Group"; Code[10])
        {
            Caption = 'Location Group';
            TableRelation = "BET FN Location Group";
        }
        field(11; "Country Code"; Code[10])
        {
            Caption = 'Country Code';
            TableRelation = "Country/Region";
        }
        field(22; "Price Range"; Code[10])
        {
            Caption = 'Price Range';
            TableRelation = "BET FN Sizes Assigned";
        }
        field(24; "Fashion Grade"; Code[10])
        {
            Caption = 'Fashion Grade';
        }
        field(50; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Description = 'PK';
        }
        field(51; "Entry Source Type"; Option)
        {
            Caption = 'Posten Herkunft';
            Description = 'BEDAV ASH 151230';
            OptionCaption = ' ,Historical,Value Entry,Stock Value Entry';
            OptionMembers = " ",historical,valueentry,stockvalue;
        }
        field(52; Company; Text[30])
        {
            Caption = 'Company';
            Description = 'BEDAV ASH 151230';
        }
        field(101; Division; Code[10])
        {
            Caption = 'Division';
            TableRelation = "BET FN Division";
        }
        field(102; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup';
            TableRelation = "BET FN Main Waregroup";
        }
        field(103; Brand; Text[30])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(110; Customer; Code[20])
        {
            Caption = 'Customer';
            TableRelation = Customer;
        }
        field(111; Agent; Code[20])
        {
            Caption = 'Agent';
            TableRelation = "BET FN Agent";
        }
        field(201; FDim1; Code[20])
        {
        }
        field(202; FDim2; Code[20])
        {
        }
        field(203; FDim3; Code[20])
        {
        }
        field(204; FDim4; Code[20])
        {
        }
        field(205; FDim5; Code[20])
        {
        }
        field(206; FDim6; Code[20])
        {
        }
        field(207; FDim7; Code[20])
        {
        }
        field(208; FDim8; Code[20])
        {
        }
        field(209; FDim9; Code[20])
        {
        }
        field(210; FDim10; Code[20])
        {
        }
        field(1001; "S Quantity"; Decimal)
        {
            Caption = 'S Quantity';
            Description = 'Umsatz';
        }
        field(1002; "S Cost Amount"; Decimal)
        {
            Caption = 'S Cost Amount';
            Description = 'Umsatz';
        }
        field(1003; "S Inventory Value Sales"; Decimal)
        {
            Caption = 'S Inventory Value Sales (LCY)';
            Description = 'Umsatz';
        }
        field(1004; "S Realized Gross Sales Amount"; Decimal)
        {
            Caption = 'S Realized Gross Sales Amount';
            Description = 'Umsatz';
        }
        field(1005; "S Discount Amount Gross"; Decimal)
        {
            Caption = 'S Discount Amount Gross (LCY)';
            Description = 'Umsatz';
        }
        field(1006; "S Discount Amount Gross S."; Decimal)
        {
            Caption = 'S Discount Amount Gross (LCY)';
            DecimalPlaces = 2 : 2;
            Description = 'Umsatz';
        }
        field(1007; "S Realized GSP Reduction"; Decimal)
        {
            Caption = 'S Realized GSPR-Amount';
            Description = 'Umsatz';
        }
        field(1008; "S Change in GS-Prices"; Decimal)
        {
            Caption = 'S Change in GS-Prices';
            Description = 'Umsatz';
        }
        field(1009; "S Real. Net Sales Amount"; Decimal)
        {
            Caption = 'S Real. Net Sales Amount';
            Description = 'Umsatz';
        }
        field(1010; "S Discount Amount"; Decimal)
        {
            Caption = 'Rabattbetrag VK Netto';
            Description = 'Umsatz';
        }
        field(2001; "P Quantity"; Decimal)
        {
            Caption = 'P Quantity';
            Description = 'Einkauf';
        }
        field(2002; "P Cost Amount"; Decimal)
        {
            Caption = 'P Cost Amount';
            Description = 'Einkauf';
        }
        field(2003; "P Inventory Value Sales"; Decimal)
        {
            Caption = 'P Inventory Value Sales (LCY)';
            Description = 'Einkauf';
        }
        field(3001; "A Quantity"; Decimal)
        {
            Caption = 'A Quantity';
            Description = 'Zugang/Abgang';
        }
        field(3002; "A Cost Amount"; Decimal)
        {
            Caption = 'A Cost Amount';
            Description = 'Zugang/Abgang';
        }
        field(3003; "A Inventory Value Sales"; Decimal)
        {
            Caption = 'A Inventory Value Sales (LCY)';
            Description = 'Zugang/Abgang';
        }
        field(4001; "T Quantity"; Decimal)
        {
            Caption = 'T Quantity';
            Description = 'Umlagerung';
        }
        field(4002; "T Cost Amount"; Decimal)
        {
            Caption = 'T Cost Amount';
            Description = 'Umlagerung';
        }
        field(4003; "T Inventory Value Sales"; Decimal)
        {
            Caption = 'T Inventory Value Sales (LCY)';
            Description = 'Umlagerung';
        }
        field(5001; "I Quantity"; Decimal)
        {
            Caption = 'I Quantity';
            Description = 'Bestand';
        }
        field(5002; "I Cost Amount"; Decimal)
        {
            Caption = 'I Cost Amount';
            Description = 'Bestand';
        }
        field(5003; "I Inventory Value Sales"; Decimal)
        {
            Caption = 'I Inventory Value Sales (LCY)';
            Description = 'Bestand';
        }
        field(6001; "D Inventory Value Sales"; Decimal)
        {
            Caption = 'D Inventory Value Sales (LCY)';
            Description = 'Bruttopreisabschrift';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Posting Date", "Location Code", Season, "Item Category Code", "Vendor No.", Brand, "Item No.", "Size Run", Size)
        {
            MaintainSiftIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount";
        }
        key(Key3; "Location Code", Season, "Item Category Code", "Posting Date")
        {
            MaintainSiftIndex = false;
        }
        key(Key4; "Posting Date")
        {
            MaintainSiftIndex = false;
        }
        key(Key5; Season, "Location Code", "Main Waregroup", "Item Category Code", "Posting Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales";
        }
        key(Key6; "Location Code", "Main Waregroup", Brand, "Posting Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales";
        }
        key(Key7; Division, "Main Waregroup", "Item Category Code", "Location Code", Brand, Season, "Posting Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "A Quantity", "A Cost Amount", "A Inventory Value Sales", "S Change in GS-Prices";
        }
        key(Key8; "Location Code", "Item Category Code", "Vendor No.", Brand, "Posting Date")
        {
            MaintainSiftIndex = false;
        }
        key(Key9; "Item No.", "Item Category Code", "Posting Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales", "S Change in GS-Prices";
        }
        key(Key10; "Location Code", "Country Code", "Location Group", "Posting Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales", "S Change in GS-Prices";
        }
        key(Key11; "Item Category Code", "Price Range", "Main Waregroup", "Posting Date")
        {
            MaintainSiftIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales", "S Change in GS-Prices";
        }
    }

    fieldgroups
    {
    }
}

