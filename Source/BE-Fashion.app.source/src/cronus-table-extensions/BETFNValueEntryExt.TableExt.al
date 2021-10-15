/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079438 "BET FN Value Entry Ext" extends "Value Entry"
{

    // 
    // [sales-bonus], [intercompany], [consignment], PREV
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV USC 30.03.16 TableRelations ergänzt (#599)
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // BEDAV TJ 08.02.17 new field 5407703
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 28.02.2018 #1074 Code10 => Code20 bei Item Category Code
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna NL 24.08.2018 Erweiterung um Felder von BE-POS

    fields
    {
        field(5079201; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079282; "BET FN Campaign No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign No.';
            TableRelation = Campaign;
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
        }
        field(5079311; "BET FN Physical Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory';
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Price (L.';
        }
        field(5079365; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (L.';
        }
        field(5079366; "BET FN Realized Gs Sales Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Amount';
        }
        field(5079368; "BET FN Discount Amount Gs LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';
        }
        field(5079369; "BET FN Serial No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Serial No.';
        }
        field(5079370; "BET FN Lot No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot No.';
        }
        field(5079372; "BET FN Equation Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Equation Location Code';
            TableRelation = Location;
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079385; "BET FN Cost Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount (LCY)';
        }
        field(5079386; "BET FN Fashion Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
        }
        field(5079387; "BET FN Real Net Sales Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'To Real. Net Sales Am. (LCY)';
        }
        field(5079388; "BET FN Gross Sales Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Amount (LCY)';
        }
        field(5079389; "BET FN Cost Amount Change LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount Change (LCY)';
        }
        field(5079390; "BET FN Shipment Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Posted';
        }
        field(5079440; "BET FN Sales Report Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Report Created';
        }
        field(5079441; "BET FN Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Price';
        }
        field(5079442; "BET FN Contact No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            Description = 'FN Bonus';
            TableRelation = Contact;
        }
        #region [intercompany]
        field(5232661; "BET FN Is Intercompany Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is IC Sale';
        }
        #endregion [intercompany]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407701; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            TableRelation = "VAT Business Posting Group";
        }
        field(5407702; "BET FN VAT Prod Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
        }
        #endregion [consignment]
        #region [inncercompany-posting]
        field(5407703; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
        }
        #endregion [inncercompany-posting]
    }

    keys
    {
        // Fashion Keys:  Item No.,Variant Code,Colour,Size Run,Size,Item Ledger Entry Type,Location Code,Entry Type,Phys. Inventory,Drop Shipment,Item Category Code,Posting Date  => Item
        //                Location Code,Item Category Code,Vendor No.,Season,Item Ledger Entry Type,Entry Type,Posting Date,Phys. Inventory  => Locationcode
        //                Source Type,Source No.,Item Ledger Entry Type,Item No.,Posting Date  => Kontakte
        //                Location Code,Item Category Code,Brand,Item Ledger Entry Type,Entry Type,Phys. Inventory,Source Type,Source No.,Purchase Type,Posting Date  => Statistik
        //                Item Ledger Entry Type,Sales Report Created,Expected Cost,Adjustment,Vendor No.,Location Code  => EDI Salesreport
        //                Lot No.,Serial No.,Location Code,Item Ledger Entry Type,Posting Date  => IDNR-Karte
        //                Item No.,Location Code,Item Ledger Entry Type,Colour,Season,Posting Date  => Preisverwaltung
        //                Item No.,Colour,Location Code,Item Ledger Entry Type,Posting Date,Size Run,Size,Is IC Sale
        // Fashion diverse Schlüssel sind auf MaitainSQLIndex nein gestellt und können bei Bedarf aktiviert werden
        //
        // Alte Fashion Keys:
        // key(Key1; "Entry No.")
        // {
        //     Clustered = true;
        //     MaintainSIFTIndex = false;
        // }
        // key(Key2; "Item Ledger Entry No.", "Entry Type")
        // {
        //     SumIndexFields = "Invoiced Quantity", "Sales Amount (Expected)", "Sales Amount (Actual)", "Cost Amount (Expected)", "Cost Amount (Actual)", "Cost Amount (Non-Invtbl.)", "Cost Amount (Expected) (ACY)", "Cost Amount (Actual) (ACY)", "Cost Amount (Non-Invtbl.)(ACY)", "Purchase Amount (Actual)", "Purchase Amount (Expected)", "Discount Amount";
        // }
        // key(Key3; "Item Ledger Entry No.", "Document No.", "Document Line No.")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key4; "Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code")
        // {
        //     SumIndexFields = "Invoiced Quantity", "Sales Amount (Expected)", "Sales Amount (Actual)", "Cost Amount (Expected)", "Cost Amount (Actual)", "Cost Amount (Non-Invtbl.)", "Purchase Amount (Actual)", "Expected Cost Posted to G/L", "Cost Posted to G/L", "Item Ledger Entry Quantity", "Cost Amount (Expected) (ACY)", "Cost Amount (Actual) (ACY)";
        // }
        // key(Key5; "Item No.", "Posting Date", "Item Ledger Entry Type", "Entry Type", "Variance Type", "Item Charge No.", "Location Code", "Variant Code", "Global Dimension 1 Code", "Global Dimension 2 Code", "Source Type", "Source No.")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Invoiced Quantity", "Sales Amount (Expected)", "Sales Amount (Actual)", "Cost Amount (Expected)", "Cost Amount (Actual)", "Cost Amount (Non-Invtbl.)", "Purchase Amount (Actual)", "Expected Cost Posted to G/L", "Cost Posted to G/L", "Item Ledger Entry Quantity";
        // }
        // key(Key6; "Document No.")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key7; "Item No.", "Valuation Date", "Location Code", "Variant Code")
        // {
        //     SumIndexFields = "Cost Amount (Expected)", "Cost Amount (Actual)", "Cost Amount (Expected) (ACY)", "Cost Amount (Actual) (ACY)", "Item Ledger Entry Quantity";
        // }
        // key(Key8; "Source Type", "Source No.", "Item No.", "Posting Date", "Entry Type", Adjustment, "Item Ledger Entry Type")
        // {
        //     SumIndexFields = "Discount Amount", "Cost Amount (Non-Invtbl.)", "Cost Amount (Actual)", "Cost Amount (Expected)", "Sales Amount (Actual)", "Sales Amount (Expected)", "Invoiced Quantity";
        // }
        // key(Key9; "Item Charge No.", "Inventory Posting Group", "Item No.")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key10; "Capacity Ledger Entry No.", "Entry Type")
        // {
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Cost Amount (Actual)", "Cost Amount (Actual) (ACY)";
        // }
        // key(Key11; "Order Type", "Order No.", "Order Line No.")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key12; "Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Posting Date", "Entry Type", Adjustment)
        // {
        //     Enabled = false;
        //     SumIndexFields = "Discount Amount", "Cost Amount (Non-Invtbl.)", "Cost Amount (Actual)", "Cost Amount (Expected)", "Sales Amount (Actual)", "Sales Amount (Expected)", "Invoiced Quantity";
        // }
        // key(Key13; "Job No.", "Job Task No.", "Document No.")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key14; "Item Ledger Entry Type", "Posting Date", "Item No.", "Inventory Posting Group", "Dimension Set ID")
        // {
        //     SumIndexFields = "Invoiced Quantity", "Sales Amount (Actual)", "Purchase Amount (Actual)";
        // }
        // key(Key15; "Item No.", "Variant Code", Colour, "Size Run", Size, "Item Ledger Entry Type", "Location Code", "Entry Type", "Phys. Inventory", "Drop Shipment", "Item Category Code", "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Realized Gross Sales Amount", "Cost Amount (LCY)", "Discount Amount Gross (LCY)", "Discount Amount", "Item Ledger Entry Quantity", "Gross Sales Amount (LCY)", "Invoiced Quantity", "To Real. Net Sales Am. (LCY)", "Sales Amount (Actual)";
        // }
        // key(Key16; "Location Code", "Item Category Code", "Vendor No.", Season, "Item Ledger Entry Type", "Entry Type", "Posting Date", "Phys. Inventory")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Realized Gross Sales Amount", "Cost Amount (LCY)", "Discount Amount Gross (LCY)", "Sales Amount (Actual)", "Discount Amount", "Item Ledger Entry Quantity", "Gross Sales Amount (LCY)";
        // }
        // key(Key17; "Source Type", "Source No.", "Item Ledger Entry Type", "Item No.", "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Discount Amount", "Cost Amount (Non-Invtbl.)", "Sales Amount (Actual)", "Realized Gross Sales Amount";
        // }
        // key(Key18; "Location Code", "Item Category Code", Brand, "Item Ledger Entry Type", "Entry Type", "Phys. Inventory", "Source Type", "Source No.", "Purchase Type", "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Realized Gross Sales Amount", "Cost Amount (LCY)", "Discount Amount Gross (LCY)", "Discount Amount", "Item Ledger Entry Quantity", "Gross Sales Amount (LCY)", "Invoiced Quantity", "To Real. Net Sales Am. (LCY)", "Sales Amount (Actual)";
        // }
        // key(Key19; "Item Ledger Entry Type", "Sales Report Created", "Expected Cost", Adjustment, "Vendor No.", "Location Code")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key20; "Lot No.", "Serial No.", "Location Code", "Item Ledger Entry Type", "Posting Date")
        // {
        //     SumIndexFields = "Item Ledger Entry Quantity";
        // }
        // key(Key21; "Item No.", "Location Code", "Item Ledger Entry Type", Colour, Season, "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = "Item Ledger Entry Quantity";
        // }
        // key(Key22; "Item No.", Colour, "Location Code", "Item Ledger Entry Type", "Posting Date", "Size Run", Size, "Is IC Sale")
        // {
        //     SumIndexFields = "Item Ledger Entry Quantity";
        // }
        // key(Key23; "Item Ledger Entry No.", "Valuation Date")
        // {
        //     Enabled = false;
        // }
        // key(Key24; "Location Code", "Inventory Posting Group")
        // {
        // }
        // key(Key25; "Item Ledger Entry Type", "Order No.", "Valuation Date")
        // {
        // }
    }
}
