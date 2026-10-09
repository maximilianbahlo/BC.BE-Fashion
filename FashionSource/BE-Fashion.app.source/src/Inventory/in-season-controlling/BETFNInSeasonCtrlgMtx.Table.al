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

    Caption = 'In-Season Controlling Matrix';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "Item" = r,
        tabledata "Item Category" = r,
        tabledata "Vendor" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            begin
                Item_GT.Get("Item No.");
                "Vendor Item No. 50" := Item_GT."Vendor Item No.";
                "Vendor Item Description" := Item_GT."BET FN Vendor Item Description";
                "No. 2" := Item_GT."No. 2";
                Description := Item_GT.Description;
                Brand := Item_GT."BET FN Brand";
                NOS := Item_GT."BET FN NOS";
                Validate(SeasonType, Item_GT."BET FN SeasonType");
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
            Caption = 'Colour Code';
            Editable = false;
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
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
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(5; Year; Integer)
        {
            BlankZero = true;
            Caption = 'Year';
            Editable = false;
            ToolTip = 'Specifies the Year.';
        }
        field(6; "Calendar Week"; Integer)
        {
            BlankZero = true;
            Caption = 'Calendar Week';
            Editable = false;
            ToolTip = 'Specifies the Calendar Week.';
        }
        field(7; "Line Type"; Option)
        {
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Size,Item Category,Item,Item Colour,Item Size,Sales,Weekly Sales,Stock Turnover,Inventory,Starting Inventory,Spaceline';
            OptionMembers = Size,"Item Category",Item,"Item Colour","Item Size",Sales,"Weekly Sales","Stock Turnover",Inventory,"Starting Inventory",Spaceline;
        }
        field(9; Brand; Text[30])
        {
            Caption = 'Brand Code';
            Editable = false;
            ToolTip = 'Specifies the Brand.';
        }
        field(10; Description; Text[100])
        {
            Caption = 'Description';
            Editable = false;
            ToolTip = 'Specifies the Description.';
        }
        field(11; "From Date"; Date)
        {
            Caption = 'From Date';
            Editable = false;
            ToolTip = 'Specifies the Starting Date.';
        }
        field(12; "To Date"; Date)
        {
            Caption = 'To Date';
            Editable = false;
            ToolTip = 'Specifies the Ending Date.';
        }
        field(13; "Weekly Stock Turnover"; Decimal)
        {
            BlankZero = true;
            Caption = 'Weekly Stock Turnover';
            Editable = false;
            ToolTip = 'Specifies the Weekly Stock Turnover.';
        }
        field(14; "Total Sales Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Sales Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Total Sales Quantity.';
        }
        field(15; "Total Starting Inventory"; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Starting Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Total Starting Inventory.';
        }
        field(16; "Total Ending Inventory"; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Ending Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Total Ending Inventory.';
        }
        field(17; "Cumulated Sales Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Cumulated Sales Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Cumulated Sales Quantity.';
        }
        field(18; "Colour Text"; Text[50])
        {
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Text.';
        }
        field(19; "Total Stock Turnover"; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Stock Turnover';
            Editable = false;
            ToolTip = 'Specifies the Total Stock Turnover.';
        }
        field(20; "Weekly Sales Rate"; Decimal)
        {
            BlankZero = true;
            Caption = 'Weekly Sales Rate';
            Editable = false;
            ToolTip = 'Specifies the Weekly Sales Rate.';
        }
        field(21; "No. of Branches with Inventory"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of Branches with Inventory';
            Editable = false;
            ToolTip = 'Specifies the number of Branches with Inventory.';
        }
        field(22; "Branch Receipts"; Decimal)
        {
            BlankZero = true;
            Caption = 'Branch Receipts';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(23; "Branch Ending Inventory"; Decimal)
        {
            BlankZero = true;
            Caption = 'Branch Ending Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the ending inventory of the shop.';
        }
        field(24; "Item Runtime Since"; Integer)
        {
            BlankZero = true;
            Caption = 'Item Runtime Since';
            Editable = false;
            ToolTip = 'Specifies the runtime of the item in weeks.';
        }
        field(25; "Total Receipts"; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Receipts';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(26; "No. 2"; Code[20])
        {
            Caption = 'No. 2';
            Editable = false;
            ToolTip = 'Specifies the No. 2.';
        }
        field(27; "Ignore Item"; Boolean)
        {
            Caption = 'Ignore Item';
            ToolTip = 'Specifies if the item will be ignored.';
        }

        field(30; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            Editable = false;
            ToolTip = 'Specifies the First Receipt Date.';
        }
        field(31; "First Gross Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'First Gross Sales Price';
            Editable = false;
            ToolTip = 'Specifies the First Gross Sales Price.';
        }
        field(32; "First Reduction Date"; Date)
        {
            Caption = 'First Reduction Date';
            Editable = false;
            ToolTip = 'Specifies the First Reduction Date.';
        }
        field(33; "Gr. Sales Pr. after first Red."; Decimal)
        {
            BlankZero = true;
            Caption = 'Gr. Sales Pr. after first Red.';
            Editable = false;
            ToolTip = 'Specifies the Gross Sales Price after the first reduction.';
        }
        field(34; "Second Reduction Date"; Date)
        {
            Caption = 'Second Reduction Date';
            Editable = false;
            ToolTip = 'Specifies the Second Reduction Date.';
        }
        field(35; "Gr. Sales Pr. after sec. Red."; Decimal)
        {
            BlankZero = true;
            Caption = 'Gr. Sales Pr. after sec. Red.';
            Editable = false;
            ToolTip = 'Specifies the Gross Sales Price after the second reduction.';
        }
        field(36; "Current Gr. Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Current Gr. Sales Price';
            Editable = false;
            ToolTip = 'Specifies the Current Gross Sales Price.';
        }
        field(37; "Sales Qty. Last Calendar Week"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Qty. Last Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the sales quantity of the Last Calendar Week".';
        }
        field(38; "Week No."; Integer)
        {
            BlankZero = true;
            Caption = 'Week No.';
            Editable = false;
            ToolTip = 'Specifies the Week No.';
        }
        field(39; "Sales Qty. Curr. Calendar Week"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Qty. Curr. Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the sales quantity of the current Calendar Week".';
        }
        field(40; Restacked; Boolean)
        {
            Caption = 'Restacked';
            Editable = false;
            ToolTip = 'Specifies if the item is Restacked.';
        }
        field(41; Reduced; Boolean)
        {
            Caption = 'Reduced';
            Editable = false;
            ToolTip = 'Specifies if the item is Reduced.';
        }
        field(42; Ordered; Boolean)
        {
            Caption = 'Ordered';
            Editable = false;
            ToolTip = 'Specifies if the item is Ordered.';
        }
        field(43; NOS; Boolean)
        {
            Caption = 'NOS';
            Editable = false;
            ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
        }
        field(44; "Item Status"; Option)
        {
            Caption = 'Item Status';
            Editable = false;
            OptionCaption = ' ,Test,Auslauf,Retoure,in Kommission';
            OptionMembers = " ",Test,Auslauf,Retoure,"in Kommission";
        }
        field(50; "Cumulated Starting Inventory"; Decimal)
        {
            BlankZero = true;
            Caption = 'Cumulated Starting Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(51; "Cumulated Ending Inventory"; Decimal)
        {
            BlankZero = true;
            Caption = 'Cumulated Ending Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(52; "No. of Calendar Weeks"; Integer)
        {
            Caption = 'No. of Calendar Weeks';
            Editable = false;
        }
        field(53; "Total Sales Rate"; Decimal)
        {
            Caption = 'Total Sales Rate';
            ToolTip = 'Specifies the Total Sales Rate.';
        }
        field(54; "Current Rest Range in Weeks"; Decimal)
        {
            BlankZero = true;
            Caption = 'Current Expected Time in Weeks';
            ToolTip = 'Specifies the Current Rest Range in Weeks.';
        }
        field(55; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ObsoleteState = Removed;
            ObsoleteReason = '#31313 Removed - field will be replaced with field Vendor Item No. 50';
            ObsoleteTag = '23.5';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(56; "Vendor Item Description"; Text[70])
        {
            Caption = 'Vendor Item Description';
            ToolTip = 'Specifies the Vendor Item Description.';
        }
        field(57; "Released On Commission"; Boolean)
        {
            Caption = 'Released On Commission';
            Editable = false;
        }
        field(58; "Reference Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Reference Price';
            Editable = false;
            ToolTip = 'Specifies the Reference Price.';
        }
        field(59; "Realized Calculation"; Decimal)
        {
            BlankZero = true;
            Caption = 'Realized Calculation';
            Editable = false;
            ToolTip = 'Specifies the Realized Calculation.';
        }
        field(60; "Transfer Receipt Qty. Branch"; Decimal)
        {
            BlankZero = true;
            Caption = 'Transfer Receipt Qty. Branch';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity in transfer receipts for shops.';
        }
        field(61; "Transfer Receipt Qty. Whse."; Decimal)
        {
            BlankZero = true;
            Caption = 'Transfer Receipt Qty. Whse.';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity in transfer receipts for the warehouse"';
        }
        field(62; "Vendor Item No. 50"; Text[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(100; "In Gross Sales Price Reduction"; Boolean)
        {
            Caption = 'In Gross Sales Price Reduction';
            Editable = false;
            ToolTip = 'Specifies if the item is in a Price Management.';
        }
        field(101; "In Inventory Restacking"; Boolean)
        {
            Caption = 'In Inventory Restacking';
            Editable = false;
            ToolTip = 'Specifies if the item is in an Inventory Restacking.';
        }
        field(102; "Season Type"; Option)
        {
            Caption = 'Season Type';
            Editable = false;
            OptionCaption = 'Complete Year,Summer,Winter, ';
            OptionMembers = "Complete Year",Summer,Winter," ";
            ObsoleteState = Pending;
            ObsoleteTag = '28.4';
            ObsoleteReason = 'Replaced by field 133 "SeasonType" of type Enum "BET FN Season Type".';
            ToolTip = 'Specifies the Season Type.';

            trigger OnValidate()
            begin
                case "Season Type" of
                    "Season Type"::"Complete Year":
                        SeasonType := SeasonType::"All Year";
                    "Season Type"::Summer:
                        SeasonType := SeasonType::Summer;
                    "Season Type"::Winter:
                        SeasonType := SeasonType::Winter;
                    "Season Type"::" ":
                        SeasonType := SeasonType::" ";
                end;
            end;
        }
        field(103; "Season Code"; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season Code.';
        }
        field(104; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Vendor No.';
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
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
            trigger OnValidate()
            begin
                ItemCategory_GT.Get("Item Category Code");
                "Main Waregroup" := ItemCategory_GT."BET FN Main Waregroup";
            end;
        }
        field(110; "2Sales Qty. Last Calendar Week"; Decimal)
        {
            BlankZero = true;
            Caption = '2Sales Qty. Last Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the sales quantity of the Last Calendar Week".';
        }
        field(111; "3Sales Qty. Last Calendar Week"; Decimal)
        {
            BlankZero = true;
            Caption = '3Sales Qty. Last Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the sales quantity of the Last Calendar Week".';
        }
        field(112; "4Sales Qty. Last Calendar Week"; Decimal)
        {
            BlankZero = true;
            Caption = '4Sales Qty. Last Calendar Week';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the sales quantity of the Last Calendar Week".';
        }
        field(113; "New Gr. Sales Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'New Gr. Sales Price';
            ToolTip = 'Specifies the New Gross Sales Price.';
        }
        field(114; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            Editable = false;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(115; "Vendor Country/Region Code"; Code[10])
        {
            Caption = 'Vendor Source Country';
            Editable = false;
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Country/Region Code of the vendor.';
        }
        field(116; "Last Order No."; Code[20])
        {
            Caption = 'Order No.';
            Editable = false;
            ToolTip = 'Specifies the Last Order No.';
        }
        field(117; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            Editable = false;
            ToolTip = 'Specifies the Main Waregroup.';
        }
        field(118; "Purchase Amount Sales (LCY)"; Decimal)
        {
            Caption = 'Purchase Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Purchase Amount Sales (LCY).';
        }
        field(119; "Sales Amount (LCY)"; Decimal)
        {
            Caption = 'Sales Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Sales Amount (LCY).';
        }
        field(120; "Warehouse Ending Iventory"; Decimal)
        {
            Caption = 'Warehouse Ending Inventory';
            Editable = false;
            ToolTip = 'Specifies the ending inventory of the warehouse.';
        }
        field(121; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
            Editable = false;
            ToolTip = 'Specifies the Last Receipt Date.';
        }
        field(122; "Last Receipt Quantity"; Decimal)
        {
            Caption = 'Last Receipt Quantity';
            Editable = false;
            ToolTip = 'Specifies the Last Receipt Quantity.';
        }
        field(123; "Exp. Shipment Cur. Month"; Decimal)
        {
            Caption = 'Exp. Shipment Cur. Month';
            Editable = false;
            ToolTip = 'Specifies the expected shipments of the current month".';
        }
        field(124; "Exp. Shipment Next Month"; Decimal)
        {
            Caption = 'Exp. Shipment Next Month';
            Editable = false;
            ToolTip = 'Specifies the expected shipments of the Next month".';
        }
        field(125; "Exp. Shipment o.t.n. Month"; Decimal)
        {
            Caption = 'Exp. Shipment over the next Month';
            Editable = false;
            ToolTip = 'Specifies the expected shipments of the next month".';
        }
        field(126; "Exp. Shipment Foll. Month"; Decimal)
        {
            Caption = 'Exp. Shipment Foll. Month';
            Editable = false;
            ToolTip = 'Specifies the expected shipments of the following month';
        }
        field(127; "Gr. Sales Price Red Doc. No."; Code[20])
        {
            Caption = 'Gr. Sales Price Red Doc. No.';
            Editable = false;
        }
        field(128; "Gr. Sales Price Red Line No."; Integer)
        {
            Caption = 'Gr. Sales Price Red Line No.';
            Editable = false;
        }
        field(129; "Av. Gr. SalesPr. (all colours)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Av. Gr. SalesPr. (all colours)';
            Editable = false;
            ToolTip = 'Specifies the average Gross Sales Price for all colours.';
        }
        field(130; "Diff. Gr. Sales Pr. Per Item"; Boolean)
        {
            Caption = 'Diff. Gr. Sales Pr. Per Item';
            Editable = false;
        }
        field(131; "Total Reduction Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Open Reduction Amount';
            ToolTip = 'Specifies the Total Reduction Amount.';
        }
        field(132; "Last Reduction Date"; Date)
        {
            Caption = 'Last Reduction Date';
            Editable = false;
            ToolTip = 'Specifies the Last Reduction Date.';
        }
        field(133; SeasonType; Enum "BET FN Season Type")
        {
            Caption = 'Season Type';
            Editable = false;
            ToolTip = 'Specifies the Season Type.';

            trigger OnValidate()
            begin
#pragma warning disable AL0432
                case SeasonType of
                    SeasonType::"All Year":
                        "Season Type" := "Season Type"::"Complete Year";
                    SeasonType::Summer:
                        "Season Type" := "Season Type"::Summer;
                    SeasonType::Winter:
                        "Season Type" := "Season Type"::Winter;
                    SeasonType::" ":
                        "Season Type" := "Season Type"::" ";
                end;
#pragma warning restore AL0432
            end;
        }
        field(134; "Gross Sales Profit %"; Decimal)
        {
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Gross Sales Profit %.';
        }
        field(200; "Record Modified"; Boolean)
        {
            Caption = 'Record Modified';
        }
        field(300; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(301; "Source Code 1"; Code[20])
        {
            Caption = 'Source Code 1';
            Editable = false;
        }
        field(302; "Source Code 2"; Code[20])
        {
            Caption = 'Source Code 2';
            ObsoleteState = Pending;
            ObsoleteReason = '#46951 Removed - to be obsoleted and a new feild with SourceCode2_P Code[35] should be used';
            ObsoleteTag = '27.1';
            Editable = false;
        }
        field(303; "Source Code 3"; Code[20])
        {
            Caption = 'Source Code 3';
            Editable = false;
        }
        field(304; "SourceCode 2"; Code[35])
        {
            Caption = 'Source Code 2';
            Editable = false;
        }

        field(501; "Compression Type"; Option)
        {
            Caption = 'Compression Type';
            OptionCaption = 'Item Category,Item,Item Colour';
            OptionMembers = "Item Category",Item,"Item Colour";
            ToolTip = 'Specifies the Compression Type.';
        }
        field(502; "Show Ignored Items"; Boolean)
        {
            Caption = 'Show Ignored Items';
            ToolTip = 'Specifies if "Ignored Items (Yes/No)" is enabled.';
        }
        field(503; "Season Type Filter"; Option)
        {
            Caption = 'Season Type Filter';
            OptionCaption = ' ,All Year,Summer,Winter';
            OptionMembers = " ","All Year",Summer,Winter;
            ToolTip = 'Specifies the Season Type Filter.';
            ObsoleteState = Pending;
            ObsoleteTag = '28.4';
            ObsoleteReason = 'Replaced by field 526 "SeasonTypeFilter" of type Enum "BET FN Season Type".';

            trigger OnValidate()
            begin
                case "Season Type Filter" of
                    "Season Type Filter"::" ":
                        SeasonTypeFilter := SeasonTypeFilter::" ";
                    "Season Type Filter"::"All Year":
                        SeasonTypeFilter := SeasonTypeFilter::"All Year";
                    "Season Type Filter"::Summer:
                        SeasonTypeFilter := SeasonTypeFilter::Summer;
                    "Season Type Filter"::Winter:
                        SeasonTypeFilter := SeasonTypeFilter::Winter;
                end;
            end;
        }
        field(504; "Reduced Filter"; Option)
        {
            Caption = 'Reduced Filter';
            OptionMembers = "All Items",Reduced,"Not Reduced";
            ToolTip = 'Specifies the Reduced Filter.';
        }
        field(505; "Item Category Filter"; Code[100])
        {

            Caption = 'Item Category Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Filter.';
        }
        field(506; "Item No. Filter"; Code[150])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
            ToolTip = 'Specifies the Item Filter.';
        }
        field(507; "Colour Filter"; Code[100])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the Colour Filer.';
        }
        field(508; "Season Filter"; Code[50])
        {

            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season Filter.';
        }
        field(509; "Vendor Filter"; Code[150])
        {

            Caption = 'Vendor Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor Filter.';
        }
        field(510; "Location Filter"; Code[100])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
            ToolTip = 'Specifies the Location Filter.';
        }
        field(511; "Only With Inventory"; Boolean)
        {
            Caption = 'Only With Inventory';
            ToolTip = 'Specifies if "Only Items with Inventory" is enabled.';
        }
        field(512; "Reduction Sum"; Boolean)
        {
            Caption = 'Reduction Sum';
        }
        field(513; "Gross Sales Profit Cumulative"; Boolean)
        {
            Caption = 'Gross Sales Profit Cumulative';
            ToolTip = 'Specifies if Gross Margin is cumulated.';
        }
        field(514; Summary; Boolean)
        {
            Caption = 'Summary';
            ToolTip = 'Specifies the Summary.';
        }
        field(515; "Company Filter"; Text[30])
        {

            Caption = 'Company Filter';
            FieldClass = FlowFilter;
            TableRelation = Company;
            ToolTip = 'Specifies the Company Filter.';
        }
        field(516; "Cumul. Realized Calculation"; Decimal)
        {
            Caption = 'Cumul. Realized Calculation';
            Editable = false;
            ToolTip = 'Specifies the Cumulated Realized Calculation.';
        }
        field(517; "Total Sales Quantity (IC)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Total Sales Quantity (IC)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Total Sales Quantity (Intercompany).';
        }
        field(518; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Date Filter.';
        }
        field(519; "Price Group Filter"; Code[10])
        {
            Caption = 'Price Group Filter';
            TableRelation = "Customer Price Group";
            ToolTip = 'Specifies the Customer Price Group Filter.';
        }
        field(520; "Is Current Line"; Boolean)
        {
            Caption = 'Is Current Line';
        }
        field(521; "Last Restacking Date"; Date)
        {
            Caption = 'Last Restacking Date';
            Editable = false;
            ToolTip = 'Specifies the Last Restacking Date.';
        }
        field(522; "Campaign No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            TableRelation = Campaign;
            ToolTip = 'Specifies the Campaign No.';
        }
        field(523; "Campaign Description"; Text[100])
        {

            CalcFormula = lookup(Campaign.Description where("No." = field("Campaign No.")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Campaign Description.';
        }
        field(524; "Receipt Book Date"; Date)
        {
            Caption = 'Receipt Book Date';
            Editable = false;
        }
        field(525; "Sales Rate To Filter"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Rate To Filter';
            MinValue = 0;
            ToolTip = 'Specifies "Sales Rate to".';
        }
        field(526; SeasonTypeFilter; Enum "BET FN Season Type")
        {
            Caption = 'Season Type Filter', Comment = 'DEU="Saisonartfilter"';
            ToolTip = 'Specifies the Season Type Filter.';

            trigger OnValidate()
            begin
#pragma warning disable AL0432
                case SeasonTypeFilter of
                    SeasonTypeFilter::" ":
                        "Season Type Filter" := "Season Type Filter"::" ";
                    SeasonTypeFilter::"All Year":
                        "Season Type Filter" := "Season Type Filter"::"All Year";
                    SeasonTypeFilter::Summer:
                        "Season Type Filter" := "Season Type Filter"::Summer;
                    SeasonTypeFilter::Winter:
                        "Season Type Filter" := "Season Type Filter"::Winter;
                end;
#pragma warning restore AL0432
            end;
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
        ColoursAssigned_GT: Record "BET FN Colours Assigned";
        Item_GT: Record Item;
        ItemCategory_GT: Record "Item Category";
        Vendor_GT: Record Vendor;
        InSeasonControllingMgt_GC: Codeunit "BET FN In Season Ctrlg Mgt";
        SkipGetLastOrderNo_G: Boolean;

    /// <summary>
    /// SkipGetLastOrderNo.
    /// </summary>
    /// <param name="Set_P">Boolean.</param>
    procedure SkipGetLastOrderNo(Set_P: Boolean)
    begin
        SkipGetLastOrderNo_G := Set_P;
    end;
}
