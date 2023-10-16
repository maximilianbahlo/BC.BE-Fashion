/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
table 5407606 "BET FN In Season Ctrlg Mtx"
{
    // ML FD 10.04.12 aus JF
    // ML CZ 21.08.12 Einfügen der Spalten "2Sales Qty. Last Calendar Week"
    //                                     "3Sales Qty. Last Calendar Week"
    //                                     "4Sales Qty. Last Calendar Week"
    //                                     "New Gr. Sales Price"
    // ML CZ 22.08.12 Code eingefügt in "Item No." - OnValidate
    //                                  "Item Category Code" - OnValidate
    //                                  "Vendor No." - OnValidate
    //                                  "Colour Code" - OnValidate
    //                Funktion "GetLastOrderNo" + "SkipGetLastOrderNo" eingefügt
    // 
    // ML CZ 23.08.12 Einfügen der Spalten "Shipment Cur. Month"
    //                                     "Shipment Next Month"
    //                                     "Shipment o.t.n. Month"
    //                                     "Shipment Foll. Month"
    // ML CZ 30.08.12 Einfügen "Purchase Area"
    // ML CZ 28.12.12 Feld 65220,65221 hinzugefügt
    // ML THK 08.01.13 Auch Bestellarchiv nach Artikelnr. durchsuchen
    // ML CZ 09.01.13 Field 65222 hinzugefügt
    // ML CZ 10.01.13 Field 65223 hinzugefügt
    // BEDAV SK 22.10.13 Neu Feld 65227 Warenannahmedatum
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna FD 04.09.18  - Merge JF/ML-Erweiterungen
    // beterna CLI 09.07.2019 #1318 Feld 116 "Last Order No." erweitert (Code10 > Code20)

    Caption = 'In-Season Controlling Matrix';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Editable = false;
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;

            trigger OnValidate()
            begin
                Item_GT.Get("Item No.");
                "Vendor Item No." := Item_GT."Vendor Item No.";
                "Vendor Item Description" := Item_GT."BET FN Vendor Item Description";
                "No. 2" := Item_GT."No. 2";
                Description := Item_GT.Description;
                Brand := Item_GT."BET FN Brand";
                NOS := Item_GT."BET FN NOS";
                //TODO "Ignore Item" := not Item_GT."In-Season Show Item Tracking";
                "Season Type" := Item_GT."BET FN Season Type";
                "Season Code" := Item_GT."BET FN Season";
                Validate("Vendor No.", Item_GT."Vendor No.");
                Validate("Item Category Code", Item_GT."Item Category Code");

                Clear(InSeasonControllingMgt_GC);
                if not SkipGetLastOrderNo_G then
                    "Last Order No." := InSeasonControllingMgt_GC.GetLastOrderNo("Item No.", "Colour Code");
            end;
        }
        field(3; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'beterna FD 04.09.18 Code10 => Code35';
            Editable = false;
            TableRelation = if ("Item No." = FILTER(<> '')) "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            begin
                if ColoursAssigned_GT.Get("Item No.", "Colour Code") then
                    "Colour Text" := ColoursAssigned_GT."Colour Description";

                Clear(InSeasonControllingMgt_GC);
                "Last Order No." := InSeasonControllingMgt_GC.GetLastOrderNo("Item No.", "Colour Code");
            end;
        }
        field(4; "Size Run Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = if ("Item No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5; Year; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Year';
            Editable = false;
        }
        field(6; "Calendar Week"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Calendar Week';
            Editable = false;
        }
        field(7; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Size,Item Category,Item,Item Colour,Item Size,Sales,Weekly Sales,Stock Turnover,Inventory,Starting Inventory,Spaceline';
            OptionMembers = Size,"Item Category",Item,"Item Colour","Item Size",Sales,"Weekly Sales","Stock Turnover",Inventory,"Starting Inventory",Spaceline;
        }
        field(9; Brand; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            Editable = false;
        }
        field(10; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Editable = false;
        }
        field(11; "From Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'From Date';
            Editable = false;
        }
        field(12; "To Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'To Date';
            Editable = false;
        }
        field(13; "Weekly Stock Turnover"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Weekly Stock Turnover';
            Editable = false;
        }
        field(14; "Total Sales Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Sales Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(15; "Total Starting Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Starting Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(16; "Total Ending Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Ending Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(17; "Cumulated Sales Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Cumulated Sales Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(18; "Colour Text"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = false;
        }
        field(19; "Total Stock Turnover"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Stock Turnover';
            Editable = false;
        }
        field(20; "Weekly Sales Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Weekly Sales Rate';
            Editable = false;
        }
        field(21; "No. of Branches with Inventory"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'No. of Branches with Inventory';
            Editable = false;
        }
        field(22; "Branch Receipts"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Branch Receipts';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(23; "Branch Ending Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Branch Ending Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(24; "Item Runtime Since"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Item Runtime Since';
            Editable = false;
        }
        field(25; "Total Receipts"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Receipts';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(26; "No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = ' beterna FD 04.09.18 Caption';
            Editable = false;
        }
        field(27; "Ignore Item"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Item';

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Reset();
                    Item_LT.Get("Item No.");
                    //TODO Item_LT.Validate("In-Season Show Item Tracking",not "Ignore Item");
                    Item_LT.Modify();
                end;
            end;
        }
        field(30; "First Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Receipt Date';
            Editable = false;
        }
        field(31; "First Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'First Gross Sales Price';
            Editable = false;
        }
        field(32; "First Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Reduction Date';
            Editable = false;
        }
        field(33; "Gr. Sales Pr. after first Red."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Gr. Sales Pr. after first Red.';
            Editable = false;
        }
        field(34; "Second Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Second Reduction Date';
            Editable = false;
        }
        field(35; "Gr. Sales Pr. after sec. Red."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Gr. Sales Pr. after sec. Red.';
            Editable = false;
        }
        field(36; "Current Gr. Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Current Gr. Sales Price';
            Editable = false;
        }
        field(37; "Sales Qty. Last Calendar Week"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sales Qty. Last Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(38; "Week No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Week No.';
            Editable = false;
        }
        field(39; "Sales Qty. Curr. Calendar Week"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sales Qty. Curr. Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(40; Restacked; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Restacked';
            Editable = false;
        }
        field(41; Reduced; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduced';
            Editable = false;
        }
        field(42; Ordered; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ordered';
            Editable = false;
        }
        field(43; NOS; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS';
            Editable = false;
        }
        field(44; "Item Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Item Status';
            Editable = false;
            OptionCaption = ' ,Test,Auslauf,Retoure,in Kommission';
            OptionMembers = " ",Test,Auslauf,Retoure,"in Kommission";
        }
        field(50; "Cumulated Starting Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Cumulated Starting Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(51; "Cumulated Ending Inventory"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Cumulated Ending Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(52; "No. of Calendar Weeks"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Calendar Weeks';
            Editable = false;
        }
        field(53; "Total Sales Rate"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Sales Rate';
        }
        field(54; "Current Rest Range in Weeks"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Akt. Restreichweite in Wochen';
        }
        field(55; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(56; "Vendor Item Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item Description';
        }
        field(57; "Released On Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Released On Commission';
            Editable = false;
        }
        field(58; "Reference Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Reference Price';
            Editable = false;
        }
        field(59; "Realized Calculation"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Realized Calculation';
            Editable = false;
        }
        field(60; "Transfer Receipt Qty. Branch"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Transfer Receipt Qty. Branch';
            DecimalPlaces = 0 : 5;
        }
        field(61; "Transfer Receipt Qty. Whse."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Transfer Receipt Qty. Whse.';
            DecimalPlaces = 0 : 5;
        }
        field(100; "In Gross Sales Price Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'In Gross Sales Price Reduction';
            Editable = false;
        }
        field(101; "In Inventory Restacking"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'In Inventory Restacking';
            Editable = false;
        }
        field(102; "Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            Editable = false;
            OptionCaption = 'Complete Year,Summer,Winter, ';
            OptionMembers = "Complete Year",Summer,Winter," ";
        }
        field(103; "Season Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(104; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if Vendor_GT.Get("Vendor No.") then begin
                    "Vendor Name" := Vendor_GT.Name;
                    "Vendor Country/Region Code" := Vendor_GT."Country/Region Code";
                end;
            end;
        }
        field(105; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";

            trigger OnValidate()
            begin
                ItemCategory_GT.Get("Item Category Code");
                "Main Waregroup" := ItemCategory_GT."BET FN Main Waregroup";
            end;
        }
        field(110; "2Sales Qty. Last Calendar Week"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2Sales Qty. Last Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(111; "3Sales Qty. Last Calendar Week"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3Sales Qty. Last Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(112; "4Sales Qty. Last Calendar Week"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4Sales Qty. Last Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(113; "New Gr. Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'New Gr. Sales Price';
        }
        field(114; "Vendor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Name';
            Editable = false;
        }
        field(115; "Vendor Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Source Country';
            Editable = false;
            TableRelation = "Country/Region";
        }
        field(116; "Last Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No.';
            Description = 'beterna CLI 09.07.2019 #1318';
            Editable = false;
        }
        field(117; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Editable = false;
        }
        field(118; "Purchase Amount Sales (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Amount (LCY)';
            Editable = false;
        }
        field(119; "Sales Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Amount (LCY)';
            Editable = false;
        }
        field(120; "Warehouse Ending Iventory"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Warehouse Ending Inventory';
            Editable = false;
        }
        field(121; "Last Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Receipt Date';
            Editable = false;
        }
        field(122; "Last Receipt Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Receipt Quantity';
            Editable = false;
        }
        field(123; "Exp. Shipment Cur. Month"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exp. Shipment Cur. Month';
            Editable = false;
        }
        field(124; "Exp. Shipment Next Month"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exp. Shipment Next Month';
            Editable = false;
        }
        field(125; "Exp. Shipment o.t.n. Month"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exp. Shipment over the next Month';
            Editable = false;
        }
        field(126; "Exp. Shipment Foll. Month"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Exp. Shipment Foll. Month';
            Editable = false;
        }
        field(127; "Gr. Sales Price Red Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gr. Sales Price Red Doc. No.';
            Editable = false;
        }
        field(128; "Gr. Sales Price Red Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Gr. Sales Price Red Line No.';
            Editable = false;
        }
        field(129; "Av. Gr. SalesPr. (all colours)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Av. Gr. SalesPr. (all colours)';
            Editable = false;
        }
        field(130; "Diff. Gr. Sales Pr. Per Item"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Diff. Gr. Sales Pr. Per Item';
            Editable = false;
        }
        field(131; "Total Reduction Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Open Reduction Amount';
        }
        field(132; "Last Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Reduction Date';
            Editable = false;
        }
        field(134; "Gross Sales Profit %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(200; "Record Modified"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Record Modified';
        }
        field(300; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(301; "Source Code 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 1';
            Editable = false;
        }
        field(302; "Source Code 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 2';
            Editable = false;
        }
        field(303; "Source Code 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 3';
            Editable = false;
        }
        field(501; "Compression Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Compression Type';
            OptionCaption = 'Item Category,Item,Item Colour';
            OptionMembers = "Item Category",Item,"Item Colour";
        }
        field(502; "Show Ignored Items"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Ignored Items';
        }
        field(503; "Season Type Filter"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type Filter';
            OptionCaption = ' ,All Year,Summer,Winter';
            OptionMembers = " ","All Year",Summer,Winter;
        }
        field(504; "Reduced Filter"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduced Filter';
            OptionMembers = "All Items",Reduced,"Not Reduced";
        }
        field(505; "Item Category Filter"; Code[100])
        {

            Caption = 'Item Category Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
        }
        field(506; "Item No. Filter"; Code[150])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
        field(507; "Colour Filter"; Code[100])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
        }
        field(508; "Season Filter"; Code[50])
        {

            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(509; "Vendor Filter"; Code[150])
        {

            Caption = 'Vendor Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
        }
        field(510; "Location Filter"; Code[100])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(511; "Only With Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only With Inventory';
        }
        field(512; "Reduction Sum"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Sum';
        }
        field(513; "Gross Sales Profit Cumulative"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Profit Cumulative';
        }
        field(514; Summary; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Summary';
        }
        field(515; "Company Filter"; Text[30])
        {

            Caption = 'Company Filter';
            Description = 'beterna FD 04.09.18';
            FieldClass = FlowFilter;
            TableRelation = Company;
        }
        field(516; "Cumul. Realized Calculation"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Cumul. Realized Calculation';
            Description = 'beterna FD 04.09.18';
            Editable = false;
        }
        field(517; "Total Sales Quantity (IC)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Sales Quantity (IC)';
            DecimalPlaces = 0 : 5;
            Description = 'beterna JF FD 04.09.18';
            Editable = false;
        }
        field(518; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            Description = 'beterna FD 04.09.18';
            FieldClass = FlowFilter;
        }
        field(519; "Price Group Filter"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Group Filter';
            Description = 'beterna FD 04.09.18';
            TableRelation = "Customer Price Group";
        }
        field(520; "Is Current Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Current Line';
            Description = 'beterna FD 04.09.18';
        }
        field(521; "Last Restacking Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Restacking Date';
            Description = 'beterna FD 04.09.18';
            Editable = false;
        }
        field(522; "Campaign No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Description = 'beterna FD 04.09.18';
            Editable = false;
            TableRelation = Campaign;
        }
        field(523; "Campaign Description"; Text[100])
        {

            CalcFormula = Lookup(Campaign.Description WHERE("No." = FIELD("Campaign No.")));
            Caption = 'Description';
            Description = 'beterna FD 04.09.18';
            Editable = false;
            FieldClass = FlowField;
        }
        field(524; "Receipt Book Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Receipt Book Date';
            Description = 'beterna FD 04.09.18';
            Editable = false;
        }
        field(525; "Sales Rate To Filter"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sales Rate To Filter';
            Description = 'beterna FD 04.09.18';
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Main Waregroup", "Item Category Code", "Last Receipt Date")
        {
        }
        key(Key3; "Main Waregroup", "Item Category Code", "Last Order No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Item_GT: Record Item;
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        ItemCategory_GT: Record "Item Category";
        Vendor_GT: Record Vendor;
        InSeasonControllingMgt_GC: Codeunit "BET FN In Season Ctrlg Mgt";
        SkipGetLastOrderNo_G: Boolean;

    procedure SkipGetLastOrderNo(Set_P: Boolean)
    begin
        SkipGetLastOrderNo_G := Set_P;
    end;
}

