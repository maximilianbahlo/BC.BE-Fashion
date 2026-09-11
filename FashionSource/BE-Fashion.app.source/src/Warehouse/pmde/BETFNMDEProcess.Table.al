/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
table 5407677 "BET FN MDE Process"
{
    Caption = 'MDE Process';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN MDE Scans";
    DrillDownPageId = "BET FN MDE Scans";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(10; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,Put-away from Receipt,Free Put-away,Free Take,Picking,Phys. Inventory,,,Removal,,Warehouse Correction,,Scan Whse. Receipt,Multi Picking,One Item Picking';
            OptionMembers = " ","Put-away from Receipt","Free Put-away","Free Take",Picking,"Phys. Inventory",,,Removal,,"Warehouse Correction",,"Scan Whse. Receipt","Multi Picking","One Item Picking";
            ObsoleteReason = 'Replaced by "Process Type" field.';
            ObsoleteState = Pending;
            ObsoleteTag = '27.1';
        }
        field(11; "Is Cancel"; Boolean)
        {
            Caption = 'Is Cancel';
        }
        field(12; "Is Stock Out"; Boolean)
        {
            Caption = 'Is Stock Out';
        }
        field(13; "Process Type"; Enum "BET FN MDE Process Type")
        {
            Caption = 'Type';
            ToolTip = 'Specifies the type of MDE Process.';
        }
        field(50; "Location Code"; Code[20])
        {
            // why is the field length 20 when Location.Code is 10? -> this should be fixed in future versions
            Caption = 'Location Code';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the Location in the Process.';
        }
        field(60; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            Editable = false;
        }
        field(61; "Source Document Type"; Enum "Warehouse Activity Type")
        {
            Caption = 'Source Document Type';
            Editable = false;
        }
        field(62; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            Editable = false;
            ToolTip = 'Specifies the source document number for the MDE process.';
        }
        field(99; "Scan Input"; Code[20])
        {
            Caption = 'Scan Input';
        }
        field(100; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            ToolTip = 'Specifies the Bin in the Location.';
        }
        field(101; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity for recording. Start with quantity = 1.';
        }
        field(102; Barcode; Code[20])
        {
            Caption = 'Barcode';
            ToolTip = 'Specifies the current Barcode';
        }
        field(103; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the Item Number.';
        }
        field(104; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(106; "Item Description"; Text[50])
        {
            Caption = 'Item Description';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed - Fieldlenght';
            ObsoleteTag = '22.4';
        }
        field(107; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour of the Item.';
        }
        field(108; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
        }
        field(109; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run of the Item.';
        }
        field(110; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size from the Item.';
        }
        field(111; "First Bin allready ass."; Code[20])
        {
            Caption = 'First Bin already assigned';
        }
        field(112; "First Bin allready ass. Desc."; Text[150])
        {
            Caption = 'First Bin already ass. Desc.';
        }
        field(113; "First Bin allready ass. Qty"; Decimal)
        {
            Caption = 'First Bin already ass. Qty.';
        }
        field(114; "First Bin Text"; Text[100])
        {
            Caption = 'First Bin Text';
            ToolTip = 'Specifies the current Bin. Additional bins are displayed. All associated bins can be displayed via functions.';
        }
        field(115; "Bin Scanned Descr."; Text[150])
        {
            Caption = 'Bin Scanned Descr.';
        }
        field(116; "Curr. Package to Pick in"; Code[20])
        {
            Caption = 'Curr. Package to Pick in';
        }
        field(117; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            TableRelation = "Warehouse Receipt Header"."No.";
        }
        field(118; "Whse. Shipment No."; Code[20])
        {
            Caption = 'Whse. Shipment No.';
            TableRelation = "Warehouse Shipment Header"."No.";
        }
        field(119; "Item Descr."; Text[100])
        {
            Caption = 'Item Description';
        }
        field(130; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            TableRelation = Item."No. 2";
        }
        field(200; "Ready to Post"; Boolean)
        {
            Caption = 'Ready to Post';
        }
        field(210; "Scan State"; Integer)
        {
            Caption = 'Scan State';
        }
        field(300; "Next Item No For Pick"; Code[20])
        {
            Caption = 'Next Item No. For Pick';
        }
        field(301; "Next Variant For Pick"; Code[10])
        {
            Caption = 'Next Variant For Pick';
        }
        field(302; "Next EAN For Pick"; Code[20])
        {
            Caption = 'Next EAN For Pick';
        }
        field(304; "Next Item Descr. For Pick"; Text[100])
        {
            Caption = 'Next Item Description For Pick';
            ToolTip = 'Specifies the next value to scan.';
        }
        field(305; "Next Bin Code For Pick"; Code[20])
        {
            Caption = 'Next Bin Code For Pick';
        }
        field(306; "Next Quantity For Pick"; Decimal)
        {
            Caption = 'Next Quantity For Pick';
        }
        field(308; "Next Bin Description For Pick"; Text[150])
        {
            Caption = 'Next Bin Description For Pick';
        }
        field(309; "Next Container No. For Pick"; Code[20])
        {
            Caption = 'Next Container No. For Pick';
        }
        field(310; "Next Scan Information 1"; Text[250])
        {
            Caption = 'Next Scan Information 1';
            ToolTip = 'Specifies the next element to scan';
        }
        field(311; "Next Scan Information 2"; Text[250])
        {
            Caption = 'Next Scan Information 2';
            ToolTip = 'Specifies the next element to scan';
        }
        field(312; "Next Scan Information 3"; Text[250])
        {
            Caption = 'Next Scan Information 3';
            ToolTip = 'Specifies the next element to scan';
        }
        field(313; "Next Scan Information 4"; Text[250])
        {
            Caption = 'Next Scan Information 4';
        }
        field(314; "Next Scan Information 5"; Text[250])
        {
            Caption = 'Next Scan Information 5';
        }
        field(315; "Next Container Pic. For Pick"; Blob)
        {
            Caption = 'Next Container Pic. For Pick';
            Subtype = Bitmap;
            ToolTip = 'Specifies the colour of container, to add the item.';
        }
        field(316; "Next Source Document Line No."; Integer)
        {
            Caption = 'Next Source Document Line No.';
        }
        field(320; "Picking Complete"; Boolean)
        {
            Caption = 'Picking Complete';
        }
        field(400; "Last Item No. Scanned"; Code[20])
        {
            Caption = 'Last Item No. Scanned';
        }
        field(401; "Last Item Variant Scanned"; Code[10])
        {
            Caption = 'Last Item Variant Scanned';
        }
        field(402; "Last Item Description Scanned"; Text[100])
        {
            Caption = 'Last Item Description Scanned';
            ToolTip = 'Specifies the last scan value.';
        }
        field(403; "Last Barcode Scanned"; Code[20])
        {
            Caption = 'Last Barcode Scanned';
        }
        field(404; "Last Bin Scanned"; Code[20])
        {
            Caption = 'Last Bin Scanned';
        }
        field(405; "Last Quantity Scanned"; Decimal)
        {
            Caption = 'Last Quantity Scanned';
        }
        field(406; "Last Bin Scanned Descr."; Text[150])
        {
            Caption = 'Last Bin Scanned Descr.';
        }
        field(409; "Las Container No. For Pick"; Code[10])
        {
            Caption = 'Last Container No. For Pick';
        }
        field(410; "Last Scan Text"; Text[100])
        {
            Caption = 'Last Scan Text';
            ToolTip = 'Specifies the last scan value.';
        }
        field(411; "Last Scan Text 2"; Text[250])
        {
            Caption = 'Last Scan Text 2';
            ToolTip = 'Specifies the last scan value.';
        }
        field(412; "Last Scan Text 3"; Text[250])
        {
            Caption = 'Last Scan Text 3';
            ToolTip = 'Specifies the last scan value.';
        }
        field(450; "Inventory From Bin"; Decimal)
        {
            Caption = 'Inventory From Bin';
        }
        field(460; "Inventory To Bin"; Decimal)
        {
            Caption = 'Inventory To Bin';
        }
        field(600; "Transfer Bin Code"; Code[20])
        {
            Caption = 'Transfer Bin Code';
        }
        field(601; "Transfer Bin Scanned Descr."; Text[150])
        {
            Caption = 'Transfer Bin Scanned Descr.';
        }
        field(700; "Picking Carriage No."; Code[20])
        {
            Caption = 'Picking Carriage No.';
        }
        field(701; "Container No."; Code[10])
        {
            Caption = 'Container No.';
        }
        field(702; "Container Picture"; Blob)
        {
            Caption = 'Container Picture';
            Subtype = Bitmap;
        }
        field(800; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the Zone in the Location.';
        }
        field(801; "Total Quantity Expected"; Decimal)
        {
            Caption = 'Total Quantity Expected';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the expected Quantity of the SKU.';
        }
        field(802; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the value of the Total Quantity field.';
        }
        field(803; EAN; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by GTIN Code, switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(810; GTIN; Code[50])
        {
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
        }
        field(804; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            ToolTip = 'Specifies the current Serial Number of Item Number.';
        }
        field(805; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the current Lot No. of Item Number.';
        }
        field(806; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the current Unit of Measure of Item Number.';
        }
        field(807; "Phys. Inventory Order No."; Code[20])
        {
            Caption = 'Phys. Inventory Order No.';
            TableRelation = "Phys. Invt. Order Header";
            ToolTip = 'Specifies the current inventory order number.';
        }
        field(808; "Phys. Inventory Recording No."; Integer)
        {
            Caption = 'Phys. Inventory Recording No.';
            TableRelation = "Phys. Invt. Record Header"."Recording No." where("Order No." = field("Phys. Inventory Order No."));
            ToolTip = 'Specifies the current recording no.';
        }
        field(809; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the value of the Reason Code field.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

