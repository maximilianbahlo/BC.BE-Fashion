/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
table 5079317 "BET FN Mob Storemanager Setup"
{
    DataClassification = CustomerContent;
    Caption = 'Mobile Storemanager Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; "Type of Sorting"; Enum "BET FN Type of Sorting")
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Location Sorting';
        }
        field(3; "Show Inventory"; Boolean)
        {
            Caption = 'Show Inventory';
            DataClassification = CustomerContent;
        }
        field(4; "Contact Statistic Source Type"; Enum "BET FN Cont Stat Source Type")
        {
            Caption = 'Contact Statistic Source Type';
            DataClassification = CustomerContent;
        }
        field(5; "Show Setup"; Boolean)
        {
            Caption = 'Show Setup Tile';
            DataClassification = CustomerContent;
        }
        field(10; "Allow Pr. Ship. Lbl Pb./Rest."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Print Shipping Label Pullback/Restacking';
        }
        field(11; "Price Mgt Compl Date Formula"; DateFormula)
        {
            Caption = 'Price Mgt Completed Date Formula';
            DataClassification = CustomerContent;
            InitValue = '-30D';
        }
        field(12; "Pull Backs Compl Date Formula"; DateFormula)
        {
            Caption = 'Pull Backs Completed Date Formula';
            DataClassification = CustomerContent;
            InitValue = '-30D';
        }
        field(13; "Restacking Compl Date Formula"; DateFormula)
        {
            Caption = 'Restacking Completed Date Formula';
            DataClassification = CustomerContent;
            InitValue = '-30D';
        }
        field(14; "Default Label Type"; Code[10])
        {
            Caption = 'Default Label Type';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Label Type";
        }
        field(15; "Show Warehouse Receipt tiles"; Boolean)
        {
            Caption = 'Show Warehouse Receipt tiles';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(16; "Show Transfer Order tiles"; Boolean)
        {
            Caption = 'Show Transfer Order tiles';
            DataClassification = CustomerContent;
            InitValue = false;
        }
        field(17; "Show Scan Check WR tiles"; Boolean)
        {
            Caption = 'Show Scan Check (Warehouse Receipt) tiles';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(18; "Show Scan Check TO tiles"; Boolean)
        {
            Caption = 'Show Scan Check (Transfer Order) tiles';
            DataClassification = CustomerContent;
            InitValue = false;
        }
        field(20; "Rejected Items Date Formula"; DateFormula)
        {
            Caption = 'Rejected Items Date Formula';
            DataClassification = CustomerContent;
            InitValue = '-30D';
        }

    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}