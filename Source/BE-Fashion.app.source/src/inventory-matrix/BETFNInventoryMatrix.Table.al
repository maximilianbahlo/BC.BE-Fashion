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
            Caption = 'Line No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(4; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(5; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(6; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = 'Size,Inventory,Sale,Purch. Order,Transit,Purchase,Sales Order, ,Available,Free Available,Keep in Stock Quantities,Whs.Shipment';
            OptionMembers = Size,Inventory,Sale,"Purch. Order",Transit,Purchase,"Sales Order"," ",Available,"Free Available","Keep in Stock Quantities","Whs.Shipment";
            ToolTip = 'Specifies the Line Type.';
        }
        field(7; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run";
            ToolTip = 'Specifies the Size Run.';
        }
        field(8; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(10; Text; Text[50])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the Text.';
        }
        field(11; Date; Date)
        {
            Caption = 'Date';
        }
        field(12; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(13; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(14; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(16; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(17; "Start Date Keep in Stock Qty."; Date)
        {
            Caption = 'Start Date Keep in Stock Qty.';
            ToolTip = 'Specifies the start date to be saved for the keep in stock qty. Only the qty with this specific start date will be saved later.';
        }
        field(18; "Ending Date Keep in Stock Qty."; Date)
        {
            Caption = 'End Date Keep in Stock Qty.';
            ToolTip = 'Specifies the end date to be saved for the keep in stock qty. If specified only the Qty with this specific end date will be saved later.';
        }
        field(30; "Field 1"; Code[20])
        {
            Caption = 'Size 1';
            ToolTip = 'Specifies the Field 1.';
        }
        field(31; "Field 2"; Code[20])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the Field 2.';
        }
        field(32; "Field 3"; Code[20])
        {
            Caption = 'Size 3';
            ToolTip = 'Specifies the Field 3.';
        }
        field(33; "Field 4"; Code[20])
        {
            Caption = 'Size 4';
            ToolTip = 'Specifies the Field 4.';
        }
        field(34; "Field 5"; Code[20])
        {
            Caption = 'Size 5';
            ToolTip = 'Specifies the Field 5.';
        }
        field(35; "Field 6"; Code[20])
        {
            Caption = 'Size 6';
            ToolTip = 'Specifies the Field 6.';
        }
        field(36; "Field 7"; Code[20])
        {
            Caption = 'Size 7';
            ToolTip = 'Specifies the Field 7.';
        }
        field(37; "Field 8"; Code[20])
        {
            Caption = 'Size 8';
            ToolTip = 'Specifies the Field 8.';
        }
        field(38; "Field 9"; Code[20])
        {
            Caption = 'Size 9';
            ToolTip = 'Specifies the Field 9.';
        }
        field(39; "Field 10"; Code[20])
        {
            Caption = 'Size 10';
            ToolTip = 'Specifies the Field 10.';
        }
        field(40; "Field 11"; Code[20])
        {
            Caption = 'Size 11';
            ToolTip = 'Specifies the Field 11.';
        }
        field(41; "Field 12"; Code[20])
        {
            Caption = 'Size 12';
            ToolTip = 'Specifies the Field 12.';
        }
        field(42; "Field 13"; Code[20])
        {
            Caption = 'Size 13';
            ToolTip = 'Specifies the Field 13.';
        }
        field(43; "Field 14"; Code[20])
        {
            Caption = 'Size 14';
            ToolTip = 'Specifies the Field 14.';
        }
        field(44; "Field 15"; Code[20])
        {
            Caption = 'Size 15';
            ToolTip = 'Specifies the Field 15.';
        }
        field(45; "Field 16"; Code[20])
        {
            Caption = 'Size 16';
            ToolTip = 'Specifies the Field 16.';
        }
        field(46; "Field 17"; Code[20])
        {
            Caption = 'Size 17';
            ToolTip = 'Specifies the Field 17.';
        }
        field(47; "Field 18"; Code[20])
        {
            Caption = 'Size 18';
            ToolTip = 'Specifies the Field 18.';
        }
        field(48; "Field 19"; Code[20])
        {
            Caption = 'Size 19';
            ToolTip = 'Specifies the Field 19.';
        }
        field(49; "Field 20"; Code[20])
        {
            Caption = 'Size 20';
            ToolTip = 'Specifies the Field 20.';
        }
        field(50; "Field 21"; Code[20])
        {
            Caption = 'Size 21';
            ToolTip = 'Specifies the Field 21.';
        }
        field(51; "Field 22"; Code[20])
        {
            Caption = 'Size 22';
            ToolTip = 'Specifies the Field 22.';
        }
        field(52; "Field 23"; Code[20])
        {
            Caption = 'Size 23';
            ToolTip = 'Specifies the Field 23.';
        }
        field(53; "Field 24"; Code[20])
        {
            Caption = 'Size 24';
            ToolTip = 'Specifies the Field 24.';
        }
        field(54; "Field 25"; Code[20])
        {
            Caption = 'Size 25';
            ToolTip = 'Specifies the Field 25.';
        }
        field(55; "Field 26"; Code[20])
        {
            Caption = 'Size 26';
            ToolTip = 'Specifies the Field 26.';
        }
        field(56; "Field 27"; Code[20])
        {
            Caption = 'Size 27';
            ToolTip = 'Specifies the Field 27.';
        }
        field(57; "Field 28"; Code[20])
        {
            Caption = 'Size 28';
            ToolTip = 'Specifies the Field 28.';
        }
        field(58; "Field 29"; Code[20])
        {
            Caption = 'Size 29';
            ToolTip = 'Specifies the Field 29.';
        }
        field(59; "Field 30"; Code[20])
        {
            Caption = 'Size 30';
            ToolTip = 'Specifies the Field 30.';
        }
        field(60; "Field 31"; Code[20])
        {
            Caption = 'Size 31';
            ToolTip = 'Specifies the Field 31.';
        }
        field(61; "Field 32"; Code[20])
        {
            Caption = 'Size 32';
            ToolTip = 'Specifies the Field 32.';
        }
        field(62; "Field 33"; Code[20])
        {
            Caption = 'Size 33';
            ToolTip = 'Specifies the Field 33.';
        }
        field(63; "Field 34"; Code[20])
        {
            Caption = 'Size 34';
            ToolTip = 'Specifies the Field 34.';
        }
        field(64; "Field 35"; Code[20])
        {
            Caption = 'Size 35';
            ToolTip = 'Specifies the Field 35.';
        }
        field(65; "Field 36"; Code[20])
        {
            Caption = 'Size 36';
            ToolTip = 'Specifies the Field 36.';
        }
        field(66; "Field 37"; Code[20])
        {
            Caption = 'Size 37';
            ToolTip = 'Specifies the Field 37.';
        }
        field(67; "Field 38"; Code[20])
        {
            Caption = 'Size 38';
            ToolTip = 'Specifies the Field 38.';
        }
        field(68; "Field 39"; Code[20])
        {
            Caption = 'Size 39';
            ToolTip = 'Specifies the Field 39.';
        }
        field(69; "Field 40"; Code[20])
        {
            Caption = 'Size 40';
            ToolTip = 'Specifies the Field 40.';
        }
        field(90; Total; Decimal)
        {
            Caption = 'Total';
            Editable = false;
        }
        field(91; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            Editable = false;
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(92; Amount; Decimal)
        {
            Caption = 'Amount';
            Editable = false;
        }
        field(93; "Realized Gross Sales Price"; Decimal)
        {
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
            Caption = 'Size Line No.';
            Description = 'BEDAV USC 28.03.14';
        }
        field(2000; "Location Name"; Text[100])
        {
            Caption = 'Location Name';
            Description = 'BEDAV USC 28.03.14 30 => 50';
            Editable = false;
            ToolTip = 'Specifies the Location Name.';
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
            Caption = 'Show Inventory';
            Description = 'beterna DAN 18.10.17';
        }
        field(3002; "Show Sale"; Boolean)
        {
            Caption = 'Show Sale';
            Description = 'beterna DAN 18.10.17';
        }
        field(3003; "Show Purchase"; Boolean)
        {
            Caption = 'Show Purchase';
            Description = 'beterna DAN 18.10.17';
        }
        field(3004; "Show Sales Order"; Boolean)
        {
            Caption = 'Show Sales Order';
            Description = 'beterna DAN 18.10.17';
        }
        field(3005; "Show Purch. Order"; Boolean)
        {
            Caption = 'Show Purch. Order';
            Description = 'beterna DAN 18.10.17';
        }
        field(3006; "Show Keep in Stock"; Boolean)
        {
            Caption = 'Show Keep in Stock';
            Description = 'beterna DAN 18.10.17';
        }
        field(3007; "Show Whse. Shipment"; Boolean)
        {
            Caption = 'Show Whse. Shipment';
            Description = 'beterna DAN 18.10.17';
        }
        field(3008; "Items with Inventory only"; Boolean)
        {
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

