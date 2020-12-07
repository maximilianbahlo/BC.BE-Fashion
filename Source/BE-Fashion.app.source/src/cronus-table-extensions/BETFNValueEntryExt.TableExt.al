/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079438 "BET FN Value Entry Ext" extends "Value Entry"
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
    // Fashion Bonus, IC, KONSI, PREV
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV USC 30.03.16 TableRelations ergänzt (#599)
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // BEDAV TJ 08.02.17 new field 5407703
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 28.02.2018 #1074 Code10 => Code20 bei Item Category Code
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna NL 24.08.2018 Erweiterung um Felder von BE-POS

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

    fields
    {
        field(5053250; "BET FN POS Process No"; Integer)
        {

            Caption = 'POS Process No.';
            DataClassification = CustomerContent;
            Description = 'BEPOS NL 180824';
        }
        field(5053251; "BET FN Receipt No"; Integer)
        {

            Caption = 'Receipt No.';
            DataClassification = CustomerContent;
            Description = 'BEPOS NL 180824';
        }
        field(5053252; "BET FN Receipt Line No"; Integer)
        {

            Caption = 'Receipt Line No.';
            DataClassification = CustomerContent;
            Description = 'BEPOS NL 180824';
        }
        field(5079201; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN, beterna USC 28.02.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Total";
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(5079225; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            Description = 'FN Fashion Code20 -> Code35';
        }
        field(5079226; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'FN';
            TableRelation = Vendor;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079231; "BET FN Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            Description = 'FN';
            TableRelation = "BET FN Sales Zone";
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079257; "BET FN Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            Description = 'FN';
            TableRelation = "BET FN Brand";
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(5079282; "BET FN Campaign No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign No.';
            Description = 'FN';
            TableRelation = Campaign;
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Price (LCY)';
            Description = 'FN';
        }
        field(5079311; "BET FN Physical Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory';
            Description = 'FN';
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Price (L.';
            Description = 'FN';
        }
        field(5079336; "BET FN Cash Register No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cash Register No.';
            Description = 'FN';
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 10".Code;
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN';
            TableRelation = "BET FN Agent";
        }
        field(5079363; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079365; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (L.';
            Description = 'FN';
        }
        field(5079366; "BET FN Realized Gs Sales Amt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Amount';
            Description = 'FN';
        }
        field(5079367; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            Description = 'FN';
            TableRelation = IF ("Item Ledger Entry Type" = CONST(Purchase)) "BET FN Order Type".Code WHERE(Type = CONST(Purchase))
            ELSE
            IF ("Item Ledger Entry Type" = CONST(Sale)) "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(5079368; "BET FN Discount Amount Gs LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';
            Description = 'FN';
        }
        field(5079369; "BET FN Serial No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Serial No.';
            Description = 'FN';
        }
        field(5079370; "BET FN Lot No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot No.';
            Description = 'FN';
        }
        field(5079371; "BET FN Sale Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Saletime';
            Description = 'FN';
        }
        field(5079372; "BET FN Equation Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Equation Location Code';
            Description = 'FN';
            TableRelation = Location;
        }
        field(5079376; "BET FN Salesperson Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Salesperson Sale';
            Description = 'FN';
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            Description = 'FN';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079385; "BET FN Cost Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount (LCY)';
            Description = 'FN';
        }
        field(5079386; "BET FN Fashion Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            Description = 'FN';
        }
        field(5079387; "BET FN Real Net Sales Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'To Real. Net Sales Am. (LCY)';
            Description = 'FN';
        }
        field(5079388; "BET FN Gross Sales Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Amount (LCY)';
            Description = 'FN';
        }
        field(5079389; "BET FN Cost Amount Change LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Amount Change (LCY)';
            Description = 'FN';
        }
        field(5079390; "BET FN Shipment Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Posted';
            Description = 'FN';
        }
        field(5079440; "BET FN Sales Report Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Report Created';
            Description = 'FN';
        }
        field(5079441; "BET FN Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Price';
            Description = 'FN';
        }
        field(5079442; "BET FN Contact No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
            Description = 'FN Bonus';
            TableRelation = Contact;
        }
        field(5232661; "BET FN Is Intercompany Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is IC Sale';
            Description = 'FN IC';
        }
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407701; "BET FN VAT Bus Posting Gr Pr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Gr. (Price)';
            Description = 'FN KONSI BEDAV CZ 12.02.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(5407702; "BET FN VAT Prod Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Prod. Posting Group';
            Description = 'FN KONSI BEDAV CZ 12.02.16, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Product Posting Group";
        }
        field(5407703; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
            Description = 'FN BEDAV TJ 08.02.17';
        }
    }
}
