/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
table 5407677 "BET FN MDE Process"
{
    Caption = 'MDE Process';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
        }
        field(10; Type; Option)
        {
            Caption = 'Type';
            DataClassification = CustomerContent;
            OptionCaption = ' ,Put-away from Receipt,Free Put-away,Free Take,Picking,Phys. Inventory,,,Removal,,Warehouse Correction,,Scan Whse. Receipt,Multi Picking,One Item Picking';
            OptionMembers = " ","Put-away from Receipt","Free Put-away","Free Take",Picking,"Phys. Inventory",,,Removal,,"Warehouse Correction",,"Scan Whse. Receipt","Multi Picking","One Item Picking";
        }
        field(11; "Is Cancel"; Boolean)
        {
            Caption = 'Is Cancel';
            DataClassification = CustomerContent;
        }
        field(12; "Is Stock Out"; Boolean)
        {
            Caption = 'Is Stock Out';
            DataClassification = CustomerContent;
        }
        field(50; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(60; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(61; "Source Document Type"; Enum "Warehouse Activity Type")
        {
            Caption = 'Source Document Type';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(62; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(99; "Scan Input"; Code[20])
        {
            Caption = 'Scan Input';
            DataClassification = CustomerContent;
        }
        field(100; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            DataClassification = CustomerContent;
        }
        field(101; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(102; Barcode; Code[20])
        {
            Caption = 'Barcode';
            DataClassification = CustomerContent;
        }
        field(103; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(104; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(106; "Item Description"; Text[50])
        {
            Caption = 'Item Description';
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteReason = 'Pending Removal Fieldlenght';
            ObsoleteTag = '22.4';
        }
        field(107; Colour; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(108; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            DataClassification = CustomerContent;
        }
        field(109; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(110; Size; Code[10])
        {
            Caption = 'Size Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(111; "First Bin allready ass."; Code[20])
        {
            Caption = 'First Bin already assigned';
            DataClassification = CustomerContent;
        }
        field(112; "First Bin allready ass. Desc."; Text[150])
        {
            Caption = 'First Bin already ass. Desc.';
            DataClassification = CustomerContent;
        }
        field(113; "First Bin allready ass. Qty"; Decimal)
        {
            Caption = 'First Bin already ass. Qty.';
            DataClassification = CustomerContent;
        }
        field(114; "First Bin Text"; Text[100])
        {
            Caption = 'First Bin Text';
            DataClassification = CustomerContent;
        }
        field(115; "Bin Scanned Descr."; Text[150])
        {
            Caption = 'Bin Scanned Descr.';
            DataClassification = CustomerContent;
        }
        field(116; "Curr. Package to Pick in"; Code[20])
        {
            Caption = 'Curr. Package to Pick in';
            DataClassification = CustomerContent;
        }
        field(117; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            DataClassification = CustomerContent;
            TableRelation = "Warehouse Receipt Header"."No.";
        }
        field(118; "Whse. Shipment No."; Code[20])
        {
            Caption = 'Whse. Shipment No.';
            DataClassification = CustomerContent;
            TableRelation = "Warehouse Shipment Header"."No.";
        }
        field(119; "Item Descr."; Text[100])
        {
            Caption = 'Item Description';
            DataClassification = CustomerContent;
        }

        field(130; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
            TableRelation = Item."No. 2";
        }
        field(200; "Ready to Post"; Boolean)
        {
            Caption = 'Ready to Post';
            DataClassification = CustomerContent;
        }
        field(210; "Scan State"; Integer)
        {
            Caption = 'Scan State';
            DataClassification = CustomerContent;
        }
        field(300; "Next Item No For Pick"; Code[20])
        {
            Caption = 'Next Item No. For Pick';
            DataClassification = CustomerContent;
        }
        field(301; "Next Variant For Pick"; Code[10])
        {
            Caption = 'Next Variant For Pick';
            DataClassification = CustomerContent;
        }
        field(302; "Next EAN For Pick"; Code[20])
        {
            Caption = 'Next EAN For Pick';
            DataClassification = CustomerContent;
        }
        field(304; "Next Item Descr. For Pick"; Text[100])
        {
            Caption = 'Next Item Description For Pick';
            DataClassification = CustomerContent;
        }
        field(305; "Next Bin Code For Pick"; Code[20])
        {
            Caption = 'Next Bin Code For Pick';
            DataClassification = CustomerContent;
        }
        field(306; "Next Quantity For Pick"; Decimal)
        {
            Caption = 'Next Quantity For Pick';
            DataClassification = CustomerContent;
        }
        field(308; "Next Bin Description For Pick"; Text[150])
        {
            Caption = 'Next Bin Description For Pick';
            DataClassification = CustomerContent;
        }
        field(309; "Next Container No. For Pick"; Code[10])
        {
            Caption = 'Next Container No. For Pick';
            DataClassification = CustomerContent;
        }
        field(310; "Next Scan Information 1"; Text[250])
        {
            Caption = 'Next Scan Information 1';
            DataClassification = CustomerContent;
        }
        field(311; "Next Scan Information 2"; Text[250])
        {
            Caption = 'Next Scan Information 2';
            DataClassification = CustomerContent;
        }
        field(312; "Next Scan Information 3"; Text[250])
        {
            Caption = 'Next Scan Information 3';
            DataClassification = CustomerContent;
        }
        field(313; "Next Scan Information 4"; Text[250])
        {
            Caption = 'Next Scan Information 4';
            DataClassification = CustomerContent;
        }
        field(314; "Next Scan Information 5"; Text[250])
        {
            Caption = 'Next Scan Information 5';
            DataClassification = CustomerContent;
        }
        field(315; "Next Container Pic. For Pick"; BLOB)
        {
            Caption = 'Next Container Pic. For Pick';
            DataClassification = CustomerContent;
            SubType = Bitmap;
        }
        field(316; "Next Source Document Line No."; Integer)
        {
            Caption = 'Next Source Document Line No.';
            DataClassification = CustomerContent;
        }
        field(320; "Picking Complete"; Boolean)
        {
            Caption = 'Picking Complete';
            DataClassification = CustomerContent;
        }
        field(400; "Last Item No. Scanned"; Code[20])
        {
            Caption = 'Last Item No. Scanned';
            DataClassification = CustomerContent;
        }
        field(401; "Last Item Variant Scanned"; Code[10])
        {
            Caption = 'Last Item Variant Scanned';
            DataClassification = CustomerContent;
        }
        field(402; "Last Item Description Scanned"; Text[100])
        {
            Caption = 'Last Item Description Scanned';
            DataClassification = CustomerContent;
        }
        field(403; "Last Barcode Scanned"; Code[20])
        {
            Caption = 'Last Barcode Scanned';
            DataClassification = CustomerContent;
        }
        field(404; "Last Bin Scanned"; Code[20])
        {
            Caption = 'Last Bin Scanned';
            DataClassification = CustomerContent;
        }
        field(405; "Last Quantity Scanned"; Decimal)
        {
            Caption = 'Last Quantity Scanned';
            DataClassification = CustomerContent;
        }
        field(406; "Last Bin Scanned Descr."; Text[150])
        {
            Caption = 'Last Bin Scanned Descr.';
            DataClassification = CustomerContent;
        }
        field(409; "Las Container No. For Pick"; Code[10])
        {
            Caption = 'Last Container No. For Pick';
            DataClassification = CustomerContent;
        }
        field(410; "Last Scan Text"; Text[100])
        {
            Caption = 'Last Scan Text';
            DataClassification = CustomerContent;
        }
        field(411; "Last Scan Text 2"; Text[250])
        {
            Caption = 'Last Scan Text 2';
            DataClassification = CustomerContent;
        }
        field(412; "Last Scan Text 3"; Text[250])
        {
            Caption = 'Last Scan Text 3';
            DataClassification = CustomerContent;
        }
        field(450; "Inventory From Bin"; Decimal)
        {
            Caption = 'Inventory From Bin';
            DataClassification = CustomerContent;
        }
        field(460; "Inventory To Bin"; Decimal)
        {
            Caption = 'Inventory To Bin';
            DataClassification = CustomerContent;
        }
        field(600; "Transfer Bin Code"; Code[20])
        {
            Caption = 'Transfer Bin Code';
            DataClassification = CustomerContent;
        }
        field(601; "Transfer Bin Scanned Descr."; Text[150])
        {
            Caption = 'Transfer Bin Scanned Descr.';
            DataClassification = CustomerContent;
        }
        field(700; "Picking Carriage No."; Code[10])
        {
            Caption = 'Picking Carriage No.';
            DataClassification = CustomerContent;
        }
        field(701; "Container No."; Code[10])
        {
            Caption = 'Container No.';
            DataClassification = CustomerContent;
        }
        field(702; "Container Picture"; BLOB)
        {
            Caption = 'Container Picture';
            DataClassification = CustomerContent;
            SubType = Bitmap;
        }
        field(800; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            DataClassification = CustomerContent;
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
        }
        field(801; "Total Quantity Expected"; Decimal)
        {
            Caption = 'Total Quantity Expected';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(802; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(803; EAN; Code[20])
        {
            Caption = 'EAN Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN EAN";
        }
        field(804; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            DataClassification = CustomerContent;
        }
        field(805; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            DataClassification = CustomerContent;
        }
        field(806; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
        }
        field(807; "Phys. Inventory Order No."; Code[20])
        {
            Caption = 'Phys. Inventory Order No.';
            DataClassification = CustomerContent;
            TableRelation = "Phys. Invt. Order Header";
        }
        field(808; "Phys. Inventory Recording No."; Integer)
        {
            Caption = 'Phys. Inventory Recording No.';
            DataClassification = CustomerContent;
            TableRelation = "Phys. Invt. Record Header"."Recording No." where("Order No." = field("Phys. Inventory Order No."));
        }
        field(809; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            DataClassification = CustomerContent;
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

