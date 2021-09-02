/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407863 "BET FN Item Ledger Entry Ext" extends "Item Ledger Entry"
{

    // FN [sales-bonus][intercompany], [consignment], LDIFF
    // 
    // 
    // BEDAV USC 14.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 10.03.16 new fields 5232680..5232681 LiefDiff
    // BEDAV DAN 21.10.16 #731 Flowfield 5079316 Realized Gross Sales Amount angepasst Verweis auf Wertposten statt VK-Lagerwertposten
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // BEDAV TJ 08.02.17 new field 5232682
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna NL 24.08.2018 Erweiterung um Felder von BE-POS
    // beterna CLI 09.12.2018 - Feld 5707 "Product Group Code" - Property ObsoleteState von Removed auf Pending gesetzt um Fehlermeldung zu unterdrücken
    // beterna TK 19.06.2019 #Performance #7318 SQL Index "Order Type,Order No.,Order Line No.,Entry Type,Prod. Order Comp. Line No.Quantity" aktiviert
    // beterna KWE 20.08.2019 - VerifyOnInventory() FN-Code in COD5407845 ausgelagert

    fields
    {
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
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
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(5079225; "BET FN Vendor Item No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(5079226; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5079231; "BET FN Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            TableRelation = "BET FN Sales Zone";
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season  Code';
            TableRelation = "BET FN Season";
        }
        field(5079257; "BET FN Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            Editable = false;
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
        }
        field(5079270; "BET FN Source Supplier Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Supplier Code';
            TableRelation = Vendor;
        }
        field(5079271; "BET FN Source Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(5079272; "BET FN Source Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079273; "BET FN Source Purchase Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Purchase Date';
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(5079282; "BET FN Campaign Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign Code';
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
        field(5079316; "BET FN Realized Gs Sales Amt"; Decimal)
        {
            CalcFormula = - Sum("Value Entry"."BET FN Realized Gs Sales Amt" WHERE("Item Ledger Entry No." = FIELD("Entry No.")));
            Caption = 'Realized Gross Sales Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079336; "BET FN Cash Register No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cash Register No.';
        }
        field(5079344; "BET FN Consignment Done"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Consignment Done';
        }
        field(5079345; "BET FN Consignment Invoice Qty"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Consign. Invoice Qty.';
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion imension 7 Code';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            TableRelation = "BET FN Fashion Dimension 10".Code;
        }
        field(5079361; "BET FN General Prod Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";
        }
        field(5079362; "BET FN Equation Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Equation Location Code';
            TableRelation = Location;
        }
        field(5079363; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(5079365; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (L.';
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = if ("Entry Type" = CONST(Purchase)) "BET FN Order Type".Code WHERE(Type = CONST(Purchase))
            else
            if ("Entry Type" = CONST(Sale)) "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(5079371; "BET FN Salesperson Purchr Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salespers./Purch. Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079373; "BET FN Sale Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Saletime';
        }
        field(5079374; "BET FN Inventory Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Posting Group';
            TableRelation = "Inventory Posting Group";
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079383; "BET FN Valuation Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuation Price';

        }
        field(5079384; "BET FN Sales Stock Value"; Decimal)
        {
            CalcFormula = Sum("BET FN Stock Value Entry"."Sales Stock Value" WHERE("Item Ledger Entry No." = FIELD("Entry No.")));
            Caption = 'Sales Stock Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079385; "BET FN Contact No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Contact No.';
        }
        #region [intercompany]
        field(5232661; "BET FN Is Intercompany Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is IC Sale';
        }
        #endregion [intercompany]
        #region FN LDIFF
        field(5232680; "BET FN Origin Purchase Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin Order No.';
        }
        field(5232681; "BET FN Receipt Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Receipt Correction';
        }
        #endregion FN LDIFF
        #region [intercompany-posting]
        field(5232682; "BET FN Is Innercompany Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Innercompany Posting';
        }
        #endregion [iontercompany-posting]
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
    }

    keys
    {
        // Fashion Keys:  Source Type,Source No.,Entry Type,Item No.,Variant Code,Posting Date,Positive
        //                Item No.,Variant Code
        //                Item No.,Open,Positive
        //                Entry Type,Location Code,Restocking Proposal Done
        // Alte FN-Keys:
        //     key(Key1; "Entry No.")
        // {
        //     Clustered = true;
        //     MaintainSIFTIndex = false;
        // }
        // key(Key2; "Item No.")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = "Invoiced Quantity", Quantity;
        // }
        // key(Key3; "Item No.", "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key4; "Item No.", "Entry Type", "Variant Code", "Drop Shipment", "Location Code", "Posting Date")
        // {
        //     SumIndexFields = Quantity, "Invoiced Quantity";
        // }
        // key(Key5; "Source Type", "Source No.", "Item No.", "Variant Code", "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = Quantity;
        // }
        // key(Key6; "Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = Quantity, "Remaining Quantity";
        // }
        // key(Key7; "Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date", "Expiration Date", "Lot No.", "Serial No.")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = Quantity, "Remaining Quantity";
        // }
        // key(Key8; "Country/Region Code", "Entry Type", "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key9; "Document No.", "Document Type", "Document Line No.")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key10; "Item No.", "Entry Type", "Variant Code", "Drop Shipment", "Global Dimension 1 Code", "Global Dimension 2 Code", "Location Code", "Posting Date")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = Quantity, "Invoiced Quantity";
        // }
        // key(Key11; "Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = Quantity;
        // }
        // key(Key12; "Order Type", "Order No.", "Order Line No.", "Entry Type", "Prod. Order Comp. Line No.")
        // {
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = Quantity;
        // }
        // key(Key13; "Item No.", "Applied Entry to Adjust")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key14; "Item No.", Positive, "Location Code", "Variant Code")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key15; "Entry Type", Nonstock, "Item No.", "Posting Date")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        // }
        // key(Key16; "Item No.", "Location Code", Open, "Variant Code", "Unit of Measure Code", "Lot No.", "Serial No.")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     SumIndexFields = "Remaining Quantity";
        // }
        // key(Key17; "Item No.", Open, "Variant Code", Positive, "Expiration Date", "Lot No.", "Serial No.")
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key18; "Item No.", Open, "Variant Code", Positive, "Lot No.", "Serial No.")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        // }
        // key(Key19; "Item No.", Open, "Variant Code", "Location Code", "Item Tracking", "Lot No.", "Serial No.")
        // {
        //     Enabled = false;
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = "Remaining Quantity";
        // }
        // key(Key20; "Lot No.")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key21; "Serial No.")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key22; "Source Type", "Source No.", "Entry Type", "Item No.", "Variant Code", "Posting Date", Positive)
        // {
        //     MaintainSIFTIndex = false;
        //     MaintainSQLIndex = false;
        //     SumIndexFields = Quantity;
        // }
        // key(Key23; "Item No.", "Variant Code")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key24; "Item No.", Open, Positive)
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key25; "Entry Type", "Location Code", "Restocking Proposal Done")
        // {
        // }
        // Fashion Keys:  Source Type,Source No.,Entry Type,Item No.,Variant Code,Posting Date,Positive
        //                Item No.,Variant Code
        //                Item No.,Open,Positive
        //                Entry Type,Location Code,Restocking Proposal Done
    }
}
