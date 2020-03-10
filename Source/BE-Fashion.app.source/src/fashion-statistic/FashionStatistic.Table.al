table 5079260 "Fashion Statistic"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // beterna USC 01.03.2018 #1074 Code10 => Code20 bei Item Category Code
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 09.12.2018 - Feld 9 ProdGrFT im Zuge Upgrade auf BC130 gelöscht, FlowFields angepasst

    Caption = 'Fashion Statistic';
    DataCaptionFields = "Primary Key";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; DateFT; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(3; ItemFT; Code[10])
        {
            Caption = 'Item Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
        field(4; ColourFT; Code[35])
        {
            Caption = 'Colour Filter';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD(ItemFT));
        }
        field(5; SizeRunFT; Code[20])
        {
            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "Size Runs Total";
        }
        field(6; SizeFT; Code[10])
        {
            Caption = 'Size Filter';
            FieldClass = FlowFilter;
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD(SizeRunFT));
        }
        field(7; LocFT; Code[10])
        {
            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(8; ItemCatFT; Code[20])
        {
            Caption = 'Item Category Filter';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
        }
        field(10; VendorFT; Code[20])
        {
            Caption = 'Vendor Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
        }
        field(11; SeasonFT; Code[10])
        {
            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = Season;
        }
        field(12; PriceFT; Decimal)
        {
            Caption = 'Price Filter';
            FieldClass = FlowFilter;
            TableRelation = "Price Class Ranges";
        }
        field(13; OrderSeasonFT; Code[10])
        {
            Caption = 'Order Season Filter';
            FieldClass = FlowFilter;
            TableRelation = Season;
        }
        field(14; PurchFT; Code[20])
        {
            Caption = 'Purchaser Filter';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            FieldClass = FlowFilter;
            TableRelation = "Salesperson/Purchaser";
        }
        field(15; SrcTypeFT; Option)
        {
            Caption = 'Source Type Filter';
            FieldClass = FlowFilter;
            OptionCaption = ' ,Customer,Vendor,Item,Contact';
            OptionMembers = " ",Customer,Vendor,Item,Contact;
        }
        field(16; SrcNoFT; Code[20])
        {
            Caption = 'Source No. Filter';
            FieldClass = FlowFilter;
            TableRelation = IF (SrcTypeFT = CONST(Customer)) Customer."No."
            ELSE
            IF (SrcTypeFT = CONST(Contact)) Contact."No."
            ELSE
            IF (SrcTypeFT = CONST(Vendor)) Vendor."No."
            ELSE
            IF (SrcTypeFT = CONST(Item)) Item."No.";

            trigger OnLookup()
            begin
                SourceFilter_G := GetFilter(SrcTypeFT);
                case GetFilter(SrcTypeFT) of
                    'Debitor':
                        begin
                            Customer_GT.Reset();
                            if Customer_GT.Find('-') then;
                            if Page.RunModal(0, Customer_GT) = Action::LookupOK then
                                SetRange(SrcNoFT, Customer_GT."No.");
                        end;
                    'Kreditor':
                        begin
                            Vendor_GT.Reset();
                            if Vendor_GT.Find('-') then;
                            if Page.RunModal(0, Vendor_GT) = Action::LookupOK then
                                SetRange(SrcNoFT, Vendor_GT."No.");
                        end;
                    'Artikel':
                        begin
                            Item_GT.Reset();
                            Item_GT.SetRange(Blocked, false);
                            if Item_GT.Find('-') then;
                            if Page.RunModal(0, Customer_GT) = Action::LookupOK then
                                SetRange(SrcNoFT, Item_GT."No.");
                        end;
                    'Kunde':
                        begin
                            Contact_GT.Reset();
                            if Contact_GT.Find('-') then;
                            if Page.RunModal(0, Contact_GT) = Action::LookupOK then
                                SetRange(SrcNoFT, Contact_GT."No.");
                        end;
                end;
            end;
        }
        field(17; CashFT; Code[10])
        {
            Caption = 'Cash Filter';
            FieldClass = FlowFilter;
        }
        field(18; ResourceFT; Code[10])
        {
            Caption = 'Resource Filter';
            FieldClass = FlowFilter;
            TableRelation = Resource;
        }
        field(19; InvPostGrFT; Code[20])
        {
            Caption = 'Inventory Posting Group Filter';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            FieldClass = FlowFilter;
            TableRelation = "Inventory Posting Group";
        }
        field(20; CurrencyFT; Code[10])
        {
            Caption = 'Currency Filter';
            FieldClass = FlowFilter;
            TableRelation = Currency;
        }
        field(21; PurchTypFT; Option)
        {
            Caption = 'Purchase Typ Filter';
            FieldClass = FlowFilter;
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(22; SalesZoneFT; Code[10])
        {
            Caption = 'Sales Zone Filter';
            FieldClass = FlowFilter;
            TableRelation = "Sales Zone";
        }
        field(23; DivisFT; Code[10])
        {
            Caption = 'Division Filter';
            FieldClass = FlowFilter;
            TableRelation = Division;
            ValidateTableRelation = false;
        }
        field(24; MainWGFT; Code[10])
        {
            Caption = 'Main Waregroup Filter';
            FieldClass = FlowFilter;
            TableRelation = "Main Waregroup";
            ValidateTableRelation = false;
        }
        field(25; BrandFT; Code[10])
        {
            Caption = 'Brand Filter';
            Description = 'USC 30.11.11 Text => Code';
            FieldClass = FlowFilter;
            TableRelation = Brand;
        }
        field(26; FDim1FT; Code[20])
        {
            CaptionClass = '12,1,4';
            Caption = 'Fashion Dimension 1 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 1";
        }
        field(27; FDim2FT; Code[20])
        {
            CaptionClass = '12,2,4';
            Caption = 'Fashion Dimension 2 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 2";
        }
        field(28; FDim3FT; Code[20])
        {
            CaptionClass = '12,3,4';
            Caption = 'Fashion Dimension 3 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 3";
        }
        field(29; FDim4FT; Code[20])
        {
            CaptionClass = '12,4,4';
            Caption = 'Fashion Dimension 4 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 4";
        }
        field(30; FDim5FT; Code[20])
        {
            CaptionClass = '12,5,4';
            Caption = 'Fashion Dimension 5 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 5";
        }
        field(31; FDim6FT; Code[20])
        {
            CaptionClass = '12,6,4';
            Caption = 'Fashion Dimension 6 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 6";
        }
        field(32; FDim7FT; Code[20])
        {
            CaptionClass = '12,7,4';
            Caption = 'Fashion Dimension 7 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 7";
        }
        field(33; FDim8FT; Code[20])
        {
            CaptionClass = '12,8,4';
            Caption = 'Fashion Dimension 8 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 8";
        }
        field(34; FDim9FT; Code[20])
        {
            CaptionClass = '12,9,4';
            Caption = 'Fashion Dimension 9 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 9";
        }
        field(35; FDim10FT; Code[20])
        {
            CaptionClass = '12,10,4';
            Caption = 'Fashion Dimension 10 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Fashion Dimension 10";
        }
        field(65; GDim1FT; Code[20])
        {
            CaptionClass = '1,3,1';
            Caption = 'Global Dimension 1 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(66; GDim2FT; Code[20])
        {
            CaptionClass = '1,3,2';
            Caption = 'Global Dimension 2 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(67; AgentFT; Code[20])
        {
            Caption = 'Agent Filter';
            FieldClass = FlowFilter;
            TableRelation = Agent;
        }
        field(68; OrderTypeFixFT; Option)
        {
            Caption = 'Order Type (fix) Filter';
            FieldClass = FlowFilter;
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(90; "Inventory Quantity"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Item Ledger Entry Quantity" WHERE("Location Code" = FIELD(LocFT),
                                                                                "Item No." = FIELD(ItemFT),
                                                                                "Posting Date" = FIELD(UPPERLIMIT(DateFT)),
                                                                                "Vendor No." = FIELD(VendorFT),
                                                                                "Item Category Code" = FIELD(ItemCatFT),
                                                                                FDim1 = FIELD(FDim1FT),
                                                                                FDim2 = FIELD(FDim2FT),
                                                                                FDim3 = FIELD(FDim3FT),
                                                                                FDim4 = FIELD(FDim4FT),
                                                                                FDim5 = FIELD(FDim5FT),
                                                                                FDim6 = FIELD(FDim6FT),
                                                                                FDim7 = FIELD(FDim7FT),
                                                                                FDim8 = FIELD(FDim8FT),
                                                                                FDim9 = FIELD(FDim9FT),
                                                                                FDim10 = FIELD(FDim10FT),
                                                                                "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                "Source Type" = FIELD(SrcTypeFT),
                                                                                "Source No." = FIELD(SrcNoFT),
                                                                                "Size Run" = FIELD(SizeRunFT),
                                                                                Size = FIELD(SizeFT),
                                                                                Colour = FIELD(ColourFT),
                                                                                Division = FIELD(DivisFT),
                                                                                "Main Waregroup" = FIELD(MainWGFT),
                                                                                Brand = FIELD(BrandFT),
                                                                                Season = FIELD(SeasonFT),
                                                                                "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(91; "Inventory Value (Cost)"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Cost Amount (LCY)" WHERE("Location Code" = FIELD(LocFT),
                                                                       "Item No." = FIELD(ItemFT),
                                                                       "Posting Date" = FIELD(UPPERLIMIT(DateFT)),
                                                                       "Vendor No." = FIELD(VendorFT),
                                                                       "Item Category Code" = FIELD(ItemCatFT),
                                                                       FDim1 = FIELD(FDim1FT),
                                                                       FDim2 = FIELD(FDim2FT),
                                                                       FDim3 = FIELD(FDim3FT),
                                                                       FDim4 = FIELD(FDim4FT),
                                                                       FDim5 = FIELD(FDim5FT),
                                                                       FDim6 = FIELD(FDim6FT),
                                                                       FDim7 = FIELD(FDim7FT),
                                                                       FDim8 = FIELD(FDim8FT),
                                                                       FDim9 = FIELD(FDim9FT),
                                                                       FDim10 = FIELD(FDim10FT),
                                                                       "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                       "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                       "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                       "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                       "Source Type" = FIELD(SrcTypeFT),
                                                                       "Source No." = FIELD(SrcNoFT),
                                                                       "Cash Register No." = FIELD(CashFT),
                                                                       "Size Run" = FIELD(SizeRunFT),
                                                                       Size = FIELD(SizeFT),
                                                                       Colour = FIELD(ColourFT),
                                                                       Division = FIELD(DivisFT),
                                                                       "Main Waregroup" = FIELD(MainWGFT),
                                                                       Brand = FIELD(BrandFT),
                                                                       Season = FIELD(SeasonFT),
                                                                       "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Inventory Value (Cost)';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(92; "Inventory Value Gross"; Decimal)
        {
            Caption = 'Inventory Value Gross';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(93; "GSPR Amount to-date"; Decimal)
        {
            Caption = 'GSPR Amount to-date';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(94; "Realized GSPR Amount (Sales)"; Decimal)
        {
            Caption = 'Realized GSPR Amount (Sales)';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(95; "Realized GSPR Amount to-date"; Decimal)
        {
            Caption = 'Realized GSPR Amount to-date';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(100; "Gross Sale Value incl. VAT"; Decimal)
        {
            CalcFormula = - Sum ("Value Entry"."Gross Sales Amount (LCY)" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                               "Location Code" = FIELD(LocFT),
                                                                               "Item No." = FIELD(ItemFT),
                                                                               "Posting Date" = FIELD(DateFT),
                                                                               "Vendor No." = FIELD(VendorFT),
                                                                               "Item Category Code" = FIELD(ItemCatFT),
                                                                               FDim1 = FIELD(FDim1FT),
                                                                               FDim2 = FIELD(FDim2FT),
                                                                               FDim3 = FIELD(FDim3FT),
                                                                               FDim4 = FIELD(FDim4FT),
                                                                               FDim5 = FIELD(FDim5FT),
                                                                               FDim6 = FIELD(FDim6FT),
                                                                               FDim7 = FIELD(FDim7FT),
                                                                               FDim8 = FIELD(FDim8FT),
                                                                               "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                               "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                               "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                               "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                               "Source Type" = FIELD(SrcTypeFT),
                                                                               "Source No." = FIELD(SrcNoFT),
                                                                               "Cash Register No." = FIELD(CashFT),
                                                                               "Size Run" = FIELD(SizeRunFT),
                                                                               Size = FIELD(SizeFT),
                                                                               Colour = FIELD(ColourFT),
                                                                               Division = FIELD(DivisFT),
                                                                               "Main Waregroup" = FIELD(MainWGFT),
                                                                               Brand = FIELD(BrandFT),
                                                                               "Sales Zone" = FIELD(SalesZoneFT),
                                                                               "Agent No." = FIELD(AgentFT),
                                                                               "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                               Season = FIELD(SeasonFT),
                                                                               "Order Season" = FIELD(OrderSeasonFT),
                                                                               "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Gross Sale Value incl. VAT';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Sale Quantity"; Decimal)
        {
            CalcFormula = - Sum ("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                                 "Location Code" = FIELD(LocFT),
                                                                                 "Item No." = FIELD(ItemFT),
                                                                                 "Posting Date" = FIELD(DateFT),
                                                                                 "Vendor No." = FIELD(VendorFT),
                                                                                 "Item Category Code" = FIELD(ItemCatFT),
                                                                                 FDim1 = FIELD(FDim1FT),
                                                                                 FDim2 = FIELD(FDim2FT),
                                                                                 FDim3 = FIELD(FDim3FT),
                                                                                 FDim4 = FIELD(FDim4FT),
                                                                                 FDim5 = FIELD(FDim5FT),
                                                                                 FDim6 = FIELD(FDim6FT),
                                                                                 FDim7 = FIELD(FDim7FT),
                                                                                 FDim8 = FIELD(FDim8FT),
                                                                                 FDim9 = FIELD(FDim9FT),
                                                                                 "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                 "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                 "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                 "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                 "Source Type" = FIELD(SrcTypeFT),
                                                                                 "Source No." = FIELD(SrcNoFT),
                                                                                 "Cash Register No." = FIELD(CashFT),
                                                                                 "Size Run" = FIELD(SizeRunFT),
                                                                                 Size = FIELD(SizeFT),
                                                                                 Colour = FIELD(ColourFT),
                                                                                 Division = FIELD(DivisFT),
                                                                                 "Main Waregroup" = FIELD(MainWGFT),
                                                                                 Brand = FIELD(BrandFT),
                                                                                 "Agent No." = FIELD(AgentFT),
                                                                                 "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                                 Season = FIELD(SeasonFT),
                                                                                 "Order Season" = FIELD(OrderSeasonFT),
                                                                                 "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Sale Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Sale Value (Cost)"; Decimal)
        {
            CalcFormula = - Sum ("Value Entry"."Cost Amount (LCY)" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                        "Location Code" = FIELD(LocFT),
                                                                        "Item No." = FIELD(ItemFT),
                                                                        "Posting Date" = FIELD(DateFT),
                                                                        "Vendor No." = FIELD(VendorFT),
                                                                        "Item Category Code" = FIELD(ItemCatFT),
                                                                        FDim1 = FIELD(FDim1FT),
                                                                        FDim2 = FIELD(FDim2FT),
                                                                        FDim3 = FIELD(FDim3FT),
                                                                        FDim4 = FIELD(FDim4FT),
                                                                        FDim5 = FIELD(FDim5FT),
                                                                        FDim6 = FIELD(FDim6FT),
                                                                        FDim7 = FIELD(FDim7FT),
                                                                        FDim8 = FIELD(FDim8FT),
                                                                        FDim9 = FIELD(FDim9FT),
                                                                        FDim10 = FIELD(FDim10FT),
                                                                        "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                        "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                        "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                        "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                        "Source Type" = FIELD(SrcTypeFT),
                                                                        "Source No." = FIELD(SrcNoFT),
                                                                        "Cash Register No." = FIELD(CashFT),
                                                                        "Size Run" = FIELD(SizeRunFT),
                                                                        Size = FIELD(SizeFT),
                                                                        Colour = FIELD(ColourFT),
                                                                        Division = FIELD(DivisFT),
                                                                        "Main Waregroup" = FIELD(MainWGFT),
                                                                        Brand = FIELD(BrandFT),
                                                                        "Agent No." = FIELD(AgentFT),
                                                                        "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                        Season = FIELD(SeasonFT),
                                                                        "Order Season" = FIELD(OrderSeasonFT),
                                                                        "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Sale Value (Cost)';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Sale Value incl. VAT"; Decimal)
        {
            CalcFormula = - Sum ("Value Entry"."Realized Gross Sales Amount" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                                  "Location Code" = FIELD(LocFT),
                                                                                  "Item No." = FIELD(ItemFT),
                                                                                  "Posting Date" = FIELD(DateFT),
                                                                                  "Vendor No." = FIELD(VendorFT),
                                                                                  "Item Category Code" = FIELD(ItemCatFT),
                                                                                  FDim1 = FIELD(FDim1FT),
                                                                                  FDim2 = FIELD(FDim2FT),
                                                                                  FDim3 = FIELD(FDim3FT),
                                                                                  FDim4 = FIELD(FDim4FT),
                                                                                  FDim5 = FIELD(FDim5FT),
                                                                                  FDim6 = FIELD(FDim6FT),
                                                                                  FDim7 = FIELD(FDim7FT),
                                                                                  FDim8 = FIELD(FDim8FT),
                                                                                  "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                  "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                  "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                  "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                  "Source Type" = FIELD(SrcTypeFT),
                                                                                  "Source No." = FIELD(SrcNoFT),
                                                                                  "Cash Register No." = FIELD(CashFT),
                                                                                  "Size Run" = FIELD(SizeRunFT),
                                                                                  Size = FIELD(SizeFT),
                                                                                  Colour = FIELD(ColourFT),
                                                                                  Division = FIELD(DivisFT),
                                                                                  "Main Waregroup" = FIELD(MainWGFT),
                                                                                  Brand = FIELD(BrandFT),
                                                                                  "Sales Zone" = FIELD(SalesZoneFT),
                                                                                  "Agent No." = FIELD(AgentFT),
                                                                                  "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                                  Season = FIELD(SeasonFT),
                                                                                  "Order Season" = FIELD(OrderSeasonFT),
                                                                                  "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Sale Value incl. VAT';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Purchase Quantity"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST(Purchase),
                                                                                "Location Code" = FIELD(LocFT),
                                                                                "Item No." = FIELD(ItemFT),
                                                                                "Posting Date" = FIELD(DateFT),
                                                                                "Vendor No." = FIELD(VendorFT),
                                                                                "Item Category Code" = FIELD(ItemCatFT),
                                                                                FDim1 = FIELD(FDim1FT),
                                                                                FDim2 = FIELD(FDim2FT),
                                                                                FDim3 = FIELD(FDim3FT),
                                                                                FDim4 = FIELD(FDim4FT),
                                                                                FDim5 = FIELD(FDim5FT),
                                                                                FDim6 = FIELD(FDim6FT),
                                                                                FDim7 = FIELD(FDim7FT),
                                                                                FDim8 = FIELD(FDim8FT),
                                                                                FDim9 = FIELD(FDim9FT),
                                                                                FDim10 = FIELD(FDim10FT),
                                                                                "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                "Source Type" = FIELD(SrcTypeFT),
                                                                                "Source No." = FIELD(SrcNoFT),
                                                                                "Size Run" = FIELD(SizeRunFT),
                                                                                Size = FIELD(SizeFT),
                                                                                Colour = FIELD(ColourFT),
                                                                                Division = FIELD(DivisFT),
                                                                                "Main Waregroup" = FIELD(MainWGFT),
                                                                                Brand = FIELD(BrandFT),
                                                                                Season = FIELD(SeasonFT),
                                                                                "Order Season" = FIELD(OrderSeasonFT),
                                                                                "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Purchase Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "Purchase Value (Cost)"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Cost Amount (LCY)" WHERE("Item Ledger Entry Type" = CONST(Purchase),
                                                                       "Location Code" = FIELD(LocFT),
                                                                       "Item No." = FIELD(ItemFT),
                                                                       "Posting Date" = FIELD(DateFT),
                                                                       "Vendor No." = FIELD(VendorFT),
                                                                       "Item Category Code" = FIELD(ItemCatFT),
                                                                       FDim1 = FIELD(FDim1FT),
                                                                       FDim2 = FIELD(FDim2FT),
                                                                       FDim3 = FIELD(FDim3FT),
                                                                       FDim4 = FIELD(FDim4FT),
                                                                       FDim5 = FIELD(FDim5FT),
                                                                       FDim6 = FIELD(FDim6FT),
                                                                       FDim7 = FIELD(FDim7FT),
                                                                       FDim8 = FIELD(FDim8FT),
                                                                       FDim9 = FIELD(FDim9FT),
                                                                       FDim10 = FIELD(FDim10FT),
                                                                       "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                       "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                       "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                       "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                       "Source Type" = FIELD(SrcTypeFT),
                                                                       "Source No." = FIELD(SrcNoFT),
                                                                       "Size Run" = FIELD(SizeRunFT),
                                                                       Size = FIELD(SizeFT),
                                                                       Colour = FIELD(ColourFT),
                                                                       Division = FIELD(DivisFT),
                                                                       "Main Waregroup" = FIELD(MainWGFT),
                                                                       Brand = FIELD(BrandFT),
                                                                       Season = FIELD(SeasonFT),
                                                                       "Order Season" = FIELD(OrderSeasonFT),
                                                                       "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Purchase Value (Cost)';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Purchase Value Net"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."To Real. Net Sales Am. (LCY)" WHERE("Item Ledger Entry Type" = CONST(Purchase),
                                                                                  "Location Code" = FIELD(LocFT),
                                                                                  "Item No." = FIELD(ItemFT),
                                                                                  "Posting Date" = FIELD(DateFT),
                                                                                  "Vendor No." = FIELD(VendorFT),
                                                                                  "Item Category Code" = FIELD(ItemCatFT),
                                                                                  FDim1 = FIELD(FDim1FT),
                                                                                  FDim2 = FIELD(FDim2FT),
                                                                                  FDim3 = FIELD(FDim3FT),
                                                                                  FDim4 = FIELD(FDim4FT),
                                                                                  FDim5 = FIELD(FDim5FT),
                                                                                  FDim6 = FIELD(FDim6FT),
                                                                                  FDim7 = FIELD(FDim7FT),
                                                                                  FDim8 = FIELD(FDim8FT),
                                                                                  FDim9 = FIELD(FDim9FT),
                                                                                  FDim10 = FIELD(FDim10FT),
                                                                                  "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                  "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                  "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                  "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                  "Source Type" = FIELD(SrcTypeFT),
                                                                                  "Source No." = FIELD(SrcNoFT),
                                                                                  "Size Run" = FIELD(SizeRunFT),
                                                                                  Size = FIELD(SizeFT),
                                                                                  Colour = FIELD(ColourFT),
                                                                                  Division = FIELD(DivisFT),
                                                                                  "Main Waregroup" = FIELD(MainWGFT),
                                                                                  Brand = FIELD(BrandFT),
                                                                                  Season = FIELD(SeasonFT),
                                                                                  "Order Season" = FIELD(OrderSeasonFT),
                                                                                  "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Purchase Value Net';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "Sales Inventory Value"; Decimal)
        {
            Caption = 'Sales Inventory Value';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(109; "Purchase Value Gross"; Decimal)
        {
            Caption = 'Purchase Value Gross';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
            FieldClass = FlowField;
        }
        field(110; Deducer; Decimal)
        {
            Caption = 'Deducer';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(112; "Sales Discount Amount"; Decimal)
        {
            CalcFormula = - Sum ("Value Entry"."Discount Amount" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                      "Location Code" = FIELD(LocFT),
                                                                      "Item No." = FIELD(ItemFT),
                                                                      "Posting Date" = FIELD(DateFT),
                                                                      "Vendor No." = FIELD(VendorFT),
                                                                      "Item Category Code" = FIELD(ItemCatFT),
                                                                      FDim1 = FIELD(FDim1FT),
                                                                      FDim2 = FIELD(FDim2FT),
                                                                      FDim3 = FIELD(FDim3FT),
                                                                      FDim4 = FIELD(FDim4FT),
                                                                      FDim5 = FIELD(FDim5FT),
                                                                      FDim6 = FIELD(FDim6FT),
                                                                      FDim7 = FIELD(FDim7FT),
                                                                      FDim8 = FIELD(FDim8FT),
                                                                      FDim9 = FIELD(FDim9FT),
                                                                      FDim10 = FIELD(FDim10FT),
                                                                      "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                      "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                      "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                      "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                      "Source Type" = FIELD(SrcTypeFT),
                                                                      "Source No." = FIELD(SrcNoFT),
                                                                      "Size Run" = FIELD(SizeRunFT),
                                                                      Size = FIELD(SizeFT),
                                                                      Colour = FIELD(ColourFT),
                                                                      Division = FIELD(DivisFT),
                                                                      "Main Waregroup" = FIELD(MainWGFT),
                                                                      Brand = FIELD(BrandFT),
                                                                      Season = FIELD(SeasonFT),
                                                                      "Order Season" = FIELD(OrderSeasonFT),
                                                                      "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Sales Discount Amount';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(113; "Outst. Qty. in Purch. Order"; Decimal)
        {
            CalcFormula = Sum ("Purchase Line"."Outstanding Qty. (Base)" WHERE("Document Type" = CONST(Order),
                                                                               Type = CONST(Item),
                                                                               "No." = FIELD(ItemFT),
                                                                               "Location Code" = FIELD(LocFT),
                                                                               "Expected Receipt Date" = FIELD(DateFT),
                                                                               "Item Category Code" = FIELD(ItemCatFT),
                                                                               "Buy-from Vendor No." = FIELD(VendorFT),
                                                                               "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                               "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                               Season = FIELD(SeasonFT),
                                                                               "Size Run" = FIELD(SizeRunFT),
                                                                               Size = FIELD(SizeFT),
                                                                               Colour = FIELD(ColourFT),
                                                                               "Purchaser Code" = FIELD(PurchFT),
                                                                               Division = FIELD(DivisFT),
                                                                               "Main Waregroup" = FIELD(MainWGFT),
                                                                               Brand = FIELD(BrandFT),
                                                                               "Unit Price (LCY)" = FIELD(PriceFT),
                                                                               "Currency Code" = FIELD(CurrencyFT),
                                                                               "Order Season" = FIELD(OrderSeasonFT),
                                                                               FDim1 = FIELD(FDim1FT),
                                                                               FDim2 = FIELD(FDim2FT),
                                                                               FDim3 = FIELD(FDim3FT),
                                                                               FDim4 = FIELD(FDim4FT),
                                                                               FDim5 = FIELD(FDim5FT),
                                                                               FDim6 = FIELD(FDim6FT),
                                                                               FDim7 = FIELD(FDim7FT),
                                                                               FDim8 = FIELD(FDim8FT),
                                                                               FDim9 = FIELD(FDim9FT),
                                                                               FDim10 = FIELD(FDim10FT),
                                                                               "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Outst. Qty. in Purch. Order';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(114; "Sale Res. (Quantity)"; Decimal)
        {
            CalcFormula = - Sum ("Res. Ledger Entry".Quantity WHERE("Entry Type" = CONST(Sale),
                                                                   "Posting Date" = FIELD(DateFT),
                                                                   "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                   "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                   "Resource No." = FIELD(ResourceFT)));
            Caption = 'Sale Res. (Quantity)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(115; "Sale Res. Net (LCY)"; Decimal)
        {
            CalcFormula = - Sum ("Res. Ledger Entry"."Total Price" WHERE("Entry Type" = CONST(Sale),
                                                                        "Posting Date" = FIELD(DateFT),
                                                                        "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                        "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                        "Resource No." = FIELD(ResourceFT)));
            Caption = 'Sale Res. Net (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(116; "Sale Res. (LCY)"; Decimal)
        {
            CalcFormula = - Sum ("Res. Ledger Entry"."Total Price Gross" WHERE("Entry Type" = CONST(Sale),
                                                                              "Resource No." = FIELD(ResourceFT),
                                                                              "Posting Date" = FIELD(DateFT),
                                                                              "Location Code" = FIELD(LocFT),
                                                                              "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                              "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                              "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                              "Cash Register No." = FIELD(CashFT)));
            Caption = 'Sale Res. (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(117; "Sale Value Net"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Sales Amount (Actual)" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                           "Location Code" = FIELD(LocFT),
                                                                           "Item No." = FIELD(ItemFT),
                                                                           "Posting Date" = FIELD(DateFT),
                                                                           "Vendor No." = FIELD(VendorFT),
                                                                           "Item Category Code" = FIELD(ItemCatFT),
                                                                           FDim1 = FIELD(FDim1FT),
                                                                           FDim2 = FIELD(FDim2FT),
                                                                           FDim3 = FIELD(FDim3FT),
                                                                           FDim4 = FIELD(FDim4FT),
                                                                           FDim5 = FIELD(FDim5FT),
                                                                           FDim6 = FIELD(FDim6FT),
                                                                           FDim7 = FIELD(FDim7FT),
                                                                           FDim8 = FIELD(FDim8FT),
                                                                           FDim9 = FIELD(FDim9FT),
                                                                           FDim10 = FIELD(FDim10FT),
                                                                           "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                           "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                           "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                           "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                           "Source Type" = FIELD(SrcTypeFT),
                                                                           "Source No." = FIELD(SrcNoFT),
                                                                           "Size Run" = FIELD(SizeRunFT),
                                                                           Size = FIELD(SizeFT),
                                                                           Colour = FIELD(ColourFT),
                                                                           Division = FIELD(DivisFT),
                                                                           "Main Waregroup" = FIELD(MainWGFT),
                                                                           Brand = FIELD(BrandFT),
                                                                           "Agent No." = FIELD(AgentFT),
                                                                           "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                           Season = FIELD(SeasonFT),
                                                                           "Order Season" = FIELD(OrderSeasonFT),
                                                                           "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Sale Value Net';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(118; "Outst. Amount. in Purch. Order"; Decimal)
        {
            CalcFormula = Sum ("Purchase Line"."Outstanding Amount (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                Type = CONST(Item),
                                                                                "No." = FIELD(ItemFT),
                                                                                "Location Code" = FIELD(LocFT),
                                                                                "Expected Receipt Date" = FIELD(DateFT),
                                                                                "Item Category Code" = FIELD(ItemCatFT),
                                                                                "Buy-from Vendor No." = FIELD(VendorFT),
                                                                                "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                                "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                                Season = FIELD(SeasonFT),
                                                                                "Size Run" = FIELD(SizeRunFT),
                                                                                Size = FIELD(SizeFT),
                                                                                Colour = FIELD(ColourFT),
                                                                                "Purchaser Code" = FIELD(PurchFT),
                                                                                Division = FIELD(DivisFT),
                                                                                "Main Waregroup" = FIELD(MainWGFT),
                                                                                Brand = FIELD(BrandFT),
                                                                                "Currency Code" = FIELD(CurrencyFT),
                                                                                "Order Season" = FIELD(OrderSeasonFT),
                                                                                FDim1 = FIELD(FDim1FT),
                                                                                FDim2 = FIELD(FDim2FT),
                                                                                FDim3 = FIELD(FDim3FT),
                                                                                FDim4 = FIELD(FDim4FT),
                                                                                FDim5 = FIELD(FDim5FT),
                                                                                FDim6 = FIELD(FDim6FT),
                                                                                FDim7 = FIELD(FDim7FT),
                                                                                FDim8 = FIELD(FDim8FT),
                                                                                FDim9 = FIELD(FDim9FT),
                                                                                FDim10 = FIELD(FDim10FT),
                                                                                "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Outst. Amount in Purch. Order (incl. VAT)';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(119; "Outst. Amount Net Purch. Order"; Decimal)
        {
            CalcFormula = Sum ("Purchase Line"."Net Outstanding Amount (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                    Type = CONST(Item),
                                                                                    "No." = FIELD(ItemFT),
                                                                                    "Location Code" = FIELD(LocFT),
                                                                                    "Expected Receipt Date" = FIELD(DateFT),
                                                                                    "Item Category Code" = FIELD(ItemCatFT),
                                                                                    "Buy-from Vendor No." = FIELD(VendorFT),
                                                                                    "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                                    "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                                    Season = FIELD(SeasonFT),
                                                                                    "Size Run" = FIELD(SizeRunFT),
                                                                                    Size = FIELD(SizeFT),
                                                                                    Colour = FIELD(ColourFT),
                                                                                    "Purchaser Code" = FIELD(PurchFT),
                                                                                    Division = FIELD(DivisFT),
                                                                                    "Main Waregroup" = FIELD(MainWGFT),
                                                                                    Brand = FIELD(BrandFT),
                                                                                    "Currency Code" = FIELD(CurrencyFT),
                                                                                    "Order Season" = FIELD(OrderSeasonFT),
                                                                                    FDim1 = FIELD(FDim1FT),
                                                                                    FDim2 = FIELD(FDim2FT),
                                                                                    FDim3 = FIELD(FDim3FT),
                                                                                    FDim4 = FIELD(FDim4FT),
                                                                                    FDim5 = FIELD(FDim5FT),
                                                                                    FDim6 = FIELD(FDim6FT),
                                                                                    FDim7 = FIELD(FDim7FT),
                                                                                    FDim8 = FIELD(FDim8FT),
                                                                                    FDim9 = FIELD(FDim9FT),
                                                                                    FDim10 = FIELD(FDim10FT),
                                                                                    "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Outst. Amount Net Purch. Order';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(120; "Pos Adjmt. Quantity"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST("Positive Adjmt."),
                                                                                "Location Code" = FIELD(LocFT),
                                                                                "Item No." = FIELD(ItemFT),
                                                                                "Posting Date" = FIELD(DateFT),
                                                                                "Vendor No." = FIELD(VendorFT),
                                                                                "Item Category Code" = FIELD(ItemCatFT),
                                                                                FDim1 = FIELD(FDim1FT),
                                                                                FDim2 = FIELD(FDim2FT),
                                                                                FDim3 = FIELD(FDim3FT),
                                                                                FDim4 = FIELD(FDim4FT),
                                                                                FDim5 = FIELD(FDim5FT),
                                                                                FDim6 = FIELD(FDim6FT),
                                                                                FDim7 = FIELD(FDim7FT),
                                                                                FDim8 = FIELD(FDim8FT),
                                                                                FDim9 = FIELD(FDim9FT),
                                                                                FDim10 = FIELD(FDim10FT),
                                                                                "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                "Source Type" = FIELD(SrcTypeFT),
                                                                                "Source No." = FIELD(SrcNoFT),
                                                                                "Size Run" = FIELD(SizeRunFT),
                                                                                Size = FIELD(SizeFT),
                                                                                Colour = FIELD(ColourFT),
                                                                                Division = FIELD(DivisFT),
                                                                                "Main Waregroup" = FIELD(MainWGFT),
                                                                                Brand = FIELD(BrandFT),
                                                                                "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Pos Adjmt. Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(121; "Pos Adjmt. Value (Cost)"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Cost Amount (LCY)" WHERE("Item Ledger Entry Type" = CONST("Positive Adjmt."),
                                                                       "Location Code" = FIELD(LocFT),
                                                                       "Item No." = FIELD(ItemFT),
                                                                       "Posting Date" = FIELD(DateFT),
                                                                       "Vendor No." = FIELD(VendorFT),
                                                                       "Item Category Code" = FIELD(ItemCatFT),
                                                                       FDim1 = FIELD(FDim1FT),
                                                                       FDim2 = FIELD(FDim2FT),
                                                                       FDim3 = FIELD(FDim3FT),
                                                                       FDim4 = FIELD(FDim4FT),
                                                                       FDim5 = FIELD(FDim5FT),
                                                                       FDim6 = FIELD(FDim6FT),
                                                                       FDim7 = FIELD(FDim7FT),
                                                                       FDim8 = FIELD(FDim8FT),
                                                                       FDim9 = FIELD(FDim9FT),
                                                                       FDim10 = FIELD(FDim10FT),
                                                                       "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                       "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                       "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                       "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                       "Source Type" = FIELD(SrcTypeFT),
                                                                       "Source No." = FIELD(SrcNoFT),
                                                                       "Size Run" = FIELD(SizeRunFT),
                                                                       Size = FIELD(SizeFT),
                                                                       Colour = FIELD(ColourFT),
                                                                       Division = FIELD(DivisFT),
                                                                       "Main Waregroup" = FIELD(MainWGFT),
                                                                       Brand = FIELD(BrandFT),
                                                                       "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Pos Adjmt. Value (Cost)';
            DecimalPlaces = 0 : 0;
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(122; "Pos Adjmt. Value"; Decimal)
        {
            Caption = 'Pos Adjmt. Value';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(123; "Neg Adjmt. Quantity"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST("Negative Adjmt."),
                                                                                "Location Code" = FIELD(LocFT),
                                                                                "Item No." = FIELD(ItemFT),
                                                                                "Posting Date" = FIELD(DateFT),
                                                                                "Vendor No." = FIELD(VendorFT),
                                                                                "Item Category Code" = FIELD(ItemCatFT),
                                                                                FDim1 = FIELD(FDim1FT),
                                                                                FDim2 = FIELD(FDim2FT),
                                                                                FDim3 = FIELD(FDim3FT),
                                                                                FDim4 = FIELD(FDim4FT),
                                                                                FDim5 = FIELD(FDim5FT),
                                                                                FDim6 = FIELD(FDim6FT),
                                                                                FDim7 = FIELD(FDim7FT),
                                                                                FDim8 = FIELD(FDim8FT),
                                                                                FDim9 = FIELD(FDim9FT),
                                                                                FDim10 = FIELD(FDim10FT),
                                                                                "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                "Source Type" = FIELD(SrcTypeFT),
                                                                                "Source No." = FIELD(SrcNoFT),
                                                                                "Size Run" = FIELD(SizeRunFT),
                                                                                Size = FIELD(SizeFT),
                                                                                Colour = FIELD(ColourFT),
                                                                                Division = FIELD(DivisFT),
                                                                                "Main Waregroup" = FIELD(MainWGFT),
                                                                                Brand = FIELD(BrandFT),
                                                                                "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Neg Adjmt. Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(124; "Neg Adjmt. Value (Cost)"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Cost Amount (LCY)" WHERE("Item Ledger Entry Type" = CONST("Negative Adjmt."),
                                                                       "Location Code" = FIELD(LocFT),
                                                                       "Item No." = FIELD(ItemFT),
                                                                       "Posting Date" = FIELD(DateFT),
                                                                       "Vendor No." = FIELD(VendorFT),
                                                                       "Item Category Code" = FIELD(ItemCatFT),
                                                                       FDim1 = FIELD(FDim1FT),
                                                                       FDim2 = FIELD(FDim2FT),
                                                                       FDim3 = FIELD(FDim3FT),
                                                                       FDim4 = FIELD(FDim4FT),
                                                                       FDim5 = FIELD(FDim5FT),
                                                                       FDim6 = FIELD(FDim6FT),
                                                                       FDim7 = FIELD(FDim7FT),
                                                                       FDim8 = FIELD(FDim8FT),
                                                                       FDim9 = FIELD(FDim9FT),
                                                                       FDim10 = FIELD(FDim10FT),
                                                                       "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                       "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                       "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                       "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                       "Source Type" = FIELD(SrcTypeFT),
                                                                       "Source No." = FIELD(SrcNoFT),
                                                                       "Size Run" = FIELD(SizeRunFT),
                                                                       Size = FIELD(SizeFT),
                                                                       Colour = FIELD(ColourFT),
                                                                       Division = FIELD(DivisFT),
                                                                       "Main Waregroup" = FIELD(MainWGFT),
                                                                       Brand = FIELD(BrandFT),
                                                                       "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Neg Adjmt. Value (Cost)';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(125; "Neg Adjmt. Value"; Decimal)
        {
            Caption = 'Neg Adjmt. Value';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(126; "Transfer Quantity"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = CONST(Transfer),
                                                                                "Location Code" = FIELD(LocFT),
                                                                                "Item No." = FIELD(ItemFT),
                                                                                "Posting Date" = FIELD(DateFT),
                                                                                "Vendor No." = FIELD(VendorFT),
                                                                                "Item Category Code" = FIELD(ItemCatFT),
                                                                                FDim1 = FIELD(FDim1FT),
                                                                                FDim2 = FIELD(FDim2FT),
                                                                                FDim3 = FIELD(FDim3FT),
                                                                                FDim4 = FIELD(FDim4FT),
                                                                                FDim5 = FIELD(FDim5FT),
                                                                                FDim6 = FIELD(FDim6FT),
                                                                                FDim7 = FIELD(FDim7FT),
                                                                                FDim8 = FIELD(FDim8FT),
                                                                                FDim9 = FIELD(FDim9FT),
                                                                                FDim10 = FIELD(FDim10FT),
                                                                                "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                "Source Type" = FIELD(SrcTypeFT),
                                                                                "Source No." = FIELD(SrcNoFT),
                                                                                "Size Run" = FIELD(SizeRunFT),
                                                                                Size = FIELD(SizeFT),
                                                                                Colour = FIELD(ColourFT),
                                                                                Division = FIELD(DivisFT),
                                                                                "Main Waregroup" = FIELD(MainWGFT),
                                                                                Brand = FIELD(BrandFT)));
            Caption = 'Transfer Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(127; "Transfer Adjmt. Value (Cost)"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Cost Amount (LCY)" WHERE("Item Ledger Entry Type" = CONST(Transfer),
                                                                       "Location Code" = FIELD(LocFT),
                                                                       "Item No." = FIELD(ItemFT),
                                                                       "Posting Date" = FIELD(DateFT),
                                                                       "Vendor No." = FIELD(VendorFT),
                                                                       "Item Category Code" = FIELD(ItemCatFT),
                                                                       FDim1 = FIELD(FDim1FT),
                                                                       FDim2 = FIELD(FDim2FT),
                                                                       FDim3 = FIELD(FDim3FT),
                                                                       FDim4 = FIELD(FDim4FT),
                                                                       FDim5 = FIELD(FDim5FT),
                                                                       FDim6 = FIELD(FDim6FT),
                                                                       FDim7 = FIELD(FDim7FT),
                                                                       FDim8 = FIELD(FDim8FT),
                                                                       FDim9 = FIELD(FDim9FT),
                                                                       FDim10 = FIELD(FDim10FT),
                                                                       "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                       "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                       "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                       "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                       "Source Type" = FIELD(SrcTypeFT),
                                                                       "Source No." = FIELD(SrcNoFT),
                                                                       "Size Run" = FIELD(SizeRunFT),
                                                                       Size = FIELD(SizeFT),
                                                                       Colour = FIELD(ColourFT),
                                                                       Division = FIELD(DivisFT),
                                                                       "Main Waregroup" = FIELD(MainWGFT),
                                                                       Brand = FIELD(BrandFT)));
            Caption = 'Transfer Value (Cost)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(128; "Transfer Adjmt. Value"; Decimal)
        {
            Caption = 'Transfer Adjmt. Value';
            Editable = false;
            Enabled = false;
        }
        field(130; "Outst.Amount(LCY)in SalesOrder"; Decimal)
        {
            CalcFormula = Sum ("Sales Line"."Outstanding Amount (LCY)" WHERE("Document Type" = CONST(Order),
                                                                             Type = CONST(Item),
                                                                             "No." = FIELD(ItemFT),
                                                                             "Location Code" = FIELD(LocFT),
                                                                             "Item Category Code" = FIELD(ItemCatFT),
                                                                             "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                             "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                             "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                             "Size Run" = FIELD(SizeRunFT),
                                                                             Size = FIELD(SizeFT),
                                                                             Colour = FIELD(ColourFT),
                                                                             Division = FIELD(DivisFT),
                                                                             "Main Waregroup" = FIELD(MainWGFT),
                                                                             Brand = FIELD(BrandFT),
                                                                             "Shipment Date" = FIELD(DateFT),
                                                                             "Agent No." = FIELD(AgentFT),
                                                                             "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                             Season = FIELD(SeasonFT),
                                                                             "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Outst. Amount (LCY) in Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(131; "Outst. Quantity in Sales Order"; Decimal)
        {
            CalcFormula = Sum ("Sales Line"."Outstanding Qty. (Base)" WHERE("Document Type" = CONST(Order),
                                                                            Type = CONST(Item),
                                                                            "No." = FIELD(ItemFT),
                                                                            "Location Code" = FIELD(LocFT),
                                                                            "Item Category Code" = FIELD(ItemCatFT),
                                                                            "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                            "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                            "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                            "Size Run" = FIELD(SizeRunFT),
                                                                            Size = FIELD(SizeFT),
                                                                            Colour = FIELD(ColourFT),
                                                                            Division = FIELD(DivisFT),
                                                                            "Main Waregroup" = FIELD(MainWGFT),
                                                                            Brand = FIELD(BrandFT),
                                                                            "Shipment Date" = FIELD(DateFT),
                                                                            "Agent No." = FIELD(AgentFT),
                                                                            "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                            Season = FIELD(SeasonFT),
                                                                            "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Outst. Amount in Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(132; "Outst. Quantity in Sales Invoi"; Decimal)
        {
            CalcFormula = Sum ("Sales Line"."Outstanding Qty. (Base)" WHERE("Document Type" = CONST(Invoice),
                                                                            Type = CONST(Item),
                                                                            "No." = FIELD(ItemFT),
                                                                            "Location Code" = FIELD(LocFT),
                                                                            "Item Category Code" = FIELD(ItemCatFT),
                                                                            "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                            "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                            "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                            "Size Run" = FIELD(SizeRunFT),
                                                                            Size = FIELD(SizeFT),
                                                                            Colour = FIELD(ColourFT),
                                                                            Division = FIELD(DivisFT),
                                                                            "Main Waregroup" = FIELD(MainWGFT),
                                                                            Brand = FIELD(BrandFT),
                                                                            "Shipment Date" = FIELD(DateFT),
                                                                            "Agent No." = FIELD(AgentFT),
                                                                            "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                            Season = FIELD(SeasonFT),
                                                                            "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Outst. Amount in Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(133; "New Sales Order (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Sales Line"."Amount (LCY)" WHERE("Document Type" = CONST(Order),
                                                                 Type = CONST(Item),
                                                                 "No." = FIELD(ItemFT),
                                                                 "Location Code" = FIELD(LocFT),
                                                                 "Item Category Code" = FIELD(ItemCatFT),
                                                                 "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                 "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                 "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                 "Size Run" = FIELD(SizeRunFT),
                                                                 Size = FIELD(SizeFT),
                                                                 Colour = FIELD(ColourFT),
                                                                 Division = FIELD(DivisFT),
                                                                 "Main Waregroup" = FIELD(MainWGFT),
                                                                 Brand = FIELD(BrandFT),
                                                                 "Order Date" = FIELD(DateFT),
                                                                 "Agent No." = FIELD(AgentFT),
                                                                 "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                 Season = FIELD(SeasonFT),
                                                                 "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'New Sales Order (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(134; "New Sales Order Quantity"; Decimal)
        {
            CalcFormula = Sum ("Sales Line".Quantity WHERE("Document Type" = CONST(Order),
                                                           Type = CONST(Item),
                                                           "No." = FIELD(ItemFT),
                                                           "Location Code" = FIELD(LocFT),
                                                           "Item Category Code" = FIELD(ItemCatFT),
                                                           "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                           "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                           "Sell-to Customer No." = FIELD(SrcNoFT),
                                                           "Size Run" = FIELD(SizeRunFT),
                                                           Size = FIELD(SizeFT),
                                                           Colour = FIELD(ColourFT),
                                                           Division = FIELD(DivisFT),
                                                           "Main Waregroup" = FIELD(MainWGFT),
                                                           Brand = FIELD(BrandFT),
                                                           "Order Date" = FIELD(DateFT),
                                                           "Agent No." = FIELD(AgentFT),
                                                           "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                           Season = FIELD(SeasonFT),
                                                           "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'New Sales Order Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(135; "Canceled Quantity Sales Order"; Decimal)
        {
            CalcFormula = Sum ("Sales Line"."Canceled Quantity" WHERE("Document Type" = CONST(Order),
                                                                      Type = CONST(Item),
                                                                      Canceled = FILTER(true),
                                                                      "No." = FIELD(ItemFT),
                                                                      "Location Code" = FIELD(LocFT),
                                                                      "Item Category Code" = FIELD(ItemCatFT),
                                                                      "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                      "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                      "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                      "Size Run" = FIELD(SizeRunFT),
                                                                      Size = FIELD(SizeFT),
                                                                      Colour = FIELD(ColourFT),
                                                                      Division = FIELD(DivisFT),
                                                                      "Main Waregroup" = FIELD(MainWGFT),
                                                                      Brand = FIELD(BrandFT),
                                                                      "Cancel Date" = FIELD(DateFT),
                                                                      "Agent No." = FIELD(AgentFT),
                                                                      "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                      Season = FIELD(SeasonFT),
                                                                      "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Outst. Amount in Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(136; "NetOutst.Am.(LCY)inSalesOrder"; Decimal)
        {
            CalcFormula = Sum ("Sales Line"."Net Outstanding Amount (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                 Type = CONST(Item),
                                                                                 "No." = FIELD(ItemFT),
                                                                                 "Location Code" = FIELD(LocFT),
                                                                                 "Item Category Code" = FIELD(ItemCatFT),
                                                                                 "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                                 "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                                 "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                                 "Size Run" = FIELD(SizeRunFT),
                                                                                 Size = FIELD(SizeFT),
                                                                                 Colour = FIELD(ColourFT),
                                                                                 Division = FIELD(DivisFT),
                                                                                 "Main Waregroup" = FIELD(MainWGFT),
                                                                                 Brand = FIELD(BrandFT),
                                                                                 "Shipment Date" = FIELD(DateFT),
                                                                                 "Agent No." = FIELD(AgentFT),
                                                                                 "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                                 Season = FIELD(SeasonFT),
                                                                                 "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Net Outstanding Amount (LCY) In Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(137; "NetOutst.Am.(LCY)inPurchOrder"; Decimal)
        {
            CalcFormula = Sum ("Purchase Line"."Net Outstanding Amount (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                    Type = CONST(Item),
                                                                                    "No." = FIELD(ItemFT),
                                                                                    "Location Code" = FIELD(LocFT),
                                                                                    "Expected Receipt Date" = FIELD(DateFT),
                                                                                    "Item Category Code" = FIELD(ItemCatFT),
                                                                                    "Buy-from Vendor No." = FIELD(VendorFT),
                                                                                    "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                                    "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                                    Season = FIELD(SeasonFT),
                                                                                    "Size Run" = FIELD(SizeRunFT),
                                                                                    Size = FIELD(SizeFT),
                                                                                    Colour = FIELD(ColourFT),
                                                                                    "Purchaser Code" = FIELD(PurchFT),
                                                                                    Division = FIELD(DivisFT),
                                                                                    "Main Waregroup" = FIELD(MainWGFT),
                                                                                    Brand = FIELD(BrandFT),
                                                                                    "Currency Code" = FIELD(CurrencyFT),
                                                                                    "Order Season" = FIELD(OrderSeasonFT),
                                                                                    FDim1 = FIELD(FDim1FT),
                                                                                    FDim2 = FIELD(FDim2FT),
                                                                                    FDim3 = FIELD(FDim3FT),
                                                                                    FDim4 = FIELD(FDim4FT),
                                                                                    FDim5 = FIELD(FDim5FT),
                                                                                    FDim6 = FIELD(FDim6FT),
                                                                                    FDim7 = FIELD(FDim7FT),
                                                                                    FDim8 = FIELD(FDim8FT),
                                                                                    FDim9 = FIELD(FDim9FT),
                                                                                    FDim10 = FIELD(FDim10FT),
                                                                                    "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Net Outstanding Amount (LCY) In Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(142; "Gross Discount"; Decimal)
        {
            CalcFormula = - Sum ("Value Entry"."Discount Amount Gross (LCY)" WHERE("Item Ledger Entry Type" = CONST(Sale),
                                                                                  "Location Code" = FIELD(LocFT),
                                                                                  "Item No." = FIELD(ItemFT),
                                                                                  "Posting Date" = FIELD(DateFT),
                                                                                  "Vendor No." = FIELD(VendorFT),
                                                                                  "Item Category Code" = FIELD(ItemCatFT),
                                                                                  FDim1 = FIELD(FDim1FT),
                                                                                  FDim2 = FIELD(FDim2FT),
                                                                                  FDim3 = FIELD(FDim3FT),
                                                                                  FDim4 = FIELD(FDim4FT),
                                                                                  FDim5 = FIELD(FDim5FT),
                                                                                  FDim6 = FIELD(FDim6FT),
                                                                                  FDim7 = FIELD(FDim7FT),
                                                                                  FDim8 = FIELD(FDim8FT),
                                                                                  FDim9 = FIELD(FDim9FT),
                                                                                  FDim10 = FIELD(FDim10FT),
                                                                                  "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                  "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                  "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                  "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                  "Source Type" = FIELD(SrcTypeFT),
                                                                                  "Source No." = FIELD(SrcNoFT),
                                                                                  "Cash Register No." = FIELD(CashFT),
                                                                                  "Size Run" = FIELD(SizeRunFT),
                                                                                  Size = FIELD(SizeFT),
                                                                                  Colour = FIELD(ColourFT),
                                                                                  Division = FIELD(DivisFT),
                                                                                  "Main Waregroup" = FIELD(MainWGFT),
                                                                                  Brand = FIELD(BrandFT),
                                                                                  Season = FIELD(SeasonFT),
                                                                                  "Order Season" = FIELD(OrderSeasonFT),
                                                                                  "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Gross Discount';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(144; "Due Amount Purch. Order (FCY)"; Decimal)
        {
            CalcFormula = Sum ("Purchase Line"."Amount Including VAT" WHERE("Document Type" = CONST(Order),
                                                                            Type = CONST(Item),
                                                                            "No." = FIELD(ItemFT),
                                                                            "Location Code" = FIELD(LocFT),
                                                                            "Due Date" = FIELD(DateFT),
                                                                            "Item Category Code" = FIELD(ItemCatFT),
                                                                            "Buy-from Vendor No." = FIELD(VendorFT),
                                                                            "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                            "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                            Season = FIELD(SeasonFT),
                                                                            "Size Run" = FIELD(SizeRunFT),
                                                                            Size = FIELD(SizeFT),
                                                                            Colour = FIELD(ColourFT),
                                                                            "Purchaser Code" = FIELD(PurchFT),
                                                                            Division = FIELD(DivisFT),
                                                                            "Main Waregroup" = FIELD(MainWGFT),
                                                                            Brand = FIELD(BrandFT),
                                                                            "Currency Code" = FIELD(CurrencyFT)));
            Caption = 'Due Amount in Purch. Order (incl. VAT, FCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(145; "Due Amount Purch. Order (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Purchase Line"."Outstanding Amount (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                Type = CONST(Item),
                                                                                "No." = FIELD(ItemFT),
                                                                                "Location Code" = FIELD(LocFT),
                                                                                "Due Date" = FIELD(DateFT),
                                                                                "Item Category Code" = FIELD(ItemCatFT),
                                                                                "Buy-from Vendor No." = FIELD(VendorFT),
                                                                                "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                                "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                                Season = FIELD(SeasonFT),
                                                                                "Size Run" = FIELD(SizeRunFT),
                                                                                Size = FIELD(SizeFT),
                                                                                Colour = FIELD(ColourFT),
                                                                                "Purchaser Code" = FIELD(PurchFT),
                                                                                Division = FIELD(DivisFT),
                                                                                "Main Waregroup" = FIELD(MainWGFT),
                                                                                Brand = FIELD(BrandFT),
                                                                                "Currency Code" = FIELD(CurrencyFT),
                                                                                Season = FIELD(SeasonFT),
                                                                                "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Due Amount in Purch. Order (incl. VAT, LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(146; "Out. Gross Am. in Purch. Order"; Decimal)
        {
            CalcFormula = Sum ("Purchase Line"."Outst. Gross Sales Amt. (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                     Type = CONST(Item),
                                                                                     "No." = FIELD(ItemFT),
                                                                                     "Location Code" = FIELD(LocFT),
                                                                                     "Expected Receipt Date" = FIELD(DateFT),
                                                                                     "Item Category Code" = FIELD(ItemCatFT),
                                                                                     "Buy-from Vendor No." = FIELD(VendorFT),
                                                                                     Season = FIELD(SeasonFT),
                                                                                     "Size Run" = FIELD(SizeRunFT),
                                                                                     Size = FIELD(SizeFT),
                                                                                     Colour = FIELD(ColourFT),
                                                                                     "Purchaser Code" = FIELD(PurchFT),
                                                                                     Division = FIELD(DivisFT),
                                                                                     "Main Waregroup" = FIELD(MainWGFT),
                                                                                     Brand = FIELD(BrandFT),
                                                                                     FDim1 = FIELD(FDim1FT),
                                                                                     FDim2 = FIELD(FDim2FT),
                                                                                     FDim3 = FIELD(FDim3FT),
                                                                                     FDim4 = FIELD(FDim4FT),
                                                                                     FDim5 = FIELD(FDim5FT),
                                                                                     FDim6 = FIELD(FDim6FT),
                                                                                     FDim7 = FIELD(FDim7FT),
                                                                                     FDim8 = FIELD(FDim8FT),
                                                                                     FDim9 = FIELD(FDim9FT),
                                                                                     FDim10 = FIELD(FDim10FT),
                                                                                     "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Amount in Purch. Order';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(174; "Qty.Outst. in Whs.Shipm.Line"; Decimal)
        {
            CalcFormula = Sum ("Warehouse Shipment Line"."Qty. Outstanding" WHERE("Location Code" = FIELD(LocFT),
                                                                                  "Item No." = FIELD(ItemFT),
                                                                                  "Shipment Date" = FIELD(UPPERLIMIT(DateFT)),
                                                                                  Colour = FIELD(ColourFT),
                                                                                  "Size Run" = FIELD(SizeRunFT),
                                                                                  Size = FIELD(SizeFT),
                                                                                  "Item Category Code" = FIELD(ItemCatFT)));
            Caption = 'Qty. in Whs.Shipm.Line';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(175; "ReleasdQty.Out. Whs.Shipm.Line"; Decimal)
        {
            CalcFormula = Sum ("Warehouse Shipment Line"."Qty. Outstanding" WHERE("Location Code" = FIELD(LocFT),
                                                                                  "Item No." = FIELD(ItemFT),
                                                                                  "Shipment Date" = FIELD(UPPERLIMIT(DateFT)),
                                                                                  Colour = FIELD(ColourFT),
                                                                                  "Size Run" = FIELD(SizeRunFT),
                                                                                  Size = FIELD(SizeFT),
                                                                                  "Item Category Code" = FIELD(ItemCatFT),
                                                                                  "Header Status" = CONST(Released)));
            Caption = 'Releas. Qty. in Whs.Shipm.Line';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(176; "Picked Qty. in Whs.Shipm.Line"; Decimal)
        {
            CalcFormula = Sum ("Warehouse Shipment Line"."Qty. to Ship" WHERE("Location Code" = FIELD(LocFT),
                                                                              "Item No." = FIELD(ItemFT),
                                                                              "Shipment Date" = FIELD(UPPERLIMIT(DateFT)),
                                                                              Colour = FIELD(ColourFT),
                                                                              "Size Run" = FIELD(SizeRunFT),
                                                                              Size = FIELD(SizeFT),
                                                                              "Item Category Code" = FIELD(ItemCatFT),
                                                                              "Header Status" = CONST(Released)));
            Caption = 'Picked Qty. in Whs.Shipm.Line';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(180; "Phys. Inv. Diff. Quantity"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Item Ledger Entry Quantity" WHERE("Item Ledger Entry Type" = FILTER("Positive Adjmt." | "Negative Adjmt."),
                                                                                "Entry Type" = CONST("Direct Cost"),
                                                                                "Location Code" = FIELD(LocFT),
                                                                                "Item No." = FIELD(ItemFT),
                                                                                "Posting Date" = FIELD(DateFT),
                                                                                "Vendor No." = FIELD(VendorFT),
                                                                                "Item Category Code" = FIELD(ItemCatFT),
                                                                                FDim1 = FIELD(FDim1FT),
                                                                                FDim2 = FIELD(FDim2FT),
                                                                                FDim3 = FIELD(FDim3FT),
                                                                                FDim4 = FIELD(FDim4FT),
                                                                                FDim5 = FIELD(FDim5FT),
                                                                                FDim6 = FIELD(FDim6FT),
                                                                                FDim7 = FIELD(FDim7FT),
                                                                                FDim8 = FIELD(FDim8FT),
                                                                                FDim9 = FIELD(FDim9FT),
                                                                                FDim10 = FIELD(FDim10FT),
                                                                                "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                                "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                                "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                                "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                                "Source Type" = FIELD(SrcTypeFT),
                                                                                "Source No." = FIELD(SrcNoFT),
                                                                                "Size Run" = FIELD(SizeRunFT),
                                                                                Size = FIELD(SizeFT),
                                                                                Colour = FIELD(ColourFT),
                                                                                Division = FIELD(DivisFT),
                                                                                "Main Waregroup" = FIELD(MainWGFT),
                                                                                Brand = FIELD(BrandFT),
                                                                                "Phys. Inventory" = CONST(true),
                                                                                "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Phys. Inv. Diff. Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(182; "Phys. Inv. Diff. Value (Cost)"; Decimal)
        {
            CalcFormula = Sum ("Value Entry"."Cost Amount (LCY)" WHERE("Item Ledger Entry Type" = FILTER("Positive Adjmt." | "Negative Adjmt."),
                                                                       "Entry Type" = CONST("Direct Cost"),
                                                                       "Location Code" = FIELD(LocFT),
                                                                       "Item No." = FIELD(ItemFT),
                                                                       "Posting Date" = FIELD(DateFT),
                                                                       "Vendor No." = FIELD(VendorFT),
                                                                       "Item Category Code" = FIELD(ItemCatFT),
                                                                       FDim1 = FIELD(FDim1FT),
                                                                       FDim2 = FIELD(FDim2FT),
                                                                       FDim3 = FIELD(FDim3FT),
                                                                       FDim4 = FIELD(FDim4FT),
                                                                       FDim5 = FIELD(FDim5FT),
                                                                       FDim6 = FIELD(FDim6FT),
                                                                       FDim7 = FIELD(FDim7FT),
                                                                       FDim8 = FIELD(FDim8FT),
                                                                       FDim9 = FIELD(FDim9FT),
                                                                       FDim10 = FIELD(FDim10FT),
                                                                       "Gross Sales Price (LCY)" = FIELD(PriceFT),
                                                                       "Global Dimension 1 Code" = FIELD(GDim1FT),
                                                                       "Global Dimension 2 Code" = FIELD(GDim2FT),
                                                                       "Salespers./Purch. Code" = FIELD(PurchFT),
                                                                       "Source Type" = FIELD(SrcTypeFT),
                                                                       "Source No." = FIELD(SrcNoFT),
                                                                       "Size Run" = FIELD(SizeRunFT),
                                                                       Size = FIELD(SizeFT),
                                                                       Colour = FIELD(ColourFT),
                                                                       Division = FIELD(DivisFT),
                                                                       "Main Waregroup" = FIELD(MainWGFT),
                                                                       Brand = FIELD(BrandFT),
                                                                       "Phys. Inventory" = CONST(true),
                                                                       "Purchase Type" = FIELD(PurchTypFT)));
            Caption = 'Phys. Inv. Diff. Value (Cost)';
            Description = 'FT21';
            Editable = false;
            FieldClass = FlowField;
        }
        field(183; "Phys. Inv. Diff. Gross Value"; Decimal)
        {
            Caption = 'Phys. Inv. Diff. Gross Value';
            Description = 'FT21';
            Editable = false;
            Enabled = false;
        }
        field(230; "A.Outst. Amount in Sales Order"; Decimal)
        {
            CalcFormula = Sum ("Sales Line Archive"."Outstanding Amount (LCY)" WHERE("Last archieved version" = CONST(true),
                                                                                     "Document Type" = CONST(Order),
                                                                                     Type = CONST(Item),
                                                                                     "No." = FIELD(ItemFT),
                                                                                     "Location Code" = FIELD(LocFT),
                                                                                     "Item Category Code" = FIELD(ItemCatFT),
                                                                                     "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                                     "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                                     "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                                     "Size Run" = FIELD(SizeRunFT),
                                                                                     Size = FIELD(SizeFT),
                                                                                     Colour = FIELD(ColourFT),
                                                                                     Division = FIELD(DivisFT),
                                                                                     "Main Waregroup" = FIELD(MainWGFT),
                                                                                     Brand = FIELD(BrandFT),
                                                                                     "Shipment Date" = FIELD(DateFT),
                                                                                     "Agent No." = FIELD(AgentFT),
                                                                                     "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                                     Season = FIELD(SeasonFT),
                                                                                     "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Archiv. Outst. Amount in Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(231; "A. Outst. Qty in Sales Order"; Decimal)
        {
            CalcFormula = Sum ("Sales Line Archive"."Outstanding Qty. (Base)" WHERE("Last archieved version" = CONST(true),
                                                                                    "Document Type" = CONST(Order),
                                                                                    Type = CONST(Item),
                                                                                    "No." = FIELD(ItemFT),
                                                                                    "Location Code" = FIELD(LocFT),
                                                                                    "Item Category Code" = FIELD(ItemCatFT),
                                                                                    "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                                    "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                                    "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                                    "Size Run" = FIELD(SizeRunFT),
                                                                                    Size = FIELD(SizeFT),
                                                                                    Colour = FIELD(ColourFT),
                                                                                    Division = FIELD(DivisFT),
                                                                                    "Main Waregroup" = FIELD(MainWGFT),
                                                                                    Brand = FIELD(BrandFT),
                                                                                    "Shipment Date" = FIELD(DateFT),
                                                                                    "Agent No." = FIELD(AgentFT),
                                                                                    "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                                    Season = FIELD(SeasonFT),
                                                                                    "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Archiv. Outst. Amount in Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(233; "A. New Sales Order (LCY)"; Decimal)
        {
            CalcFormula = Sum ("Sales Line Archive"."Amount (LCY)" WHERE("Last archieved version" = CONST(true),
                                                                         "Document Type" = CONST(Order),
                                                                         Type = CONST(Item),
                                                                         "No." = FIELD(ItemFT),
                                                                         "Location Code" = FIELD(LocFT),
                                                                         "Item Category Code" = FIELD(ItemCatFT),
                                                                         "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                         "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                         "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                         "Size Run" = FIELD(SizeRunFT),
                                                                         Size = FIELD(SizeFT),
                                                                         Colour = FIELD(ColourFT),
                                                                         Division = FIELD(DivisFT),
                                                                         "Main Waregroup" = FIELD(MainWGFT),
                                                                         Brand = FIELD(BrandFT),
                                                                         "Order Date" = FIELD(DateFT),
                                                                         "Agent No." = FIELD(AgentFT),
                                                                         "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                         Season = FIELD(SeasonFT),
                                                                         "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Archiv. New Sales Order (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(234; "A. New Sales Order Quantity"; Decimal)
        {
            CalcFormula = Sum ("Sales Line Archive".Quantity WHERE("Last archieved version" = CONST(true),
                                                                   "Document Type" = CONST(Order),
                                                                   Type = CONST(Item),
                                                                   "No." = FIELD(ItemFT),
                                                                   "Location Code" = FIELD(LocFT),
                                                                   "Item Category Code" = FIELD(ItemCatFT),
                                                                   "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                   "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                   "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                   "Size Run" = FIELD(SizeRunFT),
                                                                   Size = FIELD(SizeFT),
                                                                   Colour = FIELD(ColourFT),
                                                                   Division = FIELD(DivisFT),
                                                                   "Main Waregroup" = FIELD(MainWGFT),
                                                                   Brand = FIELD(BrandFT),
                                                                   "Order Date" = FIELD(DateFT),
                                                                   "Agent No." = FIELD(AgentFT),
                                                                   "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                   Season = FIELD(SeasonFT),
                                                                   "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Archiv. New Sales Order Quantity';
            Editable = false;
            FieldClass = FlowField;
        }
        field(235; "A. CanceOutst.QtySales Order"; Decimal)
        {
            CalcFormula = Sum ("Sales Line Archive"."Canceled Quantity" WHERE("Last archieved version" = CONST(true),
                                                                              "Document Type" = CONST(Order),
                                                                              Type = CONST(Item),
                                                                              Canceled = CONST(true),
                                                                              "No." = FIELD(ItemFT),
                                                                              "Location Code" = FIELD(LocFT),
                                                                              "Item Category Code" = FIELD(ItemCatFT),
                                                                              "Shortcut Dimension 1 Code" = FIELD(GDim1FT),
                                                                              "Shortcut Dimension 2 Code" = FIELD(GDim2FT),
                                                                              "Sell-to Customer No." = FIELD(SrcNoFT),
                                                                              "Size Run" = FIELD(SizeRunFT),
                                                                              Size = FIELD(SizeFT),
                                                                              Colour = FIELD(ColourFT),
                                                                              Division = FIELD(DivisFT),
                                                                              "Main Waregroup" = FIELD(MainWGFT),
                                                                              Brand = FIELD(BrandFT),
                                                                              "Cancel Date" = FIELD(DateFT),
                                                                              "Agent No." = FIELD(AgentFT),
                                                                              "Order Type (fix)" = FIELD(OrderTypeFixFT),
                                                                              Season = FIELD(SeasonFT),
                                                                              "Order Season" = FIELD(OrderSeasonFT)));
            Caption = 'Archiv. Outst. Amount in Sales Order';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Customer_GT: Record Customer;
        Vendor_GT: Record Vendor;
        Item_GT: Record Item;
        Contact_GT: Record Contact;
        SourceFilter_G: Text[30];
}

