/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
table 5079317 "BET FN Mob Storemanager Setup"
{
    DataClassification = CustomerContent;
    Caption = 'Mobile Storemanager Setup';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        field(2; "Type of Sorting"; Enum "BET FN Type of Sorting")
        {
            Caption = 'Type of Location Sorting';
            ToolTip = 'Specifies how locations will be sorted in the inventory matrix.';
        }
        field(3; "Show Inventory"; Boolean)
        {
            Caption = 'Show Inventory';
            ObsoleteState = Removed;
            ObsoleteReason = '#26677 Removed - field will be reomved in future updates';
            ObsoleteTag = '22.2';
            ToolTip = 'Show Inventory';
        }
        field(4; "Contact Statistic Source Type"; Enum "BET FN Cont Stat Source Type")
        {
            Caption = 'Contact Statistic Source Type';
            ToolTip = 'Specifies if the contact statistic factbox calculation is based on customers or contacts.';
        }
        field(5; "Show Setup"; Boolean)
        {
            Caption = 'Show Setup Tile';
            ToolTip = 'Specifies if the setup tile will be shown in the role center.';
        }
        field(10; "Allow Pr. Ship. Lbl Pb./Rest."; Boolean)
        {
            Caption = 'Allow Print Shipping Label Pullback/Restacking';
            ToolTip = 'Specifies the value of the Allow Print Shipping Label Pullback/Restacking field.';
        }
        field(14; "Default Label Type"; Code[10])
        {
            Caption = 'Default Label Type';
            TableRelation = "BET FN Label Type";
            ToolTip = 'Specifies the label type that is used for label print jobs created via the store manager.';
        }
        #region Completed Date Formula
        field(11; "Price Mgt Compl Date Formula"; DateFormula)
        {
            Caption = 'Price Mgt Completed Date Formula';
            InitValue = '-30D';
            ToolTip = 'Specifies the Price Mgt Completed Date Formula to control the visibility of the records inside the cue in the store manager role center.';
        }
        field(12; "Pull Backs Compl Date Formula"; DateFormula)
        {
            Caption = 'Pull Backs Completed Date Formula';
            InitValue = '-30D';
            ToolTip = 'Specifies the Pull Backs Completed Date Formula  to control the visibility of the cue in the store manager role center.';
        }
        field(13; "Restacking Compl Date Formula"; DateFormula)
        {
            Caption = 'Restacking Completed Date Formula';
            InitValue = '-30D';
            ToolTip = 'Specifies the Restacking Completed Date Formula  to control the visibility of the records inside the cue in the store manager role center.';
        }
        field(6; "ItemRequest Compl Date Formula"; DateFormula)
        {
            Caption = 'Item Request Completed Date Formula';
            ToolTip = 'This is the formula that will be used to calculate the date for the Item Request tile. It specifies the number of days in the past that the tile will show data for.';
            InitValue = '-30D';
        }
        field(20; "Rejected Items Date Formula"; DateFormula)
        {
            Caption = 'Rejected Items Date Formula';
            InitValue = '-30D';
            ToolTip = 'Specifies the Rejected Items Date Formula to control the visibility of the records inside the cue in the store manager role center.';
        }
        #endregion Completed Date Formula

        #region RC Visiblities
        field(15; "Show Warehouse Receipt tiles"; Boolean)
        {
            Caption = 'Show Warehouse Receipt tiles';
            InitValue = true;
            ToolTip = 'Specifies if Warehouse Receipt tiles will be shown in the Role Center.';
        }
        field(16; "Show Transfer Order tiles"; Boolean)
        {
            Caption = 'Show Transfer Order tiles';
            InitValue = false;
            ToolTip = 'Specifies if Transfer Order tiles will be shown in the Role Center.';
        }
        field(17; "Show Scan Check WR tiles"; Boolean)
        {
            Caption = 'Show Scan Check (Warehouse Receipt) tiles';
            InitValue = true;
            ToolTip = 'Specifies if Scan Check (Warehouse Receipt) tiles will be shown in the Role Center.';
        }
        field(18; "Show Scan Check TO tiles"; Boolean)
        {
            Caption = 'Show Scan Check (Transfer Order) tiles';
            InitValue = false;
            ToolTip = 'Specifies if Scan Check (Transfer Order) tiles will be shown in the Role Center.';
        }
        field(21; "Show Item Request tiles"; Boolean)
        {
            Caption = 'Show Item Request tiles';
            InitValue = true;
            ToolTip = 'Specifies if Item Request tiles will be shown in the Role Center.';
        }
        field(22; "Show Restacking tiles"; Boolean)
        {
            Caption = 'Show Restacking tiles';
            InitValue = true;
            ToolTip = 'Specifies if Restacking tiles will be shown in the Role Center.';
        }
        field(23; "Show Pull Back tiles"; Boolean)
        {
            Caption = 'Show Pull Back tiles';
            InitValue = true;
            ToolTip = 'Specifies if Pull Back tiles will be shown in the Role Center.';
        }
        field(24; "Show Price Mgt tiles"; Boolean)
        {
            Caption = 'Show Price Mgt tiles';
            InitValue = true;
            ToolTip = 'Specifies if Price Mgt tiles will be shown in the Role Center.';
        }
        field(28; "Show Print Jobs tiles"; Boolean)
        {
            Caption = 'Show Print Jobs tiles';
            InitValue = true;
            ToolTip = 'Specifies if Print Jobs tiles will be shown in the Role Center.';
        }
        field(33; "Show Multi-Channel tiles"; Boolean)
        {
            Caption = 'Show Multi-Channel tiles';
            InitValue = true;
            ToolTip = 'Specifies if Multi-Channel tiles will be shown in the Role Center.';
        }
        field(25; "Show Contact Actions"; Boolean)
        {
            Caption = 'Show Contact Actions';
            InitValue = true;
            ToolTip = 'Specifies if Contact Actions will be shown in the Role Center.';
        }
        field(26; "Show Document Actions"; Boolean)
        {
            Caption = 'Show Document Actions';
            InitValue = true;
            ToolTip = 'Specifies if Document Actions will be shown in the Role Center.';
        }
        field(27; "Show Item Actions"; Boolean)
        {
            Caption = 'Show Item Actions';
            InitValue = true;
            ToolTip = 'Specifies if Item Actions will be shown in the Role Center.';
        }
        field(34; "Show Multi-Channel Actions"; Boolean)
        {
            Caption = 'Show Multi-Channel Actions';
            InitValue = true;
            ToolTip = 'Specifies if Multi-Channel Actions will be shown in the Role Center.';
        }
        #endregion RC Visiblities

        #region Job Queues
        field(29; "Delete Old and Empty Docs"; Boolean)
        {
            Caption = 'Delete Old and Empty Docs';
            InitValue = false;
            ToolTip = 'Specifies if you want to activate the job queue to delete old documents with empty lines.';
        }
        field(30; "Delete Old Docs Date Formula"; DateFormula)
        {
            Caption = 'Delete Old Docs Date Formula';
            InitValue = '-30D';
            ToolTip = 'Specifies a date formula that calculates from when old documents without lines should be deleted. This is only used to clean up unused documents.';
        }
        field(31; "Go To Job Queue"; Text[250])
        {
            Caption = 'Go To Job Queue';
            ToolTip = 'This field is a drilldown to find your way to the job queue to specify it further.';
        }
        #endregion Job Queues
        field(32; "Price Notif. auto complete"; Boolean)
        {
            Caption = 'Auto Complete Price Notification';
            ToolTip = 'Specifies if a Price Notifications should automaticlly marked as "complete" after an Label Print Jobs was printed.';
        }
        field(35; "Auto Warehouse Receipt"; Boolean)
        {
            Caption = 'Auto Warehouse Receipt';
            ToolTip = 'Specifies if a Warehouse Receipt should be created automatically after a Transfer Order is shipped.';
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