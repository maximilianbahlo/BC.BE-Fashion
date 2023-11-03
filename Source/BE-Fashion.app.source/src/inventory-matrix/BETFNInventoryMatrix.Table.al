/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
table 5079315 "BET FN Inventory Matrix"
{
    // BEDAV   USC 16.05.14 Field 1 ... Field 20: Property Numeric auf <No> gesetzt
    // BEDAV   LT  19.01.15 Field Item Description von Text30 auf Text50
    // BEDAV   LT  26.03.15 Filter Artikel Nr.2
    // BEDAV   BSF 09.07.15 neues Feld "Company Filter"
    // BEDAV   USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV   SF  22.02.16 new field 1017 + Line type erw. um Whse. Shipment
    // beterna DAN 18.10.17 neue Felder 3001..3008 zum Steuern der zu erstellenden Zeilen
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna ROP 12.06.2018 - #1141 Field 50..69

    Caption = 'Inventory Matrix';
    DataCaptionFields = "Item No.";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(5; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(6; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Size,Inventory,Sale,Purch. Order,Transit,Purchase,Sales Order, ,Available,Free Available,Keep in Stock Quantities,Whs.Shipment';
            OptionMembers = Size,Inventory,Sale,"Purch. Order",Transit,Purchase,"Sales Order"," ",Available,"Free Available","Keep in Stock Quantities","Whs.Shipment";
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run";
        }
        field(8; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(10; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(11; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(12; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(13; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(14; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(16; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(17; "Start Date Keep in Stock Qty."; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date Keep in Stock Qty.';
        }
        field(18; "Ending Date Keep in Stock Qty."; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date Keep in Stock Qty.';
        }
        field(30; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(31; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(32; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(33; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(34; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(35; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(36; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(37; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(38; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(39; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(40; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(41; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(42; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(43; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(44; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(45; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(46; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(47; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(48; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(49; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(50; "Field 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';
        }
        field(51; "Field 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';
        }
        field(52; "Field 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';
        }
        field(53; "Field 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';
        }
        field(54; "Field 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';
        }
        field(55; "Field 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';
        }
        field(56; "Field 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';
        }
        field(57; "Field 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';
        }
        field(58; "Field 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';
        }
        field(59; "Field 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';
        }
        field(60; "Field 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';
        }
        field(61; "Field 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';
        }
        field(62; "Field 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';
        }
        field(63; "Field 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';
        }
        field(64; "Field 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';
        }
        field(65; "Field 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';
        }
        field(66; "Field 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';
        }
        field(67; "Field 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';
        }
        field(68; "Field 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';
        }
        field(69; "Field 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';
        }
        field(90; Total; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total';
            Editable = false;
        }
        field(91; "Total Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Quantity';
            Editable = false;
        }
        field(92; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
            Editable = false;
        }
        field(93; "Realized Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Realized Gross Sales Price';
        }
        field(1000; "Item No. Filter"; Code[250])
        {

            Caption = 'Item Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
        field(1001; "Colour Filter"; Code[250])
        {

            Caption = 'Colour Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
        }
        field(1002; "Size Run Filter"; Code[250])
        {

            Caption = 'Size Run Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Total";
        }
        field(1004; "Location Filter"; Code[80])
        {

            Caption = 'Location Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(1005; "Date Filter Inventory"; Date)
        {

            Caption = 'Date Filter Inventory';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1006; "Date Filter Sales"; Date)
        {

            Caption = 'Date Filter Sales';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1007; "Date Filter Purchase"; Date)
        {

            Caption = 'Date Filter Purchase';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1008; "Date Filter Sales Order"; Date)
        {

            Caption = 'Date Filter Sales Order';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1009; "Date Filter Purchase Order"; Date)
        {

            Caption = 'Date Filter Purchase Order';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1010; "Division Filter"; Code[250])
        {

            Caption = 'Division Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Division";
        }
        field(1011; "Main Waregroup Filter"; Code[250])
        {

            Caption = 'Main Waregroup Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Main Waregroup";
        }
        field(1012; "Item Category Filter"; Code[250])
        {

            Caption = 'Item Category Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
        }
        field(1013; "Brand Filter"; Code[250])
        {

            Caption = 'Brand Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Brand";
        }
        field(1014; "Vendor Filter"; Code[250])
        {

            Caption = 'Vendor Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
        }
        field(1015; "Season Filter"; Code[250])
        {

            Caption = 'Season Filter';
            Description = 'FlowFilter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(1016; "Company Filter"; Text[250])
        {

            Caption = 'Mandant Filter';
            Description = 'FlowFilter,BEDAV BSF 09.07.15';
            FieldClass = FlowFilter;
            TableRelation = Company.Name;
            ValidateTableRelation = false;
        }
        field(1017; "Date Filter Whs. Shipment"; Date)
        {

            Caption = 'Date Filter Whs. Shipment';
            Description = 'BEDAV SF 22.02.16 FlowFilter';
            FieldClass = FlowFilter;
        }
        field(1500; "Size Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Line No.';
            Description = 'BEDAV USC 28.03.14';
        }
        field(2000; "Location Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Name';
            Description = 'BEDAV USC 28.03.14 30 => 50';
            Editable = false;
        }
        field(3000; "Item No. 2 Filter"; Code[250])
        {

            Caption = 'Item No. 2 Filter';
            Description = 'BEDAV LT 26.03.15';
            FieldClass = FlowFilter;
            TableRelation = Item."No. 2";
        }
        field(3001; "Show Invenory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Inventory';
            Description = 'beterna DAN 18.10.17';
        }
        field(3002; "Show Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Sale';
            Description = 'beterna DAN 18.10.17';
        }
        field(3003; "Show Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Purchase';
            Description = 'beterna DAN 18.10.17';
        }
        field(3004; "Show Sales Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Sales Order';
            Description = 'beterna DAN 18.10.17';
        }
        field(3005; "Show Purch. Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Purch. Order';
            Description = 'beterna DAN 18.10.17';
        }
        field(3006; "Show Keep in Stock"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Keep in Stock';
            Description = 'beterna DAN 18.10.17';
        }
        field(3007; "Show Whse. Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Whse. Shipment';
            Description = 'beterna DAN 18.10.17';
        }
        field(3008; "Items with Inventory only"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Items with Inventory only';
            Description = 'beterna DAN 18.10.17';
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Size Run", Colour)
        {
        }
        key(Key3; "Item No.", Colour, "Size Run", "Item Category Code")
        {
        }
    }

    fieldgroups
    {
    }

    procedure SetStyle(InventoryMatrix_PT: Record "BET FN Inventory Matrix"): Text
    begin
        // BEDAV LW 07.02.13
        case InventoryMatrix_PT."Line Type" of
            InventoryMatrix_PT."Line Type"::Size:
                exit('Strong');
            InventoryMatrix_PT."Line Type"::Sale:
                exit('Attention');
            InventoryMatrix_PT."Line Type"::"Purch. Order":
                exit('StandardAccent');
            InventoryMatrix_PT."Line Type"::Purchase:
                exit('Ambiguous');
            InventoryMatrix_PT."Line Type"::"Keep in Stock Quantities":
                exit('Subordinate');
            else
                exit('Standard');
        end;
    end;
}

