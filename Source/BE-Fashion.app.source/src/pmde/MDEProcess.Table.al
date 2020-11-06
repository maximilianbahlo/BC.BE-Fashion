/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
table 5407677 "MDE Process"
{
    Caption = 'MDE Process';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(10; Type; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Put-away from Receipt,Free Put-away,Free Take,Picking,Phys. Inventory,,,Removal,,Warehouse Correction,,Scan Whse. Receipt,Multi Picking,One Item Picking';
            OptionMembers = " ","Put-away from Receipt","Free Put-away","Free Take",Picking,"Phys. Inventory",,,Removal,,"Warehouse Correction",,"Scan Whse. Receipt","Multi Picking","One Item Picking";
        }
        field(11; "Is Cancel"; Boolean)
        {
            Caption = 'Is Cancel';
            DataClassification = ToBeClassified;
        }
        field(12; "Is Stock Out"; Boolean)
        {
            Caption = 'Is Stock Out';
            DataClassification = ToBeClassified;
        }
        field(50; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location.Code;
        }
        field(60; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(61; "Source Document Type"; Integer)
        {
            Caption = 'Source Document Type';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(62; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(99; "Scan Input"; Code[20])
        {
            Caption = 'Scann Eingabe';
            DataClassification = ToBeClassified;
        }
        field(100; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            DataClassification = ToBeClassified;
        }
        field(101; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(102; Barcode; Code[20])
        {
            Caption = 'Barcode';
            DataClassification = ToBeClassified;
        }
        field(103; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";
        }
        field(104; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(106; "Item Description"; Text[50])
        {
            Caption = 'Item Description';
            DataClassification = ToBeClassified;
        }
        field(107; Colour; Code[35])
        {
            Caption = 'Colour';
            DataClassification = ToBeClassified;
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(108; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            DataClassification = ToBeClassified;
        }
        field(109; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            DataClassification = ToBeClassified;
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(110; Size; Code[10])
        {
            Caption = 'Size';
            DataClassification = ToBeClassified;
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(111; "First Bin allready ass."; Code[20])
        {
            Caption = 'First Bin allready ass.';
            DataClassification = ToBeClassified;
        }
        field(112; "First Bin allready ass. Desc."; Text[150])
        {
            Caption = 'First Bin allready ass. Desc.';
            DataClassification = ToBeClassified;
        }
        field(113; "First Bin allready ass. Qty"; Decimal)
        {
            Caption = 'First Bin allready ass. Qty';
            DataClassification = ToBeClassified;
        }
        field(114; "First Bin Text"; Text[100])
        {
            Caption = 'First Bin Text';
            DataClassification = ToBeClassified;
        }
        field(115; "Bin Scanned Descr."; Text[150])
        {
            Caption = 'Bin Scanned Descr.';
            DataClassification = ToBeClassified;
        }
        field(116; "Curr. Package to Pick in"; Code[20])
        {
            Caption = 'Curr. Package to Pick in';
            DataClassification = ToBeClassified;
        }
        field(117; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            DataClassification = ToBeClassified;
            TableRelation = "Warehouse Receipt Header"."No.";
        }
        field(118; "Whse. Shipment No."; Code[20])
        {
            Caption = 'Whse. Shipment No.';
            DataClassification = ToBeClassified;
            TableRelation = "Warehouse Shipment Header"."No.";
        }
        field(130; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = ToBeClassified;
            TableRelation = Item."No. 2";
        }
        field(200; "Ready to Post"; Boolean)
        {
            Caption = 'Ready to Post';
            DataClassification = ToBeClassified;
        }
        field(300; "Next Item No For Pick"; Code[20])
        {
            Caption = 'Next Item No For Pick';
            DataClassification = ToBeClassified;
        }
        field(301; "Next Variant For Pick"; Code[10])
        {
            Caption = 'Next Variant For Pick';
            DataClassification = ToBeClassified;
        }
        field(302; "Next EAN For Pick"; Code[20])
        {
            Caption = 'Next EAN For Pick';
            DataClassification = ToBeClassified;
        }
        field(304; "Next Item Descr. For Pick"; Text[50])
        {
            Caption = 'Nächste Next Item Description For Pick';
            DataClassification = ToBeClassified;
        }
        field(305; "Next Bin Code For Pick"; Code[20])
        {
            Caption = 'Next Bin Code For Pick';
            DataClassification = ToBeClassified;
        }
        field(306; "Next Quantity For Pick"; Decimal)
        {
            Caption = 'Next Quantity For Pick';
            DataClassification = ToBeClassified;
        }
        field(308; "Next Bin Description For Pick"; Text[150])
        {
            Caption = 'Next Bin Description For Pick';
            DataClassification = ToBeClassified;
        }
        field(309; "Next Container No. For Pick"; Code[10])
        {
            Caption = 'Next Container No. For Pick';
            DataClassification = ToBeClassified;
        }
        field(310; "Next Scan Information 1"; Text[250])
        {
            Caption = 'Next Scan Information 1';
            DataClassification = ToBeClassified;
        }
        field(311; "Next Scan Information 2"; Text[250])
        {
            Caption = 'Next Scan Information 2';
            DataClassification = ToBeClassified;
        }
        field(312; "Next Scan Information 3"; Text[250])
        {
            Caption = 'Next Scan Information 3';
            DataClassification = ToBeClassified;
        }
        field(313; "Next Scan Information 4"; Text[250])
        {
            Caption = 'Next Scan Information 4';
            DataClassification = ToBeClassified;
        }
        field(314; "Next Scan Information 5"; Text[250])
        {
            Caption = 'Next Scan Information 5';
            DataClassification = ToBeClassified;
        }
        field(315; "Next Container Pic. For Pick"; BLOB)
        {
            Caption = 'Next Container Pic. For Pick';
            DataClassification = ToBeClassified;
            SubType = Bitmap;
        }
        field(316; "Next Source Document Line No."; Integer)
        {
            Caption = 'Next Source Document Line No.';
            DataClassification = ToBeClassified;
        }
        field(320; "Picking Complete"; Boolean)
        {
            Caption = 'Picking Complete';
            DataClassification = ToBeClassified;
        }
        field(400; "Last Item No. Scanned"; Code[20])
        {
            Caption = 'Last Item No. Scanned';
            DataClassification = ToBeClassified;
        }
        field(401; "Last Item Variant Scanned"; Code[10])
        {
            Caption = 'Last Item Variant Scanned';
            DataClassification = ToBeClassified;
        }
        field(402; "Last Item Description Scanned"; Text[50])
        {
            Caption = 'Last Item Description Scanned';
            DataClassification = ToBeClassified;
        }
        field(403; "Last Barcode Scanned"; Code[20])
        {
            Caption = 'Last Barcode Scanned';
            DataClassification = ToBeClassified;
        }
        field(404; "Last Bin Scanned"; Code[20])
        {
            Caption = 'Last Bin Scanned';
            DataClassification = ToBeClassified;
        }
        field(405; "Last Quantity Scanned"; Decimal)
        {
            Caption = 'Last Quantity Scanned';
            DataClassification = ToBeClassified;
        }
        field(406; "Last Bin Scanned Descr."; Text[150])
        {
            Caption = 'Last Bin Scanned Descr.';
            DataClassification = ToBeClassified;
        }
        field(409; "Las Container No. For Pick"; Code[10])
        {
            Caption = 'Last Container No. For Pick';
            DataClassification = ToBeClassified;
        }
        field(410; "Last Scan Text"; Text[100])
        {
            Caption = 'Last Scan Text';
            DataClassification = ToBeClassified;
        }
        field(411; "Last Scan Text 2"; Text[250])
        {
            Caption = 'Last Scan Text 2';
            DataClassification = ToBeClassified;
        }
        field(412; "Last Scan Text 3"; Text[250])
        {
            Caption = 'Last Scan Text 3';
            DataClassification = ToBeClassified;
        }
        field(450; "Inventory From Bin"; Decimal)
        {
            Caption = 'Inventory From Bin';
            DataClassification = ToBeClassified;
        }
        field(460; "Inventory To Bin"; Decimal)
        {
            Caption = 'Inventory To Bin';
            DataClassification = ToBeClassified;
        }
        field(600; "Transfer Bin Code"; Code[20])
        {
            Caption = 'Transfer Bin Code';
            DataClassification = ToBeClassified;
        }
        field(601; "Transfer Bin Scanned Descr."; Text[150])
        {
            Caption = 'Transfer Bin Scanned Descr.';
            DataClassification = ToBeClassified;
        }
        field(700; "Picking Carriage No."; Code[10])
        {
            Caption = 'Picking Carriage No.';
            DataClassification = ToBeClassified;
        }
        field(701; "Container No."; Code[10])
        {
            Caption = 'Container No.';
            DataClassification = ToBeClassified;
        }
        field(702; "Container Picture"; BLOB)
        {
            Caption = 'Container Picture';
            DataClassification = ToBeClassified;
            SubType = Bitmap;
        }
        field(800; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            DataClassification = ToBeClassified;
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(801; "Total Quantity Expected"; Decimal)
        {
            Caption = 'Total Quantity Expected';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(802; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 5;
        }
        field(803; EAN; Code[20])
        {
            Caption = 'EAN';
            DataClassification = ToBeClassified;
            TableRelation = EAN;
        }
        field(804; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            DataClassification = ToBeClassified;
        }
        field(805; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
        }
        field(806; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = ToBeClassified;
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(807; "Phys. Inventory Order No."; Code[20])
        {
            Caption = 'Phys. Inventory Order No.';
            DataClassification = ToBeClassified;
            TableRelation = "Phys. Invt. Order Header";
        }
        field(808; "Phys. Inventory Recording No."; Integer)
        {
            Caption = 'Phys. Inventory Recording No.';
            DataClassification = ToBeClassified;
            TableRelation = "Phys. Invt. Record Header"."Recording No." WHERE("Order No." = FIELD("Phys. Inventory Order No."));
        }
        field(809; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            DataClassification = ToBeClassified;
            TableRelation = "Reason Code";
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

