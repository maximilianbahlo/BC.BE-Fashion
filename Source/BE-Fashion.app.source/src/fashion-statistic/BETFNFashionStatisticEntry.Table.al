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
    DrillDownPageID = "BET FN Fashion Statistic Entrs";
    LookupPageID = "BET FN Fashion Statistic Entrs";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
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
            TableRelation = "BET FN Season";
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
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(9; "Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            Description = 'BEDAV ASH 130722';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(10; "Location Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Group';
            TableRelation = "BET FN Location Group";
        }
        field(11; "Country Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country Code';
            TableRelation = "Country/Region";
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
        field(50; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Description = 'PK';
        }
        field(51; "Entry Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Posten Herkunft';
            Description = 'BEDAV ASH 151230';
            OptionCaption = ' ,Historical,Value Entry,Stock Value Entry';
            OptionMembers = " ",historical,valueentry,stockvalue;
        }
        field(52; Company; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Company';
            Description = 'BEDAV ASH 151230';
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
            TableRelation = Customer;
        }
        field(111; Agent; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent';
            TableRelation = "BET FN Agent";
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
        field(1001; "S Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Quantity';
            Description = 'Umsatz';
        }
        field(1002; "S Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Cost Amount';
            Description = 'Umsatz';
        }
        field(1003; "S Inventory Value Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Inventory Value Sales (LCY)';
            Description = 'Umsatz';
        }
        field(1004; "S Realized Gross Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Realized Gross Sales Amount';
            Description = 'Umsatz';
        }
        field(1005; "S Discount Amount Gross"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Discount Amount Gross (LCY)';
            Description = 'Umsatz';
        }
        field(1006; "S Discount Amount Gross S."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Discount Amount Gross (LCY)';
            DecimalPlaces = 2 : 2;
            Description = 'Umsatz';
        }
        field(1007; "S Realized GSP Reduction"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Realized GSPR-Amount';
            Description = 'Umsatz';
        }
        field(1008; "S Change in GS-Prices"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Change in GS-Prices';
            Description = 'Umsatz';
        }
        field(1009; "S Real. Net Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'S Real. Net Sales Amount';
            Description = 'Umsatz';
        }
        field(1010; "S Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Rabattbetrag VK Netto';
            Description = 'Umsatz';
        }
        field(2001; "P Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'P Quantity';
            Description = 'Einkauf';
        }
        field(2002; "P Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'P Cost Amount';
            Description = 'Einkauf';
        }
        field(2003; "P Inventory Value Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'P Inventory Value Sales (LCY)';
            Description = 'Einkauf';
        }
        field(3001; "A Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'A Quantity';
            Description = 'Zugang/Abgang';
        }
        field(3002; "A Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'A Cost Amount';
            Description = 'Zugang/Abgang';
        }
        field(3003; "A Inventory Value Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'A Inventory Value Sales (LCY)';
            Description = 'Zugang/Abgang';
        }
        field(4001; "T Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'T Quantity';
            Description = 'Umlagerung';
        }
        field(4002; "T Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'T Cost Amount';
            Description = 'Umlagerung';
        }
        field(4003; "T Inventory Value Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'T Inventory Value Sales (LCY)';
            Description = 'Umlagerung';
        }
        field(5001; "I Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'I Quantity';
            Description = 'Bestand';
        }
        field(5002; "I Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'I Cost Amount';
            Description = 'Bestand';
        }
        field(5003; "I Inventory Value Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'I Inventory Value Sales (LCY)';
            Description = 'Bestand';
        }
        field(6001; "D Inventory Value Sales"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'D Inventory Value Sales (LCY)';
            Description = 'Bruttopreisabschrift';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Posting Date", "Location Code", Season, "Item Category Code", "Vendor No.", Brand, "Item No.", "Size Run", Size)
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount";
        }
        key(Key3; "Location Code", Season, "Item Category Code", "Posting Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "Posting Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key5; Season, "Location Code", "Main Waregroup", "Item Category Code", "Posting Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales";
        }
        key(Key6; "Location Code", "Main Waregroup", Brand, "Posting Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales";
        }
        key(Key7; Division, "Main Waregroup", "Item Category Code", "Location Code", Brand, Season, "Posting Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "A Quantity", "A Cost Amount", "A Inventory Value Sales", "S Change in GS-Prices";
        }
        key(Key8; "Location Code", "Item Category Code", "Vendor No.", Brand, "Posting Date")
        {
            MaintainSIFTIndex = false;
        }
        key(Key9; "Item No.", "Item Category Code", "Posting Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales", "S Change in GS-Prices";
        }
        key(Key10; "Location Code", "Country Code", "Location Group", "Posting Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales", "S Change in GS-Prices";
        }
        key(Key11; "Item Category Code", "Price Range", "Main Waregroup", "Posting Date")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "S Quantity", "S Cost Amount", "S Realized Gross Sales Amount", "S Discount Amount Gross", "I Quantity", "I Cost Amount", "P Quantity", "P Cost Amount", "P Inventory Value Sales", "I Inventory Value Sales", "S Inventory Value Sales", "D Inventory Value Sales", "S Change in GS-Prices";
        }
    }

    fieldgroups
    {
    }
}

