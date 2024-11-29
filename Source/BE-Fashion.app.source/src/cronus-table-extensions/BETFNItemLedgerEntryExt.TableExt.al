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
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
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
            Caption = 'Order Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Order Season.';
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
            Caption = 'Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
        }
        field(5079316; "BET FN Realized Gs Sales Amt"; Decimal)
        {
            CalcFormula = - sum("Value Entry"."BET FN Realized Gs Sales Amt" where("Item Ledger Entry No." = field("Entry No.")));
            Caption = 'Realized Gross Sales Amount';
            Editable = false;
            FieldClass = FlowField;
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
        field(5079365; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (L.';
        }
        field(5079367; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = if ("Entry Type" = const(Purchase)) "BET FN Order Type".Code where(Type = const(Purchase))
            else
            if ("Entry Type" = const(Sale)) "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(5079371; "BET FN Salesperson Purchr Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Salespers./Purch. Code';
            TableRelation = "Salesperson/Purchaser";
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
            CalcFormula = sum("BET FN Stock Value Entry"."Sales Stock Value" where("Item Ledger Entry No." = field("Entry No.")));
            Caption = 'Sales Stock Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Sales Stock Value.';
        }
        field(5232640; "BET FN Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Source No."));
        }
        field(5079200; "BET FN Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            TableRelation = Item."No. 2" where("No." = field("Item No."));
            ObsoleteState = Pending;
            ObsoleteReason = '#30811';
            ObsoleteTag = '23.5';
        }
        field(5079201; "BET FN Vendor Item No."; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
            TableRelation = Item."Vendor Item No." where("No." = field("Item No."));
            ObsoleteState = Pending;
            ObsoleteReason = '#30811';
            ObsoleteTag = '23.5';
        }
        #region [intercompany]
        field(5232661; "BET FN Is Intercompany Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is IC Sale';
            ToolTip = 'Specifies whether the items on the line have been shipped directly to the customer.';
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
            ToolTip = 'Specifies whether the items on the line have been shipped directly to the customer.';
        }
        #endregion [iontercompany-posting]
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
    }

    keys
    {

        key("BET FN Key22"; "Source Type", "Source No.", "Entry Type", "Item No.", "Variant Code", "Posting Date", Positive)
        {
            MaintainSqlIndex = false;
            SumIndexFields = Quantity;
        }
        key("BET FN Key23"; "Item No.", "Variant Code")
        {

        }
        key("BET FN Key24"; "Item No.", Open, Positive)
        {
        }

    }
}
