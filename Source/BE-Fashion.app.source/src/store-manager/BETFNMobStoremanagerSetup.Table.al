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
            ObsoleteState = Pending;
            ObsoleteReason = '#26677 Pending - field will be reomved in future updates';
            ObsoleteTag = '22.2';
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
        field(14; "Default Label Type"; Code[10])
        {
            Caption = 'Default Label Type';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Label Type";
        }
        #region Completed Date Formula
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
        field(20; "Rejected Items Date Formula"; DateFormula)
        {
            Caption = 'Rejected Items Date Formula';
            DataClassification = CustomerContent;
            InitValue = '-30D';
        }
        #endregion Completed Date Formula

        #region RC Visiblities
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
        field(21; "Show Item Request tiles"; Boolean)
        {
            Caption = 'Show Item Request tiles';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(22; "Show Restacking tiles"; Boolean)
        {
            Caption = 'Show Restacking tiles';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(23; "Show Pull Back tiles"; Boolean)
        {
            Caption = 'Show Pull Back tiles';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(24; "Show Price Mgt tiles"; Boolean)
        {
            Caption = 'Show Price Mgt tiles';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(28; "Show Print Jobs tiles"; Boolean)
        {
            Caption = 'Show Print Jobs tiles';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(33; "Show Multi-Channel tiles"; Boolean)
        {
            Caption = 'Show Multi-Channel tiles';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(25; "Show Contact Actions"; Boolean)
        {
            Caption = 'Show Contact Actions';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(26; "Show Document Actions"; Boolean)
        {
            Caption = 'Show Document Actions';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(27; "Show Item Actions"; Boolean)
        {
            Caption = 'Show Item Actions';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(34; "Show Multi-Channel Actions"; Boolean)
        {
            Caption = 'Show Multi-Channel Actions';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        #endregion RC Visiblities

        #region Job Queues
        field(29; "Delete Old and Empty Docs"; Boolean)
        {
            Caption = 'Delete Old and Empty Docs';
            DataClassification = CustomerContent;
            InitValue = false;
        }
        field(30; "Delete Old Docs Date Formula"; DateFormula)
        {
            Caption = 'Delete Old Docs Date Formula';
            DataClassification = CustomerContent;
            InitValue = '-30D';
        }
        field(31; "Go To Job Queue"; Text[250])
        {
            Caption = 'Go To Job Queue';
            DataClassification = CustomerContent;
        }
        #endregion Job Queues
        field(32; "Price Notif. auto complete"; Boolean)
        {
            Caption = 'Price Notif. auto complete';
            DataClassification = CustomerContent;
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