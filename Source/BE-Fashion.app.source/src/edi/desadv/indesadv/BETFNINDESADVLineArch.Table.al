/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079484 "BET FN IN DESADV Line Arch"
{
    // BEDAV BL 02.02.2017 : Felder 1028/1029
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete (#891)

    Caption = 'IN DESADV Line Archive';
    DrillDownPageID = "BET FN IN DESADV Archive List";
    LookupPageID = "BET FN IN DESADV Archive List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN IN DESADV Header Arch"."No." where("Version No." = field("Version No."));
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(4; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = CONST(5079482),
                                                                                           "Source No." = field("Document No."),
                                                                                           "Source Line No." = field("Line No."),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 BEDAV CZ 12.02.16, beterna BL 16.03.2017';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "EAN (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN (internal)';
        }
        field(102; "Delivery Qty (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Qty (internal)';
        }
        field(103; "Location Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#DESADV';
        }
        field(1002; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1003; "Vendor Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Order No.';
        }
        field(1004; "Delivery Receipt No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt No.';
        }
        field(1005; "Delivery Receipt Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt Date';
        }
        field(1006; "Shipping Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Date';
        }
        field(1007; "Customer Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Order No.';
        }
        field(1008; "Order Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Position No.';
        }
        field(1009; "Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
        }
        field(1010; "GLN Customer"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Customer';
        }
        field(1011; "GLN Vendor"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Vendor';
        }
        field(1012; "GLN Consignee"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Consignee';
        }
        field(1013; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1014; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1015; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1016; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1017; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1018; "Item Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(1019; "Delivery Qty"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Qty';
        }
        field(1020; "Measuring Unit"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Measuring Unit';
        }
        field(1021; "Order Response No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response No.';
        }
        field(1022; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1023; "GLN Distributive Channel"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Distributive Channel';
        }
        field(1024; "Additional Partner ID Vendor"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Additional Partner ID Vendor';
        }
        field(1025; "GLN Branch"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Branch';
        }
        field(1026; "GLN Carrier"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Carrier';
        }
        field(1027; "Purchasing Dept. Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Dept. Code';
        }
        field(1028; EPC; Text[24])
        {
            DataClassification = CustomerContent;
            Description = 'BEDAV BL 02.02.2017';
        }
        field(1029; EK; Text[15])
        {
            DataClassification = CustomerContent;
            Description = 'BEDAV BL 02.02.2017';
        }
        field(10001; "Time Archived"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(10004; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Archived';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407701; "Item No. (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. (internal)';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = Item;
        }
        field(5407702; "Variant Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No. (internal)"));
        }
        field(5407703; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407704; "Purchase Order No. (int.)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5407705; "Purchase Order Line No. (int.)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order Line No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407706; "Whse. Rcpt. No. (int.)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Wareneingangsnr. (int.)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407707; "Whse. Rcpt. Line No. (int.)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Rcpt. Line No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407708; "Check Purchase Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Purchase Order';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407709; "Delivery Receipt No. (int.)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407710; "Vendor No. (int.)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407711; "Vendor Order No. (int.)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Order No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407712; "Location Name (int.)"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code (internal)")));
            Caption = 'Location Name (int.)';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407713; "Purchase Price (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407714; "VERPAC Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'VERPAC Line No.';
            Description = 'BEDAV CZ 22.04.16';
        }
        field(5407715; "Origin EAN"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin EAN';
            Description = 'BEDAV CZ 02.05.16';
        }
        field(5407716; "Ignore Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Line';
            Description = 'BEDAV CZ 02.05.16';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Version No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN DESADV Line", "Document No.", "Line No."); //beterna BL 16.03.2017
    end;
}