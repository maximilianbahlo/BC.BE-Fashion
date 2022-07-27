/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138652 "BET FN Planning Statistic"
{
    // BEDAV LINK 120502 : Filter "Fixiert" auf PlanCube-Feldern aktiviert
    // BEDAV ASH 130123 : neue Felder 2251 - 2255 für Limitverteilung
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'Planning Statistic';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Index; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; DateFilter; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(3; ItemFilter; Code[20])
        {

            Caption = 'Item Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
        field(4; ColourFilter; Code[10])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD(ItemFilter));
        }
        field(5; SizeRunFilter; Code[10])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Total";
        }
        field(6; SizeFilter; Code[10])
        {

            Caption = 'Size Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD(SizeRunFilter));
        }
        field(7; LocFilter; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(8; ItemCatFilter; Code[20])
        {

            Caption = 'Item Category Filter';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
        }
        field(9; LocationGroupFilter; Code[10])
        {

            Caption = 'Lagerortgruppenfilter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Location Group";
        }
        field(10; VendorFilter; Code[20])
        {

            Caption = 'Vendor Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
        }
        field(11; SeasonFilter; Code[10])
        {

            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(12; PriceFilter; Decimal)
        {

            Caption = 'Price Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Price Class Rngs";
        }
        field(13; CountryFilter; Code[10])
        {

            Caption = 'Country Filter';
            FieldClass = FlowFilter;
            TableRelation = "Country/Region";
        }
        field(14; PurchFilter; Code[20])
        {

            Caption = 'Purchaser Filter';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            FieldClass = FlowFilter;
            TableRelation = "Salesperson/Purchaser";
        }
        field(15; SrcTypeFilter; Option)
        {

            Caption = 'Source Type Filter';
            FieldClass = FlowFilter;
            OptionCaption = ' ,Customer,Vendor,Item,Contact';
            OptionMembers = " ",Customer,Vendor,Item,Contact;
        }
        field(16; SrcNoFilter; Code[20])
        {

            Caption = 'Source No. Filter';
            FieldClass = FlowFilter;
            TableRelation = if (SrcTypeFilter = CONST(Customer)) Customer."No."
            else
            if (SrcTypeFilter = CONST(Contact)) Contact."No."
            else
            if (SrcTypeFilter = CONST(Vendor)) Vendor."No."
            else
            if (SrcTypeFilter = CONST(Item)) Item."No.";

            trigger OnLookup()
            var
                Customer_LT: Record Customer;
                Vendor_LT: Record Vendor;
                Item_LT: Record Item;
                Contact_LT: Record Contact;
            begin
                case GetFilter(SrcTypeFilter) of
                    'Debitor':
                        begin
                            Customer_LT.Reset();
                            if Customer_LT.Find('-') then;
                            if Page.RunModal(0, Customer_LT) = Action::LookupOK then
                                SetRange(SrcNoFilter, Customer_LT."No.");
                        end;
                    'Kreditor':
                        begin
                            Vendor_LT.Reset();
                            if Vendor_LT.Find('-') then;
                            if Page.RunModal(0, Vendor_LT) = Action::LookupOK then
                                SetRange(SrcNoFilter, Vendor_LT."No.");
                        end;
                    'Artikel':
                        begin
                            Item_LT.Reset();
                            Item_LT.SetRange(Blocked, false);
                            if Item_LT.Find('-') then;
                            if Page.RunModal(0, Item_LT) = Action::LookupOK then
                                SetRange(SrcNoFilter, Item_LT."No.");
                        end;
                    'Kunde':
                        begin
                            Contact_LT.Reset();
                            if Contact_LT.Find('-') then;
                            if Page.RunModal(0, Contact_LT) = Action::LookupOK then
                                SetRange(SrcNoFilter, Contact_LT."No.");
                        end;
                end;
            end;
        }
        field(17; SeasonTypeFilter; Option)
        {

            Caption = 'SeasonTypeFilter';
            Description = 'BEDAV ASH 141103';
            FieldClass = FlowFilter;
            OptionCaption = 'Complete year,Summer,Winter';
            OptionMembers = "Complete year",Summer,Winter;
        }
        field(23; DivisFilter; Code[10])
        {

            Caption = 'Division Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Division";
            ValidateTableRelation = false;
        }
        field(24; MainWGFilter; Code[10])
        {

            Caption = 'Main Waregroup Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Main Waregroup";
            ValidateTableRelation = false;
        }
        field(25; BrandFilter; Text[30])
        {

            Caption = 'Brand Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Brand";
        }
        field(26; FDim1; Code[20])
        {

            Caption = 'Fashiondimension 1 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim1);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(0, DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim1, DimensionValue_LT.Code);
                    Validate(FDim1, DimensionValue_LT.Code);
                end
            end;
        }
        field(27; FDim2; Code[20])
        {

            Caption = 'Fashiondimension 2 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim2);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim2, DimensionValue_LT.Code);
                    Validate(FDim2, DimensionValue_LT.Code);
                end;
            end;
        }
        field(28; FDim3; Code[20])
        {

            Caption = 'Fashiondimension 3 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim3);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim3, DimensionValue_LT.Code);
                    Validate(FDim3, DimensionValue_LT.Code);
                end;
            end;
        }
        field(29; FDim4; Code[20])
        {

            Caption = 'Fashiondimension 4 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim4);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim4, DimensionValue_LT.Code);
                    Validate(FDim4, DimensionValue_LT.Code);
                end;
            end;
        }
        field(30; FDim5; Code[20])
        {

            Caption = 'Fashiondimension 5 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim5);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim5, DimensionValue_LT.Code);
                    Validate(FDim5, DimensionValue_LT.Code);
                end;
            end;
        }
        field(31; FDim6; Code[20])
        {

            Caption = 'Fashiondimension 6 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim6);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim6, DimensionValue_LT.Code);
                    Validate(FDim6, DimensionValue_LT.Code);
                end;
            end;
        }
        field(32; FDim7; Code[20])
        {

            Caption = 'Fashiondimension 7 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim7);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim7, DimensionValue_LT.Code);
                    Validate(FDim7, DimensionValue_LT.Code);
                end;
            end;
        }
        field(33; FDim8; Code[20])
        {

            Caption = 'Fashiondimension 8 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim8);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim8, DimensionValue_LT.Code);
                    Validate(FDim8, DimensionValue_LT.Code);
                end;
            end;
        }
        field(34; FDim9; Code[20])
        {

            Caption = 'Fashiondimension 9 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim9);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim9, DimensionValue_LT.Code);
                    Validate(FDim9, DimensionValue_LT.Code);
                end;
            end;
        }
        field(35; FDim10; Code[20])
        {

            Caption = 'Fashiondimension 10 Filter';
            FieldClass = FlowFilter;

            trigger OnLookup()
            var
                DimensionValue_LT: Record "Dimension Value";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                DimensionValue_LT.Reset();
                DimensionValue_LT.SetRange("Dimension Code", FashionSetup_LT.FDim10);
                if DimensionValue_LT.Find('-') then;
                if Page.RunModal(Page::"Dimension Value List", DimensionValue_LT) = Action::LookupOK then begin
                    SetFilter(FDim10, DimensionValue_LT.Code);
                    Validate(FDim10, DimensionValue_LT.Code);
                end;
            end;
        }
        field(65; GDim1; Code[20])
        {

            CaptionClass = '1,3,1';
            Caption = 'Global Dimension 1 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(66; GDim2; Code[20])
        {

            CaptionClass = '1,3,2';
            Caption = 'Global Dimension 2 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(67; AgentFilter; Code[20])
        {

            Caption = 'Agent Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Agent";
        }
        field(68; "Order Type Filter"; Option)
        {

            Caption = 'Order Type Filter';
            FieldClass = FlowFilter;
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(69; CustomerFilter; Code[20])
        {

            Caption = 'Customer Filter';
            FieldClass = FlowFilter;
        }
        field(70; PriceRangeFilter; Code[20])
        {

            Caption = 'PriceRangeFilter';
            FieldClass = FlowFilter;
        }
        field(110; "Planning Document No."; Code[20])
        {

            Caption = 'Planning Document No.';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(112; "Index 1"; Code[20])
        {

            Editable = false;
            FieldClass = FlowFilter;
        }
        field(113; "Index 2"; Code[20])
        {

            Editable = false;
            FieldClass = FlowFilter;
        }
        field(114; "Index 3"; Code[20])
        {

            Editable = false;
            FieldClass = FlowFilter;
        }
        field(115; "Index 4"; Code[20])
        {

            Editable = false;
            FieldClass = FlowFilter;
        }
        field(116; "Index 5"; Code[20])
        {

            Editable = false;
            FieldClass = FlowFilter;
        }
        field(117; "Index 6"; Code[20])
        {

            FieldClass = FlowFilter;
        }
        field(124; "Planning Document Level"; Integer)
        {

            Caption = 'Planning Document Level vert.';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(127; "Fixed"; Boolean)
        {

            Caption = 'Fixed';
            FieldClass = FlowFilter;
        }
        field(201; "OTB Sales Quantity"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Qty. Sale" WHERE("Posting Date" = FIELD(DateFilter),
                                                                             Division = FIELD(DivisFilter),
                                                                             "Item No." = FIELD(ItemFilter),
                                                                             "Location Code" = FIELD(LocFilter),
                                                                             "Main Waregroup" = FIELD(MainWGFilter),
                                                                             "Customer No." = FIELD(SrcNoFilter),
                                                                             "Vendor No." = FIELD(VendorFilter),
                                                                             Brand = FIELD(BrandFilter),
                                                                             Season = FIELD(SeasonFilter),
                                                                             Agent = FIELD(AgentFilter),
                                                                             "Item Category" = FIELD(ItemCatFilter),
                                                                             "Country Code" = FIELD(CountryFilter),
                                                                             "Planning Document No." = FIELD("Planning Document No."),
                                                                             FDim1 = FIELD(FDim1),
                                                                             FDim2 = FIELD(FDim2),
                                                                             FDim3 = FIELD(FDim3),
                                                                             FDim4 = FIELD(FDim4),
                                                                             FDim5 = FIELD(FDim5),
                                                                             FDim6 = FIELD(FDim6),
                                                                             FDim7 = FIELD(FDim7),
                                                                             FDim8 = FIELD(FDim8),
                                                                             FDim9 = FIELD(FDim9),
                                                                             FDim10 = FIELD(FDim10)));
            Caption = 'OTB Sale Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(202; "OTB Cost Of Sales"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Cost of Sales" WHERE("Posting Date" = FIELD(DateFilter),
                                                                                 Division = FIELD(DivisFilter),
                                                                                 "Item No." = FIELD(ItemFilter),
                                                                                 "Location Code" = FIELD(LocFilter),
                                                                                 "Main Waregroup" = FIELD(MainWGFilter),
                                                                                 "Customer No." = FIELD(SrcNoFilter),
                                                                                 "Vendor No." = FIELD(VendorFilter),
                                                                                 Brand = FIELD(BrandFilter),
                                                                                 Season = FIELD(SeasonFilter),
                                                                                 Agent = FIELD(AgentFilter),
                                                                                 "Item Category" = FIELD(ItemCatFilter),
                                                                                 "Country Code" = FIELD(CountryFilter),
                                                                                 "Planning Document No." = FIELD("Planning Document No."),
                                                                                 FDim1 = FIELD(FDim1),
                                                                                 FDim2 = FIELD(FDim2),
                                                                                 FDim3 = FIELD(FDim3),
                                                                                 FDim4 = FIELD(FDim4),
                                                                                 FDim5 = FIELD(FDim5),
                                                                                 FDim6 = FIELD(FDim6),
                                                                                 FDim7 = FIELD(FDim7),
                                                                                 FDim8 = FIELD(FDim8),
                                                                                 FDim9 = FIELD(FDim9),
                                                                                 FDim10 = FIELD(FDim10)));
            Caption = 'OTB Cost Of Sales';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(203; "OTB Gross Sales Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Sales Amount" WHERE("Posting Date" = FIELD(DateFilter),
                                                                                Division = FIELD(DivisFilter),
                                                                                "Item No." = FIELD(ItemFilter),
                                                                                "Location Code" = FIELD(LocFilter),
                                                                                "Main Waregroup" = FIELD(MainWGFilter),
                                                                                "Customer No." = FIELD(SrcNoFilter),
                                                                                "Vendor No." = FIELD(VendorFilter),
                                                                                Brand = FIELD(BrandFilter),
                                                                                Season = FIELD(SeasonFilter),
                                                                                Agent = FIELD(AgentFilter),
                                                                                "Item Category" = FIELD(ItemCatFilter),
                                                                                "Country Code" = FIELD(CountryFilter),
                                                                                "Planning Document No." = FIELD("Planning Document No."),
                                                                                FDim1 = FIELD(FDim1),
                                                                                FDim2 = FIELD(FDim2),
                                                                                FDim3 = FIELD(FDim3),
                                                                                FDim4 = FIELD(FDim4),
                                                                                FDim5 = FIELD(FDim5),
                                                                                FDim6 = FIELD(FDim6),
                                                                                FDim7 = FIELD(FDim7),
                                                                                FDim8 = FIELD(FDim8),
                                                                                FDim9 = FIELD(FDim9),
                                                                                FDim10 = FIELD(FDim10)));
            Caption = 'OTB Gross Sales Amount';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(204; "OTB Qty. Purchase"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Qty. Purchase" WHERE("Posting Date" = FIELD(DateFilter),
                                                                                 Division = FIELD(DivisFilter),
                                                                                 "Item No." = FIELD(ItemFilter),
                                                                                 "Location Code" = FIELD(LocFilter),
                                                                                 "Main Waregroup" = FIELD(MainWGFilter),
                                                                                 "Customer No." = FIELD(SrcNoFilter),
                                                                                 "Vendor No." = FIELD(VendorFilter),
                                                                                 Brand = FIELD(BrandFilter),
                                                                                 Season = FIELD(SeasonFilter),
                                                                                 Agent = FIELD(AgentFilter),
                                                                                 "Item Category" = FIELD(ItemCatFilter),
                                                                                 "Country Code" = FIELD(CountryFilter),
                                                                                 "Planning Document No." = FIELD("Planning Document No."),
                                                                                 FDim1 = FIELD(FDim1),
                                                                                 FDim2 = FIELD(FDim2),
                                                                                 FDim3 = FIELD(FDim3),
                                                                                 FDim4 = FIELD(FDim4),
                                                                                 FDim5 = FIELD(FDim5),
                                                                                 FDim6 = FIELD(FDim6),
                                                                                 FDim7 = FIELD(FDim7),
                                                                                 FDim8 = FIELD(FDim8),
                                                                                 FDim9 = FIELD(FDim9),
                                                                                 FDim10 = FIELD(FDim10)));
            Caption = 'OTB Qty. Purchase';
            DecimalPlaces = 0 : 0;
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(205; "OTB Cost Am. Purchase"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Cost Am. Purchase" WHERE("Posting Date" = FIELD(DateFilter),
                                                                                     Division = FIELD(DivisFilter),
                                                                                     "Item No." = FIELD(ItemFilter),
                                                                                     "Location Code" = FIELD(LocFilter),
                                                                                     "Main Waregroup" = FIELD(MainWGFilter),
                                                                                     "Customer No." = FIELD(SrcNoFilter),
                                                                                     "Vendor No." = FIELD(VendorFilter),
                                                                                     Brand = FIELD(BrandFilter),
                                                                                     Season = FIELD(SeasonFilter),
                                                                                     Agent = FIELD(AgentFilter),
                                                                                     "Item Category" = FIELD(ItemCatFilter),
                                                                                     "Country Code" = FIELD(CountryFilter),
                                                                                     "Planning Document No." = FIELD("Planning Document No."),
                                                                                     FDim1 = FIELD(FDim1),
                                                                                     FDim2 = FIELD(FDim2),
                                                                                     FDim3 = FIELD(FDim3),
                                                                                     FDim4 = FIELD(FDim4),
                                                                                     FDim5 = FIELD(FDim5),
                                                                                     FDim6 = FIELD(FDim6),
                                                                                     FDim7 = FIELD(FDim7),
                                                                                     FDim8 = FIELD(FDim8),
                                                                                     FDim9 = FIELD(FDim9),
                                                                                     FDim10 = FIELD(FDim10)));
            Caption = 'OTB Cost Am. Purchase';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(206; "OTB Sales Am. Purchase"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Sales Am. Purchase" WHERE("Posting Date" = FIELD(DateFilter),
                                                                                      Division = FIELD(DivisFilter),
                                                                                      "Item No." = FIELD(ItemFilter),
                                                                                      "Location Code" = FIELD(LocFilter),
                                                                                      "Main Waregroup" = FIELD(MainWGFilter),
                                                                                      "Customer No." = FIELD(SrcNoFilter),
                                                                                      "Vendor No." = FIELD(VendorFilter),
                                                                                      Brand = FIELD(BrandFilter),
                                                                                      Season = FIELD(SeasonFilter),
                                                                                      Agent = FIELD(AgentFilter),
                                                                                      "Item Category" = FIELD(ItemCatFilter),
                                                                                      "Country Code" = FIELD(CountryFilter),
                                                                                      "Planning Document No." = FIELD("Planning Document No."),
                                                                                      FDim1 = FIELD(FDim1),
                                                                                      FDim2 = FIELD(FDim2),
                                                                                      FDim3 = FIELD(FDim3),
                                                                                      FDim4 = FIELD(FDim4),
                                                                                      FDim5 = FIELD(FDim5),
                                                                                      FDim6 = FIELD(FDim6),
                                                                                      FDim7 = FIELD(FDim7),
                                                                                      FDim8 = FIELD(FDim8),
                                                                                      FDim9 = FIELD(FDim9),
                                                                                      FDim10 = FIELD(FDim10)));
            Caption = 'OTB Sales Am. Purchase';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(207; "OTB Qty. Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Qty. Closing Inv." WHERE("Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                                     Division = FIELD(DivisFilter),
                                                                                     "Item No." = FIELD(ItemFilter),
                                                                                     "Location Code" = FIELD(LocFilter),
                                                                                     "Main Waregroup" = FIELD(MainWGFilter),
                                                                                     "Customer No." = FIELD(SrcNoFilter),
                                                                                     "Vendor No." = FIELD(VendorFilter),
                                                                                     Brand = FIELD(BrandFilter),
                                                                                     Season = FIELD(SeasonFilter),
                                                                                     Agent = FIELD(AgentFilter),
                                                                                     "Item Category" = FIELD(ItemCatFilter),
                                                                                     "Country Code" = FIELD(CountryFilter),
                                                                                     "Planning Document No." = FIELD("Planning Document No."),
                                                                                     FDim1 = FIELD(FDim1),
                                                                                     FDim2 = FIELD(FDim2),
                                                                                     FDim3 = FIELD(FDim3),
                                                                                     FDim4 = FIELD(FDim4),
                                                                                     FDim5 = FIELD(FDim5),
                                                                                     FDim6 = FIELD(FDim6),
                                                                                     FDim7 = FIELD(FDim7),
                                                                                     FDim8 = FIELD(FDim8),
                                                                                     FDim9 = FIELD(FDim9),
                                                                                     FDim10 = FIELD(FDim10)));
            Caption = 'OTB Qty. Closing Inv.';
            DecimalPlaces = 0 : 0;
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(208; "OTB Cost Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Cost Closing Inv." WHERE("Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                                     Division = FIELD(DivisFilter),
                                                                                     "Item No." = FIELD(ItemFilter),
                                                                                     "Location Code" = FIELD(LocFilter),
                                                                                     "Main Waregroup" = FIELD(MainWGFilter),
                                                                                     "Customer No." = FIELD(SrcNoFilter),
                                                                                     "Vendor No." = FIELD(VendorFilter),
                                                                                     Brand = FIELD(BrandFilter),
                                                                                     Season = FIELD(SeasonFilter),
                                                                                     Agent = FIELD(AgentFilter),
                                                                                     "Item Category" = FIELD(ItemCatFilter),
                                                                                     "Country Code" = FIELD(CountryFilter),
                                                                                     "Planning Document No." = FIELD("Planning Document No."),
                                                                                     FDim1 = FIELD(FDim1),
                                                                                     FDim2 = FIELD(FDim2),
                                                                                     FDim3 = FIELD(FDim3),
                                                                                     FDim4 = FIELD(FDim4),
                                                                                     FDim5 = FIELD(FDim5),
                                                                                     FDim6 = FIELD(FDim6),
                                                                                     FDim7 = FIELD(FDim7),
                                                                                     FDim8 = FIELD(FDim8),
                                                                                     FDim9 = FIELD(FDim9),
                                                                                     FDim10 = FIELD(FDim10)));
            Caption = 'OTB Cost Closing Inv.';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(209; "OTB Sales Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Sales Closing Inv." WHERE("Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                                      Division = FIELD(DivisFilter),
                                                                                      "Item No." = FIELD(ItemFilter),
                                                                                      "Location Code" = FIELD(LocFilter),
                                                                                      "Main Waregroup" = FIELD(MainWGFilter),
                                                                                      "Customer No." = FIELD(SrcNoFilter),
                                                                                      "Vendor No." = FIELD(VendorFilter),
                                                                                      Brand = FIELD(BrandFilter),
                                                                                      Season = FIELD(SeasonFilter),
                                                                                      Agent = FIELD(AgentFilter),
                                                                                      "Item Category" = FIELD(ItemCatFilter),
                                                                                      "Country Code" = FIELD(CountryFilter),
                                                                                      "Planning Document No." = FIELD("Planning Document No."),
                                                                                      FDim1 = FIELD(FDim1),
                                                                                      FDim2 = FIELD(FDim2),
                                                                                      FDim3 = FIELD(FDim3),
                                                                                      FDim4 = FIELD(FDim4),
                                                                                      FDim5 = FIELD(FDim5),
                                                                                      FDim6 = FIELD(FDim6),
                                                                                      FDim7 = FIELD(FDim7),
                                                                                      FDim8 = FIELD(FDim8),
                                                                                      FDim9 = FIELD(FDim9),
                                                                                      FDim10 = FIELD(FDim10)));
            Caption = 'OTB Sales Closing Inv.';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(210; "OTB Gross Sales Pr. Reduction"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Gross Sales Pr. Reduction" WHERE("Posting Date" = FIELD(DateFilter),
                                                                                             Division = FIELD(DivisFilter),
                                                                                             "Item No." = FIELD(ItemFilter),
                                                                                             "Location Code" = FIELD(LocFilter),
                                                                                             "Main Waregroup" = FIELD(MainWGFilter),
                                                                                             "Customer No." = FIELD(SrcNoFilter),
                                                                                             "Vendor No." = FIELD(VendorFilter),
                                                                                             Brand = FIELD(BrandFilter),
                                                                                             Season = FIELD(SeasonFilter),
                                                                                             Agent = FIELD(AgentFilter),
                                                                                             "Item Category" = FIELD(ItemCatFilter),
                                                                                             "Country Code" = FIELD(CountryFilter),
                                                                                             "Planning Document No." = FIELD("Planning Document No."),
                                                                                             FDim1 = FIELD(FDim1),
                                                                                             FDim2 = FIELD(FDim2),
                                                                                             FDim3 = FIELD(FDim3),
                                                                                             FDim4 = FIELD(FDim4),
                                                                                             FDim5 = FIELD(FDim5),
                                                                                             FDim6 = FIELD(FDim6),
                                                                                             FDim7 = FIELD(FDim7),
                                                                                             FDim8 = FIELD(FDim8),
                                                                                             FDim9 = FIELD(FDim9),
                                                                                             FDim10 = FIELD(FDim10)));
            Caption = 'OTB Gross Sales Pr. Reduction';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(211; "OTB Qty. Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Qty. Init. Inv." WHERE("Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                                   Division = FIELD(DivisFilter),
                                                                                   "Location Code" = FIELD(LocFilter),
                                                                                   "Main Waregroup" = FIELD(MainWGFilter),
                                                                                   "Customer No." = FIELD(SrcNoFilter),
                                                                                   "Vendor No." = FIELD(VendorFilter),
                                                                                   Brand = FIELD(BrandFilter),
                                                                                   Season = FIELD(SeasonFilter),
                                                                                   Agent = FIELD(AgentFilter),
                                                                                   "Item Category" = FIELD(ItemCatFilter),
                                                                                   "Country Code" = FIELD(CountryFilter),
                                                                                   "Planning Document No." = FIELD("Planning Document No."),
                                                                                   FDim1 = FIELD(FDim1),
                                                                                   FDim2 = FIELD(FDim2),
                                                                                   FDim3 = FIELD(FDim3),
                                                                                   FDim4 = FIELD(FDim4),
                                                                                   FDim5 = FIELD(FDim5),
                                                                                   FDim6 = FIELD(FDim6),
                                                                                   FDim7 = FIELD(FDim7),
                                                                                   FDim8 = FIELD(FDim8),
                                                                                   FDim9 = FIELD(FDim9),
                                                                                   FDim10 = FIELD(FDim10)));
            Caption = 'OTB Qty. Init. Inv.';
            Description = 'Planungsposten';
            FieldClass = FlowField;
        }
        field(212; "OTB Cost Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Cost Init. Inv." WHERE("Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                                   Division = FIELD(DivisFilter),
                                                                                   "Location Code" = FIELD(LocFilter),
                                                                                   "Main Waregroup" = FIELD(MainWGFilter),
                                                                                   "Customer No." = FIELD(SrcNoFilter),
                                                                                   "Vendor No." = FIELD(VendorFilter),
                                                                                   Brand = FIELD(BrandFilter),
                                                                                   Season = FIELD(SeasonFilter),
                                                                                   Agent = FIELD(AgentFilter),
                                                                                   "Item Category" = FIELD(ItemCatFilter),
                                                                                   "Country Code" = FIELD(CountryFilter),
                                                                                   "Planning Document No." = FIELD("Planning Document No."),
                                                                                   FDim1 = FIELD(FDim1),
                                                                                   FDim2 = FIELD(FDim2),
                                                                                   FDim3 = FIELD(FDim3),
                                                                                   FDim4 = FIELD(FDim4),
                                                                                   FDim5 = FIELD(FDim5),
                                                                                   FDim6 = FIELD(FDim6),
                                                                                   FDim7 = FIELD(FDim7),
                                                                                   FDim8 = FIELD(FDim8),
                                                                                   FDim9 = FIELD(FDim9),
                                                                                   FDim10 = FIELD(FDim10)));
            Caption = 'OTB Cost Init. Inv.';
            Description = 'Planungsposten';
            FieldClass = FlowField;
        }
        field(213; "OTB Sales Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Sales Init. Inv." WHERE("Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                                    Division = FIELD(DivisFilter),
                                                                                    "Location Code" = FIELD(LocFilter),
                                                                                    "Main Waregroup" = FIELD(MainWGFilter),
                                                                                    "Customer No." = FIELD(SrcNoFilter),
                                                                                    "Vendor No." = FIELD(VendorFilter),
                                                                                    Brand = FIELD(BrandFilter),
                                                                                    Season = FIELD(SeasonFilter),
                                                                                    Agent = FIELD(AgentFilter),
                                                                                    "Item Category" = FIELD(ItemCatFilter),
                                                                                    "Country Code" = FIELD(CountryFilter),
                                                                                    "Planning Document No." = FIELD("Planning Document No."),
                                                                                    FDim1 = FIELD(FDim1),
                                                                                    FDim2 = FIELD(FDim2),
                                                                                    FDim3 = FIELD(FDim3),
                                                                                    FDim4 = FIELD(FDim4),
                                                                                    FDim5 = FIELD(FDim5),
                                                                                    FDim6 = FIELD(FDim6),
                                                                                    FDim7 = FIELD(FDim7),
                                                                                    FDim8 = FIELD(FDim8),
                                                                                    FDim9 = FIELD(FDim9),
                                                                                    FDim10 = FIELD(FDim10)));
            Caption = 'OTB Sales Init. Inv.';
            Description = 'Planungsposten';
            FieldClass = FlowField;
        }
        field(214; "OTB Sales Amount Net"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Sales Amount Net" WHERE("Posting Date" = FIELD(DateFilter),
                                                                                    Division = FIELD(DivisFilter),
                                                                                    "Item No." = FIELD(ItemFilter),
                                                                                    "Location Code" = FIELD(LocFilter),
                                                                                    "Main Waregroup" = FIELD(MainWGFilter),
                                                                                    "Customer No." = FIELD(SrcNoFilter),
                                                                                    "Vendor No." = FIELD(VendorFilter),
                                                                                    Brand = FIELD(BrandFilter),
                                                                                    Season = FIELD(SeasonFilter),
                                                                                    Agent = FIELD(AgentFilter),
                                                                                    "Item Category" = FIELD(ItemCatFilter),
                                                                                    "Country Code" = FIELD(CountryFilter),
                                                                                    "Planning Document No." = FIELD("Planning Document No."),
                                                                                    FDim1 = FIELD(FDim1),
                                                                                    FDim2 = FIELD(FDim2),
                                                                                    FDim3 = FIELD(FDim3),
                                                                                    FDim4 = FIELD(FDim4),
                                                                                    FDim5 = FIELD(FDim5),
                                                                                    FDim6 = FIELD(FDim6),
                                                                                    FDim7 = FIELD(FDim7),
                                                                                    FDim8 = FIELD(FDim8),
                                                                                    FDim9 = FIELD(FDim9),
                                                                                    FDim10 = FIELD(FDim10)));
            Caption = 'OTB Sales Amount Net';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(218; "OTB Sal. Am. Discount"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Entry (DWH)"."Plan Sal. Am. Discount" WHERE("Posting Date" = FIELD(DateFilter),
                                                                                     Division = FIELD(DivisFilter),
                                                                                     "Item No." = FIELD(ItemFilter),
                                                                                     "Location Code" = FIELD(LocFilter),
                                                                                     "Main Waregroup" = FIELD(MainWGFilter),
                                                                                     "Customer No." = FIELD(SrcNoFilter),
                                                                                     "Vendor No." = FIELD(VendorFilter),
                                                                                     Brand = FIELD(BrandFilter),
                                                                                     Season = FIELD(SeasonFilter),
                                                                                     Agent = FIELD(AgentFilter),
                                                                                     "Item Category" = FIELD(ItemCatFilter),
                                                                                     "Country Code" = FIELD(CountryFilter),
                                                                                     "Planning Document No." = FIELD("Planning Document No."),
                                                                                     FDim1 = FIELD(FDim1),
                                                                                     FDim2 = FIELD(FDim2),
                                                                                     FDim3 = FIELD(FDim3),
                                                                                     FDim4 = FIELD(FDim4),
                                                                                     FDim5 = FIELD(FDim5),
                                                                                     FDim6 = FIELD(FDim6),
                                                                                     FDim7 = FIELD(FDim7),
                                                                                     FDim8 = FIELD(FDim8),
                                                                                     FDim9 = FIELD(FDim9),
                                                                                     FDim10 = FIELD(FDim10)));
            Caption = 'OTB Sal. Am. Discount';
            Description = 'Planungsposten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(401; "FSE Sale Quantity"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."S Quantity" WHERE("Location Code" = FIELD(LocFilter),
                                                                             "Posting Date" = FIELD(DateFilter),
                                                                             "Size Run" = FIELD(SizeRunFilter),
                                                                             Size = FIELD(SizeFilter),
                                                                             Season = FIELD(SeasonFilter),
                                                                             "Vendor No." = FIELD(VendorFilter),
                                                                             "Item Category Code" = FIELD(ItemCatFilter),
                                                                             Division = FIELD(DivisFilter),
                                                                             "Main Waregroup" = FIELD(MainWGFilter),
                                                                             Brand = FIELD(BrandFilter),
                                                                             Agent = FIELD(AgentFilter),
                                                                             Customer = FIELD(CustomerFilter),
                                                                             FDim1 = FIELD(FDim1),
                                                                             FDim2 = FIELD(FDim2),
                                                                             FDim3 = FIELD(FDim3),
                                                                             FDim4 = FIELD(FDim4),
                                                                             FDim5 = FIELD(FDim5),
                                                                             FDim6 = FIELD(FDim6),
                                                                             FDim7 = FIELD(FDim7),
                                                                             FDim8 = FIELD(FDim8),
                                                                             FDim9 = FIELD(FDim9),
                                                                             FDim10 = FIELD(FDim10),
                                                                             "Item No." = FIELD(ItemFilter),
                                                                             "Location Group" = FIELD(LocationGroupFilter),
                                                                             "Price Range" = FIELD(PriceRangeFilter),
                                                                             "Country Code" = FIELD(CountryFilter),
                                                                             "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FES Sale Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(402; "FSE Sale Value (Cost)"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."S Cost Amount" WHERE("Location Code" = FIELD(LocFilter),
                                                                                "Posting Date" = FIELD(DateFilter),
                                                                                "Size Run" = FIELD(SizeRunFilter),
                                                                                Size = FIELD(SizeFilter),
                                                                                Season = FIELD(SeasonFilter),
                                                                                "Vendor No." = FIELD(VendorFilter),
                                                                                "Item Category Code" = FIELD(ItemCatFilter),
                                                                                Division = FIELD(DivisFilter),
                                                                                "Main Waregroup" = FIELD(MainWGFilter),
                                                                                Brand = FIELD(BrandFilter),
                                                                                Agent = FIELD(AgentFilter),
                                                                                Customer = FIELD(CustomerFilter),
                                                                                FDim1 = FIELD(FDim1),
                                                                                FDim2 = FIELD(FDim2),
                                                                                FDim3 = FIELD(FDim3),
                                                                                FDim4 = FIELD(FDim4),
                                                                                FDim5 = FIELD(FDim5),
                                                                                FDim6 = FIELD(FDim6),
                                                                                FDim7 = FIELD(FDim7),
                                                                                FDim8 = FIELD(FDim8),
                                                                                FDim9 = FIELD(FDim9),
                                                                                FDim10 = FIELD(FDim10),
                                                                                "Item No." = FIELD(ItemFilter),
                                                                                "Location Group" = FIELD(LocationGroupFilter),
                                                                                "Price Range" = FIELD(PriceRangeFilter),
                                                                                "Country Code" = FIELD(CountryFilter),
                                                                                "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Sale Value (Cost)';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(403; "FSE Sale Value"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."S Realized Gross Sales Amount" WHERE("Location Code" = FIELD(LocFilter),
                                                                                                "Posting Date" = FIELD(DateFilter),
                                                                                                "Size Run" = FIELD(SizeRunFilter),
                                                                                                Size = FIELD(SizeFilter),
                                                                                                Season = FIELD(SeasonFilter),
                                                                                                "Vendor No." = FIELD(VendorFilter),
                                                                                                "Item Category Code" = FIELD(ItemCatFilter),
                                                                                                Division = FIELD(DivisFilter),
                                                                                                "Main Waregroup" = FIELD(MainWGFilter),
                                                                                                Brand = FIELD(BrandFilter),
                                                                                                Agent = FIELD(AgentFilter),
                                                                                                Customer = FIELD(CustomerFilter),
                                                                                                FDim1 = FIELD(FDim1),
                                                                                                FDim2 = FIELD(FDim2),
                                                                                                FDim3 = FIELD(FDim3),
                                                                                                FDim4 = FIELD(FDim4),
                                                                                                FDim5 = FIELD(FDim5),
                                                                                                FDim6 = FIELD(FDim6),
                                                                                                FDim7 = FIELD(FDim7),
                                                                                                FDim8 = FIELD(FDim8),
                                                                                                FDim9 = FIELD(FDim9),
                                                                                                FDim10 = FIELD(FDim10),
                                                                                                "Item No." = FIELD(ItemFilter),
                                                                                                "Location Group" = FIELD(LocationGroupFilter),
                                                                                                "Price Range" = FIELD(PriceRangeFilter),
                                                                                                "Country Code" = FIELD(CountryFilter),
                                                                                                "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Sale Value';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(404; "FSE Purchase Quantity"; Decimal)
        {

            CalcFormula = Sum("BET FN Fashion Statistic Entry"."P Quantity" WHERE("Location Code" = FIELD(LocFilter),
                                                                            "Posting Date" = FIELD(DateFilter),
                                                                            "Size Run" = FIELD(SizeRunFilter),
                                                                            Size = FIELD(SizeFilter),
                                                                            Season = FIELD(SeasonFilter),
                                                                            "Vendor No." = FIELD(VendorFilter),
                                                                            "Item Category Code" = FIELD(ItemCatFilter),
                                                                            "Season Type" = FIELD(PriceFilter),
                                                                            Division = FIELD(DivisFilter),
                                                                            "Main Waregroup" = FIELD(MainWGFilter),
                                                                            Brand = FIELD(BrandFilter),
                                                                            Agent = FIELD(AgentFilter),
                                                                            Customer = FIELD(CustomerFilter),
                                                                            FDim1 = FIELD(FDim1),
                                                                            FDim2 = FIELD(FDim2),
                                                                            FDim3 = FIELD(FDim3),
                                                                            FDim4 = FIELD(FDim4),
                                                                            FDim5 = FIELD(FDim5),
                                                                            FDim6 = FIELD(FDim6),
                                                                            FDim7 = FIELD(FDim7),
                                                                            FDim8 = FIELD(FDim8),
                                                                            FDim9 = FIELD(FDim9),
                                                                            FDim10 = FIELD(FDim10),
                                                                            "Item No." = FIELD(ItemFilter),
                                                                            "Location Group" = FIELD(LocationGroupFilter),
                                                                            "Price Range" = FIELD(PriceRangeFilter),
                                                                            "Country Code" = FIELD(CountryFilter),
                                                                            "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Purchase Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(405; "FSE Purchase Value (Cost)"; Decimal)
        {

            CalcFormula = Sum("BET FN Fashion Statistic Entry"."P Cost Amount" WHERE("Location Code" = FIELD(LocFilter),
                                                                               "Posting Date" = FIELD(DateFilter),
                                                                               "Size Run" = FIELD(SizeRunFilter),
                                                                               Size = FIELD(SizeFilter),
                                                                               Season = FIELD(SeasonFilter),
                                                                               "Vendor No." = FIELD(VendorFilter),
                                                                               "Item Category Code" = FIELD(ItemCatFilter),
                                                                               Division = FIELD(DivisFilter),
                                                                               "Main Waregroup" = FIELD(MainWGFilter),
                                                                               Brand = FIELD(BrandFilter),
                                                                               Agent = FIELD(AgentFilter),
                                                                               Customer = FIELD(CustomerFilter),
                                                                               FDim1 = FIELD(FDim1),
                                                                               FDim2 = FIELD(FDim2),
                                                                               FDim3 = FIELD(FDim3),
                                                                               FDim4 = FIELD(FDim4),
                                                                               FDim5 = FIELD(FDim5),
                                                                               FDim6 = FIELD(FDim6),
                                                                               FDim7 = FIELD(FDim7),
                                                                               FDim8 = FIELD(FDim8),
                                                                               FDim9 = FIELD(FDim9),
                                                                               FDim10 = FIELD(FDim10),
                                                                               "Item No." = FIELD(ItemFilter),
                                                                               "Location Group" = FIELD(LocationGroupFilter),
                                                                               "Price Range" = FIELD(PriceRangeFilter),
                                                                               "Country Code" = FIELD(CountryFilter),
                                                                               "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Purchase Value (Cost)';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(406; "FSE Purchase Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Fashion Statistic Entry"."P Inventory Value Sales" WHERE("Location Code" = FIELD(LocFilter),
                                                                                         "Posting Date" = FIELD(DateFilter),
                                                                                         "Size Run" = FIELD(SizeRunFilter),
                                                                                         Size = FIELD(SizeFilter),
                                                                                         Season = FIELD(SeasonFilter),
                                                                                         "Vendor No." = FIELD(VendorFilter),
                                                                                         "Item Category Code" = FIELD(ItemCatFilter),
                                                                                         Division = FIELD(DivisFilter),
                                                                                         "Main Waregroup" = FIELD(MainWGFilter),
                                                                                         Brand = FIELD(BrandFilter),
                                                                                         Agent = FIELD(AgentFilter),
                                                                                         Customer = FIELD(CustomerFilter),
                                                                                         FDim1 = FIELD(FDim1),
                                                                                         FDim2 = FIELD(FDim2),
                                                                                         FDim3 = FIELD(FDim3),
                                                                                         FDim4 = FIELD(FDim4),
                                                                                         FDim5 = FIELD(FDim5),
                                                                                         FDim6 = FIELD(FDim6),
                                                                                         FDim7 = FIELD(FDim7),
                                                                                         FDim8 = FIELD(FDim8),
                                                                                         FDim9 = FIELD(FDim9),
                                                                                         FDim10 = FIELD(FDim10),
                                                                                         "Item No." = FIELD(ItemFilter),
                                                                                         "Location Group" = FIELD(LocationGroupFilter),
                                                                                         "Price Range" = FIELD(PriceRangeFilter),
                                                                                         "Country Code" = FIELD(CountryFilter),
                                                                                         "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Purchase Value';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(407; "FSE Inventory Quantity"; Decimal)
        {

            CalcFormula = Sum("BET FN Fashion Statistic Entry"."I Quantity" WHERE("Location Code" = FIELD(LocFilter),
                                                                            "Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                            "Size Run" = FIELD(SizeRunFilter),
                                                                            Size = FIELD(SizeFilter),
                                                                            Season = FIELD(SeasonFilter),
                                                                            "Vendor No." = FIELD(VendorFilter),
                                                                            "Item Category Code" = FIELD(ItemCatFilter),
                                                                            Division = FIELD(DivisFilter),
                                                                            "Main Waregroup" = FIELD(MainWGFilter),
                                                                            Brand = FIELD(BrandFilter),
                                                                            Agent = FIELD(AgentFilter),
                                                                            Customer = FIELD(CustomerFilter),
                                                                            FDim1 = FIELD(FDim1),
                                                                            FDim2 = FIELD(FDim2),
                                                                            FDim3 = FIELD(FDim3),
                                                                            FDim4 = FIELD(FDim4),
                                                                            FDim5 = FIELD(FDim5),
                                                                            FDim6 = FIELD(FDim6),
                                                                            FDim7 = FIELD(FDim7),
                                                                            FDim8 = FIELD(FDim8),
                                                                            FDim9 = FIELD(FDim9),
                                                                            FDim10 = FIELD(FDim10),
                                                                            "Item No." = FIELD(ItemFilter),
                                                                            "Location Group" = FIELD(LocationGroupFilter),
                                                                            "Price Range" = FIELD(PriceRangeFilter),
                                                                            "Country Code" = FIELD(CountryFilter),
                                                                            "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Inventory Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(408; "FSE Inventory Value (Cost)"; Decimal)
        {

            CalcFormula = Sum("BET FN Fashion Statistic Entry"."I Cost Amount" WHERE("Location Code" = FIELD(LocFilter),
                                                                               "Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                               "Size Run" = FIELD(SizeRunFilter),
                                                                               Size = FIELD(SizeFilter),
                                                                               Season = FIELD(SeasonFilter),
                                                                               "Vendor No." = FIELD(VendorFilter),
                                                                               "Item Category Code" = FIELD(ItemCatFilter),
                                                                               Division = FIELD(DivisFilter),
                                                                               "Main Waregroup" = FIELD(MainWGFilter),
                                                                               Brand = FIELD(BrandFilter),
                                                                               Agent = FIELD(AgentFilter),
                                                                               Customer = FIELD(CustomerFilter),
                                                                               FDim1 = FIELD(FDim1),
                                                                               FDim2 = FIELD(FDim2),
                                                                               FDim3 = FIELD(FDim3),
                                                                               FDim4 = FIELD(FDim4),
                                                                               FDim5 = FIELD(FDim5),
                                                                               FDim6 = FIELD(FDim6),
                                                                               FDim7 = FIELD(FDim7),
                                                                               FDim8 = FIELD(FDim8),
                                                                               FDim9 = FIELD(FDim9),
                                                                               FDim10 = FIELD(FDim10),
                                                                               "Item No." = FIELD(ItemFilter),
                                                                               "Location Group" = FIELD(LocationGroupFilter),
                                                                               "Price Range" = FIELD(PriceRangeFilter),
                                                                               "Country Code" = FIELD(CountryFilter),
                                                                               "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Inventory Value (Cost)';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(409; "FSE Inventory Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Fashion Statistic Entry"."I Inventory Value Sales" WHERE("Location Code" = FIELD(LocFilter),
                                                                                         "Posting Date" = FIELD(UPPERLIMIT(DateFilter)),
                                                                                         "Size Run" = FIELD(SizeRunFilter),
                                                                                         Size = FIELD(SizeFilter),
                                                                                         Season = FIELD(SeasonFilter),
                                                                                         "Vendor No." = FIELD(VendorFilter),
                                                                                         "Item Category Code" = FIELD(ItemCatFilter),
                                                                                         Division = FIELD(DivisFilter),
                                                                                         "Main Waregroup" = FIELD(MainWGFilter),
                                                                                         Brand = FIELD(BrandFilter),
                                                                                         Agent = FIELD(AgentFilter),
                                                                                         Customer = FIELD(CustomerFilter),
                                                                                         FDim1 = FIELD(FDim1),
                                                                                         FDim2 = FIELD(FDim2),
                                                                                         FDim3 = FIELD(FDim3),
                                                                                         FDim4 = FIELD(FDim4),
                                                                                         FDim5 = FIELD(FDim5),
                                                                                         FDim6 = FIELD(FDim6),
                                                                                         FDim7 = FIELD(FDim7),
                                                                                         FDim8 = FIELD(FDim8),
                                                                                         FDim9 = FIELD(FDim9),
                                                                                         FDim10 = FIELD(FDim10),
                                                                                         "Item No." = FIELD(ItemFilter),
                                                                                         "Location Group" = FIELD(LocationGroupFilter),
                                                                                         "Price Range" = FIELD(PriceRangeFilter),
                                                                                         "Country Code" = FIELD(CountryFilter),
                                                                                         "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Inventory Value';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(410; "FSE G.S.P. Reduction"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."S Realized GSP Reduction" WHERE("Location Code" = FIELD(LocFilter),
                                                                                           "Posting Date" = FIELD(DateFilter),
                                                                                           "Size Run" = FIELD(SizeRunFilter),
                                                                                           Size = FIELD(SizeFilter),
                                                                                           Season = FIELD(SeasonFilter),
                                                                                           "Vendor No." = FIELD(VendorFilter),
                                                                                           "Item Category Code" = FIELD(ItemCatFilter),
                                                                                           Division = FIELD(DivisFilter),
                                                                                           "Main Waregroup" = FIELD(MainWGFilter),
                                                                                           Brand = FIELD(BrandFilter),
                                                                                           Agent = FIELD(AgentFilter),
                                                                                           Customer = FIELD(CustomerFilter),
                                                                                           FDim1 = FIELD(FDim1),
                                                                                           FDim2 = FIELD(FDim2),
                                                                                           FDim3 = FIELD(FDim3),
                                                                                           FDim4 = FIELD(FDim4),
                                                                                           FDim5 = FIELD(FDim5),
                                                                                           FDim6 = FIELD(FDim6),
                                                                                           FDim7 = FIELD(FDim7),
                                                                                           FDim8 = FIELD(FDim8),
                                                                                           FDim9 = FIELD(FDim9),
                                                                                           FDim10 = FIELD(FDim10),
                                                                                           "Item No." = FIELD(ItemFilter),
                                                                                           "Location Group" = FIELD(LocationGroupFilter),
                                                                                           "Price Range" = FIELD(PriceRangeFilter),
                                                                                           "Country Code" = FIELD(CountryFilter),
                                                                                           "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE G.S.P. Reduction';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(411; "FSE Gross Discount"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."S Discount Amount Gross" WHERE("Location Code" = FIELD(LocFilter),
                                                                                          "Posting Date" = FIELD(DateFilter),
                                                                                          "Size Run" = FIELD(SizeRunFilter),
                                                                                          Size = FIELD(SizeFilter),
                                                                                          Season = FIELD(SeasonFilter),
                                                                                          "Vendor No." = FIELD(VendorFilter),
                                                                                          "Item Category Code" = FIELD(ItemCatFilter),
                                                                                          Division = FIELD(DivisFilter),
                                                                                          "Main Waregroup" = FIELD(MainWGFilter),
                                                                                          Brand = FIELD(BrandFilter),
                                                                                          Agent = FIELD(AgentFilter),
                                                                                          Customer = FIELD(CustomerFilter),
                                                                                          FDim1 = FIELD(FDim1),
                                                                                          FDim2 = FIELD(FDim2),
                                                                                          FDim3 = FIELD(FDim3),
                                                                                          FDim4 = FIELD(FDim4),
                                                                                          FDim5 = FIELD(FDim5),
                                                                                          FDim6 = FIELD(FDim6),
                                                                                          FDim7 = FIELD(FDim7),
                                                                                          FDim8 = FIELD(FDim8),
                                                                                          FDim9 = FIELD(FDim9),
                                                                                          FDim10 = FIELD(FDim10),
                                                                                          "Item No." = FIELD(ItemFilter),
                                                                                          "Location Group" = FIELD(LocationGroupFilter),
                                                                                          "Price Range" = FIELD(PriceRangeFilter),
                                                                                          "Country Code" = FIELD(CountryFilter),
                                                                                          "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Gross Discount';
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(412; "FSE Change in GS-Prices"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."S Change in GS-Prices" WHERE("Location Code" = FIELD(LocFilter),
                                                                                        "Posting Date" = FIELD(DateFilter),
                                                                                        Season = FIELD(SeasonFilter),
                                                                                        "Vendor No." = FIELD(VendorFilter),
                                                                                        "Item Category Code" = FIELD(ItemCatFilter),
                                                                                        Division = FIELD(DivisFilter),
                                                                                        "Main Waregroup" = FIELD(MainWGFilter),
                                                                                        Brand = FIELD(BrandFilter),
                                                                                        Agent = FIELD(AgentFilter),
                                                                                        Customer = FIELD(CustomerFilter),
                                                                                        FDim1 = FIELD(FDim1),
                                                                                        FDim2 = FIELD(FDim2),
                                                                                        FDim3 = FIELD(FDim3),
                                                                                        FDim4 = FIELD(FDim4),
                                                                                        FDim5 = FIELD(FDim5),
                                                                                        FDim6 = FIELD(FDim6),
                                                                                        FDim7 = FIELD(FDim7),
                                                                                        FDim8 = FIELD(FDim8),
                                                                                        FDim9 = FIELD(FDim9),
                                                                                        FDim10 = FIELD(FDim10),
                                                                                        "Item No." = FIELD(ItemFilter),
                                                                                        "Location Group" = FIELD(LocationGroupFilter),
                                                                                        "Price Range" = FIELD(PriceRangeFilter),
                                                                                        "Country Code" = FIELD(CountryFilter),
                                                                                        "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Change in GS-Prices';
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(413; "FSE Sale Value Net"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."S Real. Net Sales Amount" WHERE("Location Code" = FIELD(LocFilter),
                                                                                           "Posting Date" = FIELD(DateFilter),
                                                                                           "Size Run" = FIELD(SizeRunFilter),
                                                                                           Size = FIELD(SizeFilter),
                                                                                           Season = FIELD(SeasonFilter),
                                                                                           "Vendor No." = FIELD(VendorFilter),
                                                                                           "Item Category Code" = FIELD(ItemCatFilter),
                                                                                           Division = FIELD(DivisFilter),
                                                                                           "Main Waregroup" = FIELD(MainWGFilter),
                                                                                           Brand = FIELD(BrandFilter),
                                                                                           Agent = FIELD(AgentFilter),
                                                                                           Customer = FIELD(CustomerFilter),
                                                                                           FDim1 = FIELD(FDim1),
                                                                                           FDim2 = FIELD(FDim2),
                                                                                           FDim3 = FIELD(FDim3),
                                                                                           FDim4 = FIELD(FDim4),
                                                                                           FDim5 = FIELD(FDim5),
                                                                                           FDim6 = FIELD(FDim6),
                                                                                           FDim7 = FIELD(FDim7),
                                                                                           FDim8 = FIELD(FDim8),
                                                                                           FDim9 = FIELD(FDim9),
                                                                                           FDim10 = FIELD(FDim10),
                                                                                           "Item No." = FIELD(ItemFilter),
                                                                                           "Location Group" = FIELD(LocationGroupFilter),
                                                                                           "Price Range" = FIELD(PriceRangeFilter),
                                                                                           "Country Code" = FIELD(CountryFilter),
                                                                                           "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Sale Value Net';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(414; "FSE Discount Net"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."S Discount Amount" WHERE("Location Code" = FIELD(LocFilter),
                                                                                    "Posting Date" = FIELD(DateFilter),
                                                                                    "Size Run" = FIELD(SizeRunFilter),
                                                                                    Size = FIELD(SizeFilter),
                                                                                    Season = FIELD(SeasonFilter),
                                                                                    "Vendor No." = FIELD(VendorFilter),
                                                                                    "Item Category Code" = FIELD(ItemCatFilter),
                                                                                    Division = FIELD(DivisFilter),
                                                                                    "Main Waregroup" = FIELD(MainWGFilter),
                                                                                    Brand = FIELD(BrandFilter),
                                                                                    Agent = FIELD(AgentFilter),
                                                                                    Customer = FIELD(CustomerFilter),
                                                                                    FDim1 = FIELD(FDim1),
                                                                                    FDim2 = FIELD(FDim2),
                                                                                    FDim3 = FIELD(FDim3),
                                                                                    FDim4 = FIELD(FDim4),
                                                                                    FDim5 = FIELD(FDim5),
                                                                                    FDim6 = FIELD(FDim6),
                                                                                    FDim7 = FIELD(FDim7),
                                                                                    FDim8 = FIELD(FDim8),
                                                                                    FDim9 = FIELD(FDim9),
                                                                                    FDim10 = FIELD(FDim10),
                                                                                    "Item No." = FIELD(ItemFilter),
                                                                                    "Location Group" = FIELD(LocationGroupFilter),
                                                                                    "Price Range" = FIELD(PriceRangeFilter),
                                                                                    "Country Code" = FIELD(CountryFilter),
                                                                                    "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Discount Net';
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(420; "FSE Adjmt. Quantity"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."A Quantity" WHERE("Location Code" = FIELD(LocFilter),
                                                                             "Posting Date" = FIELD(DateFilter),
                                                                             Season = FIELD(SeasonFilter),
                                                                             "Vendor No." = FIELD(VendorFilter),
                                                                             "Item Category Code" = FIELD(ItemCatFilter),
                                                                             Division = FIELD(DivisFilter),
                                                                             "Main Waregroup" = FIELD(MainWGFilter),
                                                                             Brand = FIELD(BrandFilter),
                                                                             FDim1 = FIELD(FDim1),
                                                                             FDim2 = FIELD(FDim2),
                                                                             FDim3 = FIELD(FDim3),
                                                                             FDim4 = FIELD(FDim4),
                                                                             FDim5 = FIELD(FDim5),
                                                                             FDim6 = FIELD(FDim6),
                                                                             FDim7 = FIELD(FDim7),
                                                                             FDim8 = FIELD(FDim8),
                                                                             FDim9 = FIELD(FDim9),
                                                                             FDim10 = FIELD(FDim10),
                                                                             "Item No." = FIELD(ItemFilter),
                                                                             "Location Group" = FIELD(LocationGroupFilter),
                                                                             "Price Range" = FIELD(PriceRangeFilter),
                                                                             "Country Code" = FIELD(CountryFilter),
                                                                             "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Adjmt. Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(421; "FSE Adjmt. Value (Cost)"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."A Cost Amount" WHERE("Location Code" = FIELD(LocFilter),
                                                                                "Posting Date" = FIELD(DateFilter),
                                                                                Season = FIELD(SeasonFilter),
                                                                                "Vendor No." = FIELD(VendorFilter),
                                                                                "Item Category Code" = FIELD(ItemCatFilter),
                                                                                Division = FIELD(DivisFilter),
                                                                                "Main Waregroup" = FIELD(MainWGFilter),
                                                                                Brand = FIELD(BrandFilter),
                                                                                FDim1 = FIELD(FDim1),
                                                                                FDim2 = FIELD(FDim2),
                                                                                FDim3 = FIELD(FDim3),
                                                                                FDim4 = FIELD(FDim4),
                                                                                FDim5 = FIELD(FDim5),
                                                                                FDim6 = FIELD(FDim6),
                                                                                FDim7 = FIELD(FDim7),
                                                                                FDim8 = FIELD(FDim8),
                                                                                FDim9 = FIELD(FDim9),
                                                                                FDim10 = FIELD(FDim10),
                                                                                "Item No." = FIELD(ItemFilter),
                                                                                "Location Group" = FIELD(LocationGroupFilter),
                                                                                "Price Range" = FIELD(PriceRangeFilter),
                                                                                "Country Code" = FIELD(CountryFilter),
                                                                                "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Adjmt. Value (Cost)';
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(422; "FSE Adjmt. Value"; Decimal)
        {

            CalcFormula = - Sum("BET FN Fashion Statistic Entry"."A Inventory Value Sales" WHERE("Location Code" = FIELD(LocFilter),
                                                                                          "Posting Date" = FIELD(DateFilter),
                                                                                          Season = FIELD(SeasonFilter),
                                                                                          "Vendor No." = FIELD(VendorFilter),
                                                                                          "Item Category Code" = FIELD(ItemCatFilter),
                                                                                          Division = FIELD(DivisFilter),
                                                                                          "Main Waregroup" = FIELD(MainWGFilter),
                                                                                          Brand = FIELD(BrandFilter),
                                                                                          FDim1 = FIELD(FDim1),
                                                                                          FDim2 = FIELD(FDim2),
                                                                                          FDim3 = FIELD(FDim3),
                                                                                          FDim4 = FIELD(FDim4),
                                                                                          FDim5 = FIELD(FDim5),
                                                                                          FDim6 = FIELD(FDim6),
                                                                                          FDim7 = FIELD(FDim7),
                                                                                          FDim8 = FIELD(FDim8),
                                                                                          FDim9 = FIELD(FDim9),
                                                                                          FDim10 = FIELD(FDim10),
                                                                                          "Item No." = FIELD(ItemFilter),
                                                                                          "Location Group" = FIELD(LocationGroupFilter),
                                                                                          "Price Range" = FIELD(PriceRangeFilter),
                                                                                          "Country Code" = FIELD(CountryFilter),
                                                                                          "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'FSE Adjmt. Value';
            Description = 'FSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(900; "Outst. Qty. in Purch. Order"; Decimal)
        {

            CalcFormula = Sum("Purchase Line"."Outstanding Qty. (Base)" WHERE("Document Type" = CONST(Order),
                                                                               Type = CONST(Item),
                                                                               "BET FN Status" = CONST(Released),
                                                                               "No." = FIELD(ItemFilter),
                                                                               "Location Code" = FIELD(LocFilter),
                                                                               "Expected Receipt Date" = FIELD(DateFilter),
                                                                               "Item Category Code" = FIELD(ItemCatFilter),
                                                                               "Buy-from Vendor No." = FIELD(VendorFilter),
                                                                               "BET FN Order Season" = FIELD(SeasonFilter),
                                                                               "BET FN Size Run" = FIELD(SizeRunFilter),
                                                                               "BET FN Size" = FIELD(SizeFilter),
                                                                               "BET FN Colour" = FIELD(ColourFilter),
                                                                               "BET FN Purchaser Code" = FIELD(PurchFilter),
                                                                               "BET FN Division" = FIELD(DivisFilter),
                                                                               "BET FN Main Waregroup" = FIELD(MainWGFilter),
                                                                               "BET FN Brand" = FIELD(BrandFilter),
                                                                               "Unit Price (LCY)" = FIELD(PriceFilter)));
            Caption = 'Outst. Qty. in Purch. Order';
            Description = 'Purchase Line';
            Editable = false;
            FieldClass = FlowField;
        }
        field(901; "Outst. Gross Sales Amt. (LCY)"; Decimal)
        {

            CalcFormula = Sum("Purchase Line"."BET FN Outstd Gs Sales Amt LCY" WHERE("Document Type" = CONST(Order),
                                                                                     Type = CONST(Item),
                                                                                     "BET FN Status" = CONST(Released),
                                                                                     "No." = FIELD(ItemFilter),
                                                                                     "Location Code" = FIELD(LocFilter),
                                                                                     "Expected Receipt Date" = FIELD(DateFilter),
                                                                                     "Item Category Code" = FIELD(ItemCatFilter),
                                                                                     "Buy-from Vendor No." = FIELD(VendorFilter),
                                                                                     "BET FN Order Season" = FIELD(SeasonFilter),
                                                                                     "BET FN Size Run" = FIELD(SizeRunFilter),
                                                                                     "BET FN Size" = FIELD(SizeFilter),
                                                                                     "BET FN Colour" = FIELD(ColourFilter),
                                                                                     "BET FN Purchaser Code" = FIELD(PurchFilter),
                                                                                     "BET FN Division" = FIELD(DivisFilter),
                                                                                     "BET FN Main Waregroup" = FIELD(MainWGFilter),
                                                                                     "BET FN Brand" = FIELD(BrandFilter),
                                                                                     "Unit Price (LCY)" = FIELD(PriceFilter)));
            Caption = 'Outst. Amount in Purch. Order (incl. VAT)';
            Description = 'Purchase Line';
            Editable = false;
            FieldClass = FlowField;
        }
        field(902; "Outst. Amount Net Purch. Order"; Decimal)
        {

            CalcFormula = Sum("Purchase Line"."BET FN Net Outstanding Amt LCY" WHERE("Document Type" = CONST(Order),
                                                                                    Type = CONST(Item),
                                                                                    "BET FN Status" = CONST(Released),
                                                                                    "No." = FIELD(ItemFilter),
                                                                                    "Location Code" = FIELD(LocFilter),
                                                                                    "Expected Receipt Date" = FIELD(DateFilter),
                                                                                    "Item Category Code" = FIELD(ItemCatFilter),
                                                                                    "Buy-from Vendor No." = FIELD(VendorFilter),
                                                                                    "BET FN Order Season" = FIELD(SeasonFilter),
                                                                                    "BET FN Size Run" = FIELD(SizeRunFilter),
                                                                                    "BET FN Size" = FIELD(SizeFilter),
                                                                                    "BET FN Colour" = FIELD(ColourFilter),
                                                                                    "BET FN Purchaser Code" = FIELD(PurchFilter),
                                                                                    "BET FN Division" = FIELD(DivisFilter),
                                                                                    "BET FN Main Waregroup" = FIELD(MainWGFilter),
                                                                                    "BET FN Brand" = FIELD(BrandFilter),
                                                                                    "Unit Price (LCY)" = FIELD(PriceFilter)));
            Caption = 'Outst. Amount Net Purch. Order';
            Description = 'Purchase Line';
            Editable = false;
            FieldClass = FlowField;
        }
        field(910; "PSE Outstanding Qty."; Decimal)
        {

            CalcFormula = Sum("BET FN Purchase Statistic Ent"."Outstanding Quantity" WHERE("Expected Receipt Date" = FIELD(DateFilter),
                                                                                       "Location Code" = FIELD(LocFilter),
                                                                                       Season = FIELD(SeasonFilter),
                                                                                       "Item Category Code" = FIELD(ItemCatFilter),
                                                                                       "Vendor No." = FIELD(VendorFilter),
                                                                                       Division = FIELD(DivisFilter),
                                                                                       "Main Waregroup" = FIELD(MainWGFilter),
                                                                                       Brand = FIELD(BrandFilter),
                                                                                       Customer = FIELD(CustomerFilter),
                                                                                       Agent = FIELD(AgentFilter),
                                                                                       FDim1 = FIELD(FDim1),
                                                                                       FDim2 = FIELD(FDim2),
                                                                                       FDim3 = FIELD(FDim3),
                                                                                       FDim4 = FIELD(FDim4),
                                                                                       FDim5 = FIELD(FDim5),
                                                                                       FDim6 = FIELD(FDim6),
                                                                                       FDim7 = FIELD(FDim7),
                                                                                       FDim8 = FIELD(FDim8),
                                                                                       FDim9 = FIELD(FDim9),
                                                                                       FDim10 = FIELD(FDim10),
                                                                                       "Location Group" = FIELD(LocationGroupFilter),
                                                                                       "Item No." = FIELD(ItemFilter),
                                                                                       "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'PSE Outstanding Qty.';
            Description = 'PSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(911; "PSE Outst. Gross Sal. Amt."; Decimal)
        {

            CalcFormula = Sum("BET FN Purchase Statistic Ent"."Outst. Gross Sales Amt. (LCY)" WHERE("Expected Receipt Date" = FIELD(DateFilter),
                                                                                                "Location Code" = FIELD(LocFilter),
                                                                                                Season = FIELD(SeasonFilter),
                                                                                                "Item Category Code" = FIELD(ItemCatFilter),
                                                                                                "Vendor No." = FIELD(VendorFilter),
                                                                                                Division = FIELD(DivisFilter),
                                                                                                "Main Waregroup" = FIELD(MainWGFilter),
                                                                                                Brand = FIELD(BrandFilter),
                                                                                                Customer = FIELD(CustomerFilter),
                                                                                                Agent = FIELD(AgentFilter),
                                                                                                FDim1 = FIELD(FDim1),
                                                                                                FDim2 = FIELD(FDim2),
                                                                                                FDim3 = FIELD(FDim3),
                                                                                                FDim4 = FIELD(FDim4),
                                                                                                FDim5 = FIELD(FDim5),
                                                                                                FDim6 = FIELD(FDim6),
                                                                                                FDim7 = FIELD(FDim7),
                                                                                                FDim8 = FIELD(FDim8),
                                                                                                FDim9 = FIELD(FDim9),
                                                                                                FDim10 = FIELD(FDim10),
                                                                                                "Location Group" = FIELD(LocationGroupFilter),
                                                                                                "Item No." = FIELD(ItemFilter),
                                                                                                "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'PSE Outst. Gross Sal. Amt.';
            Description = 'PSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(912; "PSE Outstanding Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Purchase Statistic Ent"."Net Outstanding Amount (LCY)" WHERE("Expected Receipt Date" = FIELD(DateFilter),
                                                                                               "Location Code" = FIELD(LocFilter),
                                                                                               Season = FIELD(SeasonFilter),
                                                                                               "Item Category Code" = FIELD(ItemCatFilter),
                                                                                               "Vendor No." = FIELD(VendorFilter),
                                                                                               Division = FIELD(DivisFilter),
                                                                                               "Main Waregroup" = FIELD(MainWGFilter),
                                                                                               Brand = FIELD(BrandFilter),
                                                                                               Customer = FIELD(CustomerFilter),
                                                                                               Agent = FIELD(AgentFilter),
                                                                                               FDim1 = FIELD(FDim1),
                                                                                               FDim2 = FIELD(FDim2),
                                                                                               FDim3 = FIELD(FDim3),
                                                                                               FDim4 = FIELD(FDim4),
                                                                                               FDim5 = FIELD(FDim5),
                                                                                               FDim6 = FIELD(FDim6),
                                                                                               FDim7 = FIELD(FDim7),
                                                                                               FDim8 = FIELD(FDim8),
                                                                                               FDim9 = FIELD(FDim9),
                                                                                               FDim10 = FIELD(FDim10),
                                                                                               "Location Group" = FIELD(LocationGroupFilter),
                                                                                               "Item No." = FIELD(ItemFilter),
                                                                                               "Season Type" = FIELD(SeasonTypeFilter)));
            Caption = 'PSE Outstanding Amount';
            Description = 'PSE';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2010; "Plan VK Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Sales Amount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                               "Index 1" = FIELD("Index 1"),
                                                                               "Index 2" = FIELD("Index 2"),
                                                                               "Index 3" = FIELD("Index 3"),
                                                                               "Index 4" = FIELD("Index 4"),
                                                                               "Index 5" = FIELD("Index 5"),
                                                                               "Index 6" = FIELD("Index 6"),
                                                                               Date = FIELD(DateFilter),
                                                                               Fixed = FIELD(Fixed)));
            Caption = 'Plan Sales Amount';
            DecimalPlaces = 0 : 5;
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2011; "Plan Sales Amount Net"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Sales Amount Net" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                   "Index 1" = FIELD("Index 1"),
                                                                                   "Index 2" = FIELD("Index 2"),
                                                                                   "Index 3" = FIELD("Index 3"),
                                                                                   "Index 4" = FIELD("Index 4"),
                                                                                   "Index 5" = FIELD("Index 5"),
                                                                                   "Index 6" = FIELD("Index 6"),
                                                                                   Date = FIELD(DateFilter),
                                                                                   Fixed = FIELD(Fixed)));
            Caption = 'Plan Sales Amount Net';
            DecimalPlaces = 0 : 5;
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2020; "Plan VK Rabatt"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Sal. Am. Discount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                    "Index 1" = FIELD("Index 1"),
                                                                                    "Index 2" = FIELD("Index 2"),
                                                                                    "Index 3" = FIELD("Index 3"),
                                                                                    "Index 4" = FIELD("Index 4"),
                                                                                    "Index 5" = FIELD("Index 5"),
                                                                                    "Index 6" = FIELD("Index 6"),
                                                                                    Date = FIELD(DateFilter),
                                                                                    Fixed = FIELD(Fixed)));
            Caption = 'Plan Sal. Am. Depreciation';
            DecimalPlaces = 0 : 5;
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2030; "Plan VK Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Sales Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                   "Index 1" = FIELD("Index 1"),
                                                                                   "Index 2" = FIELD("Index 2"),
                                                                                   "Index 3" = FIELD("Index 3"),
                                                                                   "Index 4" = FIELD("Index 4"),
                                                                                   "Index 5" = FIELD("Index 5"),
                                                                                   "Index 6" = FIELD("Index 6"),
                                                                                   Date = FIELD(DateFilter),
                                                                                   Fixed = FIELD(Fixed)));
            Caption = 'Plan Sales Init. Inv.';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2035; "Plan VK Endbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Sales Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter),
                                                                                     Fixed = FIELD(Fixed)));
            Caption = 'Plan Cost Closing Inv.';
            Description = 'Planning Value Cube';
            FieldClass = FlowField;
        }
        field(2040; "Plan VK Abschrift"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Gross Sales Pr. Reduction" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                            "Index 1" = FIELD("Index 1"),
                                                                                            "Index 2" = FIELD("Index 2"),
                                                                                            "Index 3" = FIELD("Index 3"),
                                                                                            "Index 4" = FIELD("Index 4"),
                                                                                            "Index 5" = FIELD("Index 5"),
                                                                                            "Index 6" = FIELD("Index 6"),
                                                                                            Date = FIELD(DateFilter),
                                                                                            Fixed = FIELD(Fixed)));
            Caption = 'Plan GSPR Amount';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2050; "Plan VK WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Sales Am. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter),
                                                                                     Fixed = FIELD(Fixed)));
            Caption = 'Plan Sales Am. Purchase';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2110; "Plan Menge Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Qty. Sale" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                            "Index 1" = FIELD("Index 1"),
                                                                            "Index 2" = FIELD("Index 2"),
                                                                            "Index 3" = FIELD("Index 3"),
                                                                            "Index 4" = FIELD("Index 4"),
                                                                            "Index 5" = FIELD("Index 5"),
                                                                            "Index 6" = FIELD("Index 6"),
                                                                            Date = FIELD(DateFilter),
                                                                            Fixed = FIELD(Fixed)));
            Caption = 'Plan Qty. Sale';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2130; "Plan Menge Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Qty. Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                  "Index 1" = FIELD("Index 1"),
                                                                                  "Index 2" = FIELD("Index 2"),
                                                                                  "Index 3" = FIELD("Index 3"),
                                                                                  "Index 4" = FIELD("Index 4"),
                                                                                  "Index 5" = FIELD("Index 5"),
                                                                                  "Index 6" = FIELD("Index 6"),
                                                                                  Date = FIELD(DateFilter),
                                                                                  Fixed = FIELD(Fixed)));
            Caption = 'Plan Qty. Init. Inv.';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2135; "Plan Menge Endbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Qty. Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                    "Index 1" = FIELD("Index 1"),
                                                                                    "Index 2" = FIELD("Index 2"),
                                                                                    "Index 3" = FIELD("Index 3"),
                                                                                    "Index 4" = FIELD("Index 4"),
                                                                                    "Index 5" = FIELD("Index 5"),
                                                                                    "Index 6" = FIELD("Index 6"),
                                                                                    Date = FIELD(DateFilter),
                                                                                    Fixed = FIELD(Fixed)));
            Caption = 'Plan Cost Closing Inv.';
            Description = 'Planning Value Cube';
            FieldClass = FlowField;
        }
        field(2150; "Plan Menge WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Qty. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                "Index 1" = FIELD("Index 1"),
                                                                                "Index 2" = FIELD("Index 2"),
                                                                                "Index 3" = FIELD("Index 3"),
                                                                                "Index 4" = FIELD("Index 4"),
                                                                                "Index 5" = FIELD("Index 5"),
                                                                                "Index 6" = FIELD("Index 6"),
                                                                                Date = FIELD(DateFilter),
                                                                                Fixed = FIELD(Fixed)));
            Caption = 'Plan Qty. Purchase';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2210; "Plan EK Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Cost of Sales" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                "Index 1" = FIELD("Index 1"),
                                                                                "Index 2" = FIELD("Index 2"),
                                                                                "Index 3" = FIELD("Index 3"),
                                                                                "Index 4" = FIELD("Index 4"),
                                                                                "Index 5" = FIELD("Index 5"),
                                                                                "Index 6" = FIELD("Index 6"),
                                                                                Date = FIELD(DateFilter),
                                                                                Fixed = FIELD(Fixed)));
            Caption = 'Plan Cost of Sales';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2230; "Plan EK Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Cost Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                  "Index 1" = FIELD("Index 1"),
                                                                                  "Index 2" = FIELD("Index 2"),
                                                                                  "Index 3" = FIELD("Index 3"),
                                                                                  "Index 4" = FIELD("Index 4"),
                                                                                  "Index 5" = FIELD("Index 5"),
                                                                                  "Index 6" = FIELD("Index 6"),
                                                                                  Date = FIELD(DateFilter),
                                                                                  Fixed = FIELD(Fixed)));
            Caption = 'Plan Cost Init. Inv.';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2235; "Plan EK Endbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Cost Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                    "Index 1" = FIELD("Index 1"),
                                                                                    "Index 2" = FIELD("Index 2"),
                                                                                    "Index 3" = FIELD("Index 3"),
                                                                                    "Index 4" = FIELD("Index 4"),
                                                                                    "Index 5" = FIELD("Index 5"),
                                                                                    "Index 6" = FIELD("Index 6"),
                                                                                    Date = FIELD(DateFilter),
                                                                                    Fixed = FIELD(Fixed)));
            Caption = 'Plan Cost Closing Inv.';
            Description = 'Planning Value Cube';
            FieldClass = FlowField;
        }
        field(2250; "Plan EK WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Cost Am. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                    "Index 1" = FIELD("Index 1"),
                                                                                    "Index 2" = FIELD("Index 2"),
                                                                                    "Index 3" = FIELD("Index 3"),
                                                                                    "Index 4" = FIELD("Index 4"),
                                                                                    "Index 5" = FIELD("Index 5"),
                                                                                    "Index 6" = FIELD("Index 6"),
                                                                                    Date = FIELD(DateFilter),
                                                                                    Fixed = FIELD(Fixed)));
            Caption = 'Plan Cost Val. Purchase';
            Description = 'Planning Value Cube';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2251; "Plan EK Limit 1"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Purch. Limit 1" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                 "Index 1" = FIELD("Index 1"),
                                                                                 "Index 2" = FIELD("Index 2"),
                                                                                 "Index 3" = FIELD("Index 3"),
                                                                                 "Index 4" = FIELD("Index 4"),
                                                                                 "Index 5" = FIELD("Index 5"),
                                                                                 "Index 6" = FIELD("Index 6"),
                                                                                 Date = FIELD(DateFilter),
                                                                                 Fixed = FIELD(Fixed)));
            Caption = 'Plan Cost Val. Purchase';
            Description = 'Planning Value Cube, BEDAV ASH 130123';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2252; "Plan EK Limit 2"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Purch. Limit 2" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                 "Index 1" = FIELD("Index 1"),
                                                                                 "Index 2" = FIELD("Index 2"),
                                                                                 "Index 3" = FIELD("Index 3"),
                                                                                 "Index 4" = FIELD("Index 4"),
                                                                                 "Index 5" = FIELD("Index 5"),
                                                                                 "Index 6" = FIELD("Index 6"),
                                                                                 Date = FIELD(DateFilter),
                                                                                 Fixed = FIELD(Fixed)));
            Description = 'Planning Value Cube, BEDAV ASH 130123';
            FieldClass = FlowField;
        }
        field(2253; "Plan EK Limit 3"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Purch. Limit 3" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                 "Index 1" = FIELD("Index 1"),
                                                                                 "Index 2" = FIELD("Index 2"),
                                                                                 "Index 3" = FIELD("Index 3"),
                                                                                 "Index 4" = FIELD("Index 4"),
                                                                                 "Index 5" = FIELD("Index 5"),
                                                                                 "Index 6" = FIELD("Index 6"),
                                                                                 Date = FIELD(DateFilter),
                                                                                 Fixed = FIELD(Fixed)));
            Description = 'Planning Value Cube, BEDAV ASH 130123';
            FieldClass = FlowField;
        }
        field(2254; "Plan EK Limit 4"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Purch. Limit 4" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                 "Index 1" = FIELD("Index 1"),
                                                                                 "Index 2" = FIELD("Index 2"),
                                                                                 "Index 3" = FIELD("Index 3"),
                                                                                 "Index 4" = FIELD("Index 4"),
                                                                                 "Index 5" = FIELD("Index 5"),
                                                                                 "Index 6" = FIELD("Index 6"),
                                                                                 Date = FIELD(DateFilter),
                                                                                 Fixed = FIELD(Fixed)));
            Description = 'Planning Value Cube, BEDAV ASH 130123';
            FieldClass = FlowField;
        }
        field(2255; "Plan EK Limit 5"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Purch. Limit 5" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                 "Index 1" = FIELD("Index 1"),
                                                                                 "Index 2" = FIELD("Index 2"),
                                                                                 "Index 3" = FIELD("Index 3"),
                                                                                 "Index 4" = FIELD("Index 4"),
                                                                                 "Index 5" = FIELD("Index 5"),
                                                                                 "Index 6" = FIELD("Index 6"),
                                                                                 Date = FIELD(DateFilter),
                                                                                 Fixed = FIELD(Fixed)));
            Description = 'Planning Value Cube, BEDAV ASH 130123';
            FieldClass = FlowField;
        }
        field(2295; "Plan EK Freies Limit"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Free Purchase Limit" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                 "Index 1" = FIELD("Index 1"),
                                                                                 "Index 2" = FIELD("Index 2"),
                                                                                 "Index 3" = FIELD("Index 3"),
                                                                                 "Index 4" = FIELD("Index 4"),
                                                                                 "Index 5" = FIELD("Index 5"),
                                                                                 "Index 6" = FIELD("Index 6"),
                                                                                 Date = FIELD(DateFilter)));
            Caption = 'Open To Buy';
            Description = 'Planning Value Cube';
            FieldClass = FlowField;
        }
        field(3000; "Proj. Sales Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Proj. Sales Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Date = FIELD(DateFilter)));
            Caption = 'Proj. Sales Closing Inv.';
            Description = 'Planning Value Cube, BEDAV ASH 140905';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3001; "Proj. Cost Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Proj. Cost Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter)));
            Caption = 'Proj. Cost Closing Inv.';
            Description = 'Planning Value Cube, BEDAV ASH 140905';
            FieldClass = FlowField;
        }
        field(3002; "Proj. Qty. Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Proj. Qty. Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter)));
            Caption = 'Proj. Qty. Closing Inv.';
            Description = 'Planning Value Cube, BEDAV ASH 140905';
            FieldClass = FlowField;
        }
        field(3003; "Proj. Sales Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Proj. Sales Amount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                "Index 1" = FIELD("Index 1"),
                                                                                "Index 2" = FIELD("Index 2"),
                                                                                "Index 3" = FIELD("Index 3"),
                                                                                "Index 4" = FIELD("Index 4"),
                                                                                "Index 5" = FIELD("Index 5"),
                                                                                "Index 6" = FIELD("Index 6"),
                                                                                Date = FIELD(DateFilter)));
            Caption = 'Proj. Sales Amount';
            Description = 'Planning Value Cube, BEDAV ASH 140905';
            FieldClass = FlowField;
        }
        field(4000; "Plan Target Sales Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Sales Amount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Date = FIELD(DateFilter)));
            Caption = 'Plan Target Sales Amount';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4001; "Plan Target Discount"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Discount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                  "Index 1" = FIELD("Index 1"),
                                                                                  "Index 2" = FIELD("Index 2"),
                                                                                  "Index 3" = FIELD("Index 3"),
                                                                                  "Index 4" = FIELD("Index 4"),
                                                                                  "Index 5" = FIELD("Index 5"),
                                                                                  "Index 6" = FIELD("Index 6"),
                                                                                  Date = FIELD(DateFilter)));
            Caption = 'Plan Target Discount';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4003; "Plan Target G.S.P. Reduction"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target G.S.P. Reduction" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                          "Index 1" = FIELD("Index 1"),
                                                                                          "Index 2" = FIELD("Index 2"),
                                                                                          "Index 3" = FIELD("Index 3"),
                                                                                          "Index 4" = FIELD("Index 4"),
                                                                                          "Index 5" = FIELD("Index 5"),
                                                                                          "Index 6" = FIELD("Index 6"),
                                                                                          Date = FIELD(DateFilter)));
            Caption = 'Plan Target G.S.P. Reduction';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4004; "Plan Target Sal. Am. Purch."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Sal. Am. Purch." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                         "Index 1" = FIELD("Index 1"),
                                                                                         "Index 2" = FIELD("Index 2"),
                                                                                         "Index 3" = FIELD("Index 3"),
                                                                                         "Index 4" = FIELD("Index 4"),
                                                                                         "Index 5" = FIELD("Index 5"),
                                                                                         "Index 6" = FIELD("Index 6"),
                                                                                         Date = FIELD(DateFilter)));
            Caption = 'Plan Target Sal. Am. Purch.';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4005; "Plan Target Sales Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Sales Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                          "Index 1" = FIELD("Index 1"),
                                                                                          "Index 2" = FIELD("Index 2"),
                                                                                          "Index 3" = FIELD("Index 3"),
                                                                                          "Index 4" = FIELD("Index 4"),
                                                                                          "Index 5" = FIELD("Index 5"),
                                                                                          "Index 6" = FIELD("Index 6"),
                                                                                          Date = FIELD(DateFilter)));
            Caption = 'Plan Target Sales Init. Inv.';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4006; "Plan Target Sales Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Sales Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                            "Index 1" = FIELD("Index 1"),
                                                                                            "Index 2" = FIELD("Index 2"),
                                                                                            "Index 3" = FIELD("Index 3"),
                                                                                            "Index 4" = FIELD("Index 4"),
                                                                                            "Index 5" = FIELD("Index 5"),
                                                                                            "Index 6" = FIELD("Index 6"),
                                                                                            Date = FIELD(DateFilter)));
            Caption = 'Plan Target Sales Closing Inv.';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4007; "Plan Target Sales Am. Net"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Sales Am. Net" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Plan Target Sales Am. Net';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4008; "Plan Target Discount Net"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Discount Net" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Date = FIELD(DateFilter)));
            Caption = 'Plan Target Discount Net';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4010; "Plan Target Cost of Sales"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Cost of Sales" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Plan Target Cost of Sales';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4011; "Plan Target Cost Am. Purch."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Cost Am. Purch." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                         "Index 1" = FIELD("Index 1"),
                                                                                         "Index 2" = FIELD("Index 2"),
                                                                                         "Index 3" = FIELD("Index 3"),
                                                                                         "Index 4" = FIELD("Index 4"),
                                                                                         "Index 5" = FIELD("Index 5"),
                                                                                         "Index 6" = FIELD("Index 6"),
                                                                                         Date = FIELD(DateFilter)));
            Caption = 'Plan Target Cost Am. Purch.';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4012; "Plan Target Cost Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Cost Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                         "Index 1" = FIELD("Index 1"),
                                                                                         "Index 2" = FIELD("Index 2"),
                                                                                         "Index 3" = FIELD("Index 3"),
                                                                                         "Index 4" = FIELD("Index 4"),
                                                                                         "Index 5" = FIELD("Index 5"),
                                                                                         "Index 6" = FIELD("Index 6"),
                                                                                         Date = FIELD(DateFilter)));
            Caption = 'Plan Target Cost Init. Inv.';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4013; "Plan Target Cost Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Cost Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                           "Index 1" = FIELD("Index 1"),
                                                                                           "Index 2" = FIELD("Index 2"),
                                                                                           "Index 3" = FIELD("Index 3"),
                                                                                           "Index 4" = FIELD("Index 4"),
                                                                                           "Index 5" = FIELD("Index 5"),
                                                                                           "Index 6" = FIELD("Index 6"),
                                                                                           Date = FIELD(DateFilter)));
            Caption = 'Plan Target Cost Closing Inv.';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4014; "Plan Target Purch. Limit 1"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Purch. Limit 1" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                        "Index 1" = FIELD("Index 1"),
                                                                                        "Index 2" = FIELD("Index 2"),
                                                                                        "Index 3" = FIELD("Index 3"),
                                                                                        "Index 4" = FIELD("Index 4"),
                                                                                        "Index 5" = FIELD("Index 5"),
                                                                                        "Index 6" = FIELD("Index 6"),
                                                                                        Date = FIELD(DateFilter)));
            Caption = 'Plan Target Purch. Limit 1';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4015; "Plan Target Purch. Limit 2"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Purch. Limit 2" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                        "Index 1" = FIELD("Index 1"),
                                                                                        "Index 2" = FIELD("Index 2"),
                                                                                        "Index 3" = FIELD("Index 3"),
                                                                                        "Index 4" = FIELD("Index 4"),
                                                                                        "Index 5" = FIELD("Index 5"),
                                                                                        "Index 6" = FIELD("Index 6"),
                                                                                        Date = FIELD(DateFilter)));
            Caption = 'Plan Target Purch. Limit 2';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4016; "Plan Target Purch. Limit 3"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Purch. Limit 3" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                        "Index 1" = FIELD("Index 1"),
                                                                                        "Index 2" = FIELD("Index 2"),
                                                                                        "Index 3" = FIELD("Index 3"),
                                                                                        "Index 4" = FIELD("Index 4"),
                                                                                        "Index 5" = FIELD("Index 5"),
                                                                                        "Index 6" = FIELD("Index 6"),
                                                                                        Date = FIELD(DateFilter)));
            Caption = 'Plan Target Purch. Limit 3';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4017; "Plan Target Purch. Limit 4"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Purch. Limit 4" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                        "Index 1" = FIELD("Index 1"),
                                                                                        "Index 2" = FIELD("Index 2"),
                                                                                        "Index 3" = FIELD("Index 3"),
                                                                                        "Index 4" = FIELD("Index 4"),
                                                                                        "Index 5" = FIELD("Index 5"),
                                                                                        "Index 6" = FIELD("Index 6"),
                                                                                        Date = FIELD(DateFilter)));
            Caption = 'Plan Target Purch. Limit 4';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4018; "Plan Target Purch. Limit 5"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Purch. Limit 5" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                        "Index 1" = FIELD("Index 1"),
                                                                                        "Index 2" = FIELD("Index 2"),
                                                                                        "Index 3" = FIELD("Index 3"),
                                                                                        "Index 4" = FIELD("Index 4"),
                                                                                        "Index 5" = FIELD("Index 5"),
                                                                                        "Index 6" = FIELD("Index 6"),
                                                                                        Date = FIELD(DateFilter)));
            Caption = 'Plan Target Purch. Limit 5';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4020; "Plan Target Qty. Sale"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Qty. Sale" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                   "Index 1" = FIELD("Index 1"),
                                                                                   "Index 2" = FIELD("Index 2"),
                                                                                   "Index 3" = FIELD("Index 3"),
                                                                                   "Index 4" = FIELD("Index 4"),
                                                                                   "Index 5" = FIELD("Index 5"),
                                                                                   "Index 6" = FIELD("Index 6"),
                                                                                   Date = FIELD(DateFilter)));
            Caption = 'Plan Target Qty. Sale';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4021; "Plan Target Qty. Purchase"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Qty. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Plan Target Qty. Purchase';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4022; "Plan Target Qty. Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Qty. Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                         "Index 1" = FIELD("Index 1"),
                                                                                         "Index 2" = FIELD("Index 2"),
                                                                                         "Index 3" = FIELD("Index 3"),
                                                                                         "Index 4" = FIELD("Index 4"),
                                                                                         "Index 5" = FIELD("Index 5"),
                                                                                         "Index 6" = FIELD("Index 6"),
                                                                                         Date = FIELD(DateFilter)));
            Caption = 'Plan Target Qty. Init. Inv.';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(4023; "Plan Target Qty. Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Planning Value Cube"."Plan Target Qty. Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                           "Index 1" = FIELD("Index 1"),
                                                                                           "Index 2" = FIELD("Index 2"),
                                                                                           "Index 3" = FIELD("Index 3"),
                                                                                           "Index 4" = FIELD("Index 4"),
                                                                                           "Index 5" = FIELD("Index 5"),
                                                                                           "Index 6" = FIELD("Index 6"),
                                                                                           Date = FIELD(DateFilter)));
            Caption = 'Plan Target Qty. Closing Inv.';
            Description = 'Planning Value Cube - Vorgabe';
            FieldClass = FlowField;
        }
        field(5010; "Vgl. VK Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Sales Amount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                "Index 1" = FIELD("Index 1"),
                                                                                "Index 2" = FIELD("Index 2"),
                                                                                "Index 3" = FIELD("Index 3"),
                                                                                "Index 4" = FIELD("Index 4"),
                                                                                "Index 5" = FIELD("Index 5"),
                                                                                "Index 6" = FIELD("Index 6"),
                                                                                Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Amount';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5011; "Ref. Sales Amount Net"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Sales Amount Net" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                    "Index 1" = FIELD("Index 1"),
                                                                                    "Index 2" = FIELD("Index 2"),
                                                                                    "Index 3" = FIELD("Index 3"),
                                                                                    "Index 4" = FIELD("Index 4"),
                                                                                    "Index 5" = FIELD("Index 5"),
                                                                                    "Index 6" = FIELD("Index 6"),
                                                                                    Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Amount Net';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5020; "Vgl. VK Rabatt"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Sal. Am. Discount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter)));
            Caption = 'Ref. Sal. Am. Depreciation';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5021; "Vgl. VK Rabatt Netto"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Discount Net" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                "Index 1" = FIELD("Index 1"),
                                                                                "Index 2" = FIELD("Index 2"),
                                                                                "Index 3" = FIELD("Index 3"),
                                                                                "Index 4" = FIELD("Index 4"),
                                                                                "Index 5" = FIELD("Index 5"),
                                                                                "Index 6" = FIELD("Index 6"),
                                                                                Date = FIELD(DateFilter)));
            Caption = 'Vgl. VK Rabatt Netto';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5030; "Vgl. VK Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Sales Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                    "Index 1" = FIELD("Index 1"),
                                                                                    "Index 2" = FIELD("Index 2"),
                                                                                    "Index 3" = FIELD("Index 3"),
                                                                                    "Index 4" = FIELD("Index 4"),
                                                                                    "Index 5" = FIELD("Index 5"),
                                                                                    "Index 6" = FIELD("Index 6"),
                                                                                    Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Init. Inv.';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5035; "Vgl. VK Endbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Sales Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Closing Inv.';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5040; "Vgl. VK Abschrift"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Gross Sales Pr. Reduction" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                             "Index 1" = FIELD("Index 1"),
                                                                                             "Index 2" = FIELD("Index 2"),
                                                                                             "Index 3" = FIELD("Index 3"),
                                                                                             "Index 4" = FIELD("Index 4"),
                                                                                             "Index 5" = FIELD("Index 5"),
                                                                                             "Index 6" = FIELD("Index 6"),
                                                                                             Date = FIELD(DateFilter)));
            Caption = 'Ref. GSPR Amount';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5050; "Vgl. VK WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Sales Am. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Am. Purchase';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5070; "Vgl. Menge Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Qty. Sale" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                             "Index 1" = FIELD("Index 1"),
                                                                             "Index 2" = FIELD("Index 2"),
                                                                             "Index 3" = FIELD("Index 3"),
                                                                             "Index 4" = FIELD("Index 4"),
                                                                             "Index 5" = FIELD("Index 5"),
                                                                             "Index 6" = FIELD("Index 6"),
                                                                             Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Sale';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5080; "Vgl. Menge Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Qty. Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                   "Index 1" = FIELD("Index 1"),
                                                                                   "Index 2" = FIELD("Index 2"),
                                                                                   "Index 3" = FIELD("Index 3"),
                                                                                   "Index 4" = FIELD("Index 4"),
                                                                                   "Index 5" = FIELD("Index 5"),
                                                                                   "Index 6" = FIELD("Index 6"),
                                                                                   Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Init. Inv.';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5085; "Vgl. Menge Endbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Qty. Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Closing Inv.';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5090; "Vgl. Menge WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Qty. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                 "Index 1" = FIELD("Index 1"),
                                                                                 "Index 2" = FIELD("Index 2"),
                                                                                 "Index 3" = FIELD("Index 3"),
                                                                                 "Index 4" = FIELD("Index 4"),
                                                                                 "Index 5" = FIELD("Index 5"),
                                                                                 "Index 6" = FIELD("Index 6"),
                                                                                 Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Purchase';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5110; "Vgl. EK Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Cost of Sales" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                 "Index 1" = FIELD("Index 1"),
                                                                                 "Index 2" = FIELD("Index 2"),
                                                                                 "Index 3" = FIELD("Index 3"),
                                                                                 "Index 4" = FIELD("Index 4"),
                                                                                 "Index 5" = FIELD("Index 5"),
                                                                                 "Index 6" = FIELD("Index 6"),
                                                                                 Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost of Sales';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5120; "Vgl. EK Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Cost Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                   "Index 1" = FIELD("Index 1"),
                                                                                   "Index 2" = FIELD("Index 2"),
                                                                                   "Index 3" = FIELD("Index 3"),
                                                                                   "Index 4" = FIELD("Index 4"),
                                                                                   "Index 5" = FIELD("Index 5"),
                                                                                   "Index 6" = FIELD("Index 6"),
                                                                                   Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost Init. Inv.';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5125; "Vgl. EK Endbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Cost Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost Closing Inv.';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5130; "Vgl. EK WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Ref. Cost Val. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost Val. Purchase';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5200; "Vgl. Menge off. Best."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Purch. Order Outst. Qty." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Orders';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5210; "Vgl. VK off. Best."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Purch. Order Outst. Amt." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Orders';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5220; "Vgl. EK off. Best."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Purch. Order Outst. Amt. Net." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                            "Index 1" = FIELD("Index 1"),
                                                                                            "Index 2" = FIELD("Index 2"),
                                                                                            "Index 3" = FIELD("Index 3"),
                                                                                            "Index 4" = FIELD("Index 4"),
                                                                                            "Index 5" = FIELD("Index 5"),
                                                                                            "Index 6" = FIELD("Index 6"),
                                                                                            Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost Orders';
            Description = 'Reference Value Cube - Vorjahr';
            FieldClass = FlowField;
        }
        field(5501; "Actual Sales Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Sales Amount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                  "Index 1" = FIELD("Index 1"),
                                                                                  "Index 2" = FIELD("Index 2"),
                                                                                  "Index 3" = FIELD("Index 3"),
                                                                                  "Index 4" = FIELD("Index 4"),
                                                                                  "Index 5" = FIELD("Index 5"),
                                                                                  "Index 6" = FIELD("Index 6"),
                                                                                  Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Amount';
            DecimalPlaces = 0 : 5;
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5502; "Actual Sales Amount Net"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Sales Amount Net" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Amount Net';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5503; "Actual Sal. Am. Discount"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Sal. Am. Discount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Ref. Sal. Am. Discount';
            DecimalPlaces = 0 : 5;
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5504; "Actual Discount Net"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Discount Net" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                  "Index 1" = FIELD("Index 1"),
                                                                                  "Index 2" = FIELD("Index 2"),
                                                                                  "Index 3" = FIELD("Index 3"),
                                                                                  "Index 4" = FIELD("Index 4"),
                                                                                  "Index 5" = FIELD("Index 5"),
                                                                                  "Index 6" = FIELD("Index 6"),
                                                                                  Date = FIELD(DateFilter)));
            Caption = 'Ref. Discount Net';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5505; "Actual Sales Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Sales Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Init. Inv.';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5506; "Actual Sales Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Sales Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                        "Index 1" = FIELD("Index 1"),
                                                                                        "Index 2" = FIELD("Index 2"),
                                                                                        "Index 3" = FIELD("Index 3"),
                                                                                        "Index 4" = FIELD("Index 4"),
                                                                                        "Index 5" = FIELD("Index 5"),
                                                                                        "Index 6" = FIELD("Index 6"),
                                                                                        Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Closing Inv.';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5507; "Actual Gross Sales Pr. Red."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Gross Sales Pr. Red." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                          "Index 1" = FIELD("Index 1"),
                                                                                          "Index 2" = FIELD("Index 2"),
                                                                                          "Index 3" = FIELD("Index 3"),
                                                                                          "Index 4" = FIELD("Index 4"),
                                                                                          "Index 5" = FIELD("Index 5"),
                                                                                          "Index 6" = FIELD("Index 6"),
                                                                                          Date = FIELD(DateFilter)));
            Caption = 'Ref. Gross Sales Pr. Reduction';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5508; "Actual Sales Am. Purchase"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Sales Am. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                        "Index 1" = FIELD("Index 1"),
                                                                                        "Index 2" = FIELD("Index 2"),
                                                                                        "Index 3" = FIELD("Index 3"),
                                                                                        "Index 4" = FIELD("Index 4"),
                                                                                        "Index 5" = FIELD("Index 5"),
                                                                                        "Index 6" = FIELD("Index 6"),
                                                                                        Date = FIELD(DateFilter)));
            Caption = 'Ref. Sales Am. Purchase';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5509; "Actual Qty. Sale"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Qty. Sale" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                               "Index 1" = FIELD("Index 1"),
                                                                               "Index 2" = FIELD("Index 2"),
                                                                               "Index 3" = FIELD("Index 3"),
                                                                               "Index 4" = FIELD("Index 4"),
                                                                               "Index 5" = FIELD("Index 5"),
                                                                               "Index 6" = FIELD("Index 6"),
                                                                               Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Sale';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5510; "Actual Qty. Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Qty. Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Init. Inv.';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5511; "Actual Qty. Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Qty. Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Closing Inv.';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5512; "Actual Qty. Purchase"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Qty. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                   "Index 1" = FIELD("Index 1"),
                                                                                   "Index 2" = FIELD("Index 2"),
                                                                                   "Index 3" = FIELD("Index 3"),
                                                                                   "Index 4" = FIELD("Index 4"),
                                                                                   "Index 5" = FIELD("Index 5"),
                                                                                   "Index 6" = FIELD("Index 6"),
                                                                                   Date = FIELD(DateFilter)));
            Caption = 'Ref. Qty. Purchase';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5513; "Actual Cost of Sales"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Cost of Sales" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                   "Index 1" = FIELD("Index 1"),
                                                                                   "Index 2" = FIELD("Index 2"),
                                                                                   "Index 3" = FIELD("Index 3"),
                                                                                   "Index 4" = FIELD("Index 4"),
                                                                                   "Index 5" = FIELD("Index 5"),
                                                                                   "Index 6" = FIELD("Index 6"),
                                                                                   Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost of Sales';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5514; "Actual Cost Init. Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Cost Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                     "Index 1" = FIELD("Index 1"),
                                                                                     "Index 2" = FIELD("Index 2"),
                                                                                     "Index 3" = FIELD("Index 3"),
                                                                                     "Index 4" = FIELD("Index 4"),
                                                                                     "Index 5" = FIELD("Index 5"),
                                                                                     "Index 6" = FIELD("Index 6"),
                                                                                     Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost Init. Inv.';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5515; "Actual Cost Closing Inv."; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Cost Closing Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost Closing Inv.';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(5516; "Actual Cost Am. Purchase"; Decimal)
        {

            CalcFormula = Sum("BET FN Reference Value Cube"."Actual Cost Am. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                       "Index 1" = FIELD("Index 1"),
                                                                                       "Index 2" = FIELD("Index 2"),
                                                                                       "Index 3" = FIELD("Index 3"),
                                                                                       "Index 4" = FIELD("Index 4"),
                                                                                       "Index 5" = FIELD("Index 5"),
                                                                                       "Index 6" = FIELD("Index 6"),
                                                                                       Date = FIELD(DateFilter)));
            Caption = 'Ref. Cost Val. Purchase';
            Description = 'Reference Value Cube - Ist';
            FieldClass = FlowField;
        }
        field(8000; "View Plan VK Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Sales Amount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                         "Planning Document Level" = FIELD("Planning Document Level"),
                                                                         Date = FIELD(DateFilter),
                                                                         "Index 1" = FIELD("Index 1"),
                                                                         "Index 2" = FIELD("Index 2"),
                                                                         "Index 3" = FIELD("Index 3"),
                                                                         "Index 4" = FIELD("Index 4"),
                                                                         "Index 5" = FIELD("Index 5"),
                                                                         "Index 6" = FIELD("Index 6"),
                                                                         Fixed = FIELD(Fixed)));
            Caption = 'View Plan Sales Amount';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8001; "View Plan VK Rabatt"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Sales Discount" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                           "Planning Document Level" = FIELD("Planning Document Level"),
                                                                           Date = FIELD(DateFilter),
                                                                           "Index 1" = FIELD("Index 1"),
                                                                           "Index 2" = FIELD("Index 2"),
                                                                           "Index 3" = FIELD("Index 3"),
                                                                           "Index 4" = FIELD("Index 4"),
                                                                           "Index 5" = FIELD("Index 5"),
                                                                           "Index 6" = FIELD("Index 6"),
                                                                           Fixed = FIELD(Fixed)));
            Caption = 'View Plan Sal. Am. Depreciation';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8002; "View Plan VK Abschrift"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Gross Sales Pr. Reduction" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                                      "Planning Document Level" = FIELD("Planning Document Level"),
                                                                                      Date = FIELD(DateFilter),
                                                                                      "Index 1" = FIELD("Index 1"),
                                                                                      "Index 2" = FIELD("Index 2"),
                                                                                      "Index 3" = FIELD("Index 3"),
                                                                                      "Index 4" = FIELD("Index 4"),
                                                                                      "Index 5" = FIELD("Index 5"),
                                                                                      "Index 6" = FIELD("Index 6"),
                                                                                      Fixed = FIELD(Fixed)));
            Caption = 'View Plan GSPR Amount';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8003; "View Plan VK WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Sales Am. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                               "Planning Document Level" = FIELD("Planning Document Level"),
                                                                               Date = FIELD(DateFilter),
                                                                               "Index 1" = FIELD("Index 1"),
                                                                               "Index 2" = FIELD("Index 2"),
                                                                               "Index 3" = FIELD("Index 3"),
                                                                               "Index 4" = FIELD("Index 4"),
                                                                               "Index 5" = FIELD("Index 5"),
                                                                               "Index 6" = FIELD("Index 6"),
                                                                               Fixed = FIELD(Fixed)));
            Caption = 'View Plan Sales Am. Purchase';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8005; "View Plan Menge Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Qty. Sale" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                      "Planning Document Level" = FIELD("Planning Document Level"),
                                                                      Date = FIELD(DateFilter),
                                                                      "Index 1" = FIELD("Index 1"),
                                                                      "Index 2" = FIELD("Index 2"),
                                                                      "Index 3" = FIELD("Index 3"),
                                                                      "Index 4" = FIELD("Index 4"),
                                                                      "Index 5" = FIELD("Index 5"),
                                                                      "Index 6" = FIELD("Index 6"),
                                                                      Fixed = FIELD(Fixed)));
            Caption = 'View Plan Qty. Sale';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8006; "View Plan Menge WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Qty. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                          "Planning Document Level" = FIELD("Planning Document Level"),
                                                                          Date = FIELD(DateFilter),
                                                                          "Index 1" = FIELD("Index 1"),
                                                                          "Index 2" = FIELD("Index 2"),
                                                                          "Index 3" = FIELD("Index 3"),
                                                                          "Index 4" = FIELD("Index 4"),
                                                                          "Index 5" = FIELD("Index 5"),
                                                                          "Index 6" = FIELD("Index 6"),
                                                                          Fixed = FIELD(Fixed)));
            Caption = 'View Plan Qty. Purchase';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8008; "View Plan EK Umsatz"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Cost of Sales" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                          "Planning Document Level" = FIELD("Planning Document Level"),
                                                                          Date = FIELD(DateFilter),
                                                                          "Index 1" = FIELD("Index 1"),
                                                                          "Index 2" = FIELD("Index 2"),
                                                                          "Index 3" = FIELD("Index 3"),
                                                                          "Index 4" = FIELD("Index 4"),
                                                                          "Index 5" = FIELD("Index 5"),
                                                                          "Index 6" = FIELD("Index 6"),
                                                                          Fixed = FIELD(Fixed)));
            Caption = 'View Plan Cost of Sales';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8009; "View Plan EK WE (Limit)"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Cost Am. Purchase" WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                              "Planning Document Level" = FIELD("Planning Document Level"),
                                                                              Date = FIELD(DateFilter),
                                                                              "Index 1" = FIELD("Index 1"),
                                                                              "Index 2" = FIELD("Index 2"),
                                                                              "Index 3" = FIELD("Index 3"),
                                                                              "Index 4" = FIELD("Index 4"),
                                                                              "Index 5" = FIELD("Index 5"),
                                                                              "Index 6" = FIELD("Index 6"),
                                                                              Fixed = FIELD(Fixed)));
            Caption = 'View Plan Cost Val. Purchase';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8011; "View Plan VK Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Sales Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                             "Planning Document Level" = FIELD("Planning Document Level"),
                                                                             Date = FIELD(DateFilter),
                                                                             "Index 1" = FIELD("Index 1"),
                                                                             "Index 2" = FIELD("Index 2"),
                                                                             "Index 3" = FIELD("Index 3"),
                                                                             "Index 4" = FIELD("Index 4"),
                                                                             "Index 5" = FIELD("Index 5"),
                                                                             "Index 6" = FIELD("Index 6"),
                                                                             Fixed = FIELD(Fixed)));
            Caption = 'View Plan Sales Init. Inv.';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8012; "View Plan EK Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Cost Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                            "Planning Document Level" = FIELD("Planning Document Level"),
                                                                            Date = FIELD(DateFilter),
                                                                            "Index 1" = FIELD("Index 1"),
                                                                            "Index 2" = FIELD("Index 2"),
                                                                            "Index 3" = FIELD("Index 3"),
                                                                            "Index 4" = FIELD("Index 4"),
                                                                            "Index 5" = FIELD("Index 5"),
                                                                            "Index 6" = FIELD("Index 6"),
                                                                            Fixed = FIELD(Fixed)));
            Caption = 'View Plan Cost Init. Inv.';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
        field(8013; "View Plan Menge Anfangsbestand"; Decimal)
        {

            CalcFormula = Sum("BET FN Planning View"."Plan Qty. Init. Inv." WHERE("Planning Document No." = FIELD("Planning Document No."),
                                                                            "Planning Document Level" = FIELD("Planning Document Level"),
                                                                            Date = FIELD(DateFilter),
                                                                            "Index 1" = FIELD("Index 1"),
                                                                            "Index 2" = FIELD("Index 2"),
                                                                            "Index 3" = FIELD("Index 3"),
                                                                            "Index 4" = FIELD("Index 4"),
                                                                            "Index 5" = FIELD("Index 5"),
                                                                            "Index 6" = FIELD("Index 6"),
                                                                            Fixed = FIELD(Fixed)));
            Caption = 'View Plan Qty. Init. Inv.';
            Description = 'Planning View';
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; Index)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

