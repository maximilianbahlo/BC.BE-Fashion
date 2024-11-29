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
    DrillDownPageId = "BET FN IN DESADV Archive List";
    LookupPageId = "BET FN IN DESADV Archive List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN IN DESADV Header Arch"."No." where("Version No." = field("Version No."));
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the line has an processing error.';
        }
        field(4; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = const(5079482),
                                                                                           "Source No." = field("Document No."),
                                                                                           "Source Line No." = field("Line No."),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 BEDAV CZ 12.02.16, beterna BL 16.03.2017';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
        }
        field(101; "EAN (internal)"; Code[20])
        {
            Caption = 'EAN (internal)';
            ToolTip = 'Specifies the EAN (internal).';
        }
        field(102; "Delivery Qty (internal)"; Decimal)
        {
            Caption = 'Delivery Qty (internal)';
            ToolTip = 'Specifies the Delivery Qty (internal).';
        }
        field(103; "Location Code (internal)"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code (internal).';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#DESADV';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Position No."; Text[6])
        {
            Caption = 'Position No.';
            ToolTip = 'Specifies the Position No.';
        }
        field(1003; "Vendor Order No."; Text[35])
        {
            Caption = 'Vendor Order No.';
            ToolTip = 'Specifies the Vendor Order No.';
        }
        field(1004; "Delivery Receipt No."; Text[35])
        {
            Caption = 'Delivery Receipt No.';
            ToolTip = 'Specifies the Delivery Receipt No.';
        }
        field(1005; "Delivery Receipt Date"; Text[8])
        {
            Caption = 'Delivery Receipt Date';
            ToolTip = 'Specifies the Delivery Receipt Date.';
        }
        field(1006; "Shipping Date"; Text[8])
        {
            Caption = 'Shipping Date';
            ToolTip = 'Specifies the Shipping Date.';
        }
        field(1007; "Customer Order No."; Text[35])
        {
            Caption = 'Customer Order No.';
            ToolTip = 'Specifies the Customer Order No.';
        }
        field(1008; "Order Position No."; Text[6])
        {
            Caption = 'Order Position No.';
            ToolTip = 'Specifies the Order Position No.';
        }
        field(1009; "Order Date"; Text[8])
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(1010; "GLN Customer"; Text[13])
        {
            Caption = 'GLN Customer';
            ToolTip = 'Specifies the GLN of the customer.';
        }
        field(1011; "GLN Vendor"; Text[13])
        {
            Caption = 'GLN Vendor';
            ToolTip = 'Specifies the GLN of the vendor.';
        }
        field(1012; "GLN Consignee"; Text[13])
        {
            Caption = 'GLN Consignee';
            ToolTip = 'Specifies the GLN of the consignee.';
        }
        field(1013; EAN; Text[13])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
        }
        field(1014; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(1015; Size; Text[35])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the Size.';
        }
        field(1016; Colour; Text[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(1017; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1018; "Item Description"; Text[70])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(1019; "Delivery Qty"; Text[15])
        {
            Caption = 'Delivery Qty';
            ToolTip = 'Specifies the Delivery Qty.';
        }
        field(1020; "Measuring Unit"; Text[3])
        {
            Caption = 'Measuring Unit';
            ToolTip = 'Specifies the Measuring Unit.';
        }
        field(1021; "Order Response No."; Text[35])
        {
            Caption = 'Order Response No.';
            ToolTip = 'Specifies the Order Response No.';
        }
        field(1022; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
            ToolTip = 'Specifies the Customer Item No.';
        }
        field(1023; "GLN Distributive Channel"; Text[13])
        {
            Caption = 'GLN Distributive Channel';
            ToolTip = 'Specifies the GLN Distributive Channel.';
        }
        field(1024; "Additional Partner ID Vendor"; Text[35])
        {
            Caption = 'Additional Partner ID Vendor';
            ToolTip = 'Specifies the Additional Partner ID Vendor.';
        }
        field(1025; "GLN Branch"; Text[13])
        {
            Caption = 'GLN Branch';
            ToolTip = 'Specifies the GLN Branch.';
        }
        field(1026; "GLN Carrier"; Text[13])
        {
            Caption = 'GLN Carrier';
            ToolTip = 'Specifies the GLN Carrier.';
        }
        field(1027; "Purchasing Dept. Code"; Text[35])
        {
            Caption = 'Purchasing Dept. Code';
            ToolTip = 'Specifies the Purchasing Dept. Code.';
        }
        field(1028; EPC; Text[24])
        {
            Description = 'BEDAV BL 02.02.2017';
            ToolTip = 'Specifies the EPC.';
        }
        field(1029; EK; Text[15])
        {
            Description = 'BEDAV BL 02.02.2017';
            ToolTip = 'Specifies the EK.';
        }
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407701; "Item No. (internal)"; Code[20])
        {
            Caption = 'Item No. (internal)';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. (internal).';
        }
        field(5407702; "Variant Code (internal)"; Code[10])
        {
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No. (internal)"));
            ToolTip = 'Specifies the Variant Code (internal).';
        }
        field(5407703; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407704; "Purchase Order No. (int.)"; Code[20])
        {
            Caption = 'Purchase Order No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Purchase Order No. (internal).';
        }
        field(5407705; "Purchase Order Line No. (int.)"; Integer)
        {
            Caption = 'Purchase Order Line No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Purchase Order Line No. (internal).';
        }
        field(5407706; "Whse. Rcpt. No. (int.)"; Code[20])
        {
            Caption = 'Wareneingangsnr. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Whse. Rcpt. No. (internal).';
        }
        field(5407707; "Whse. Rcpt. Line No. (int.)"; Integer)
        {
            Caption = 'Whse. Rcpt. Line No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Whse. Rcpt. Line No. (internal).';
        }
        field(5407708; "Check Purchase Order"; Boolean)
        {
            Caption = 'Check Purchase Order';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407709; "Delivery Receipt No. (int.)"; Code[35])
        {
            Caption = 'Delivery Receipt No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Delivery Receipt No. (internal).';
        }
        field(5407710; "Vendor No. (int.)"; Code[20])
        {
            Caption = 'Vendor No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Vendor No. (internal).';
        }
        field(5407711; "Vendor Order No. (int.)"; Code[35])
        {
            Caption = 'Vendor Order No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Vendor Order No. (internal).';
        }
        field(5407712; "Location Name (int.)"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code (internal)")));
            Caption = 'Location Name (int.)';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Location Name (internal).';
        }
        field(5407713; "Purchase Price (int.)"; Decimal)
        {
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Purchase Price (internal).';
        }
        field(5407714; "VERPAC Line No."; Integer)
        {
            Caption = 'VERPAC Line No.';
            Description = 'BEDAV CZ 22.04.16';
            ToolTip = 'Specifies the VERPAC Line No.';
        }
        field(5407715; "Origin EAN"; Text[13])
        {
            Caption = 'Origin EAN';
            Description = 'BEDAV CZ 02.05.16';
            ToolTip = 'Specifies the Origin EAN.';
        }
        field(5407716; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'BEDAV CZ 02.05.16';
            ToolTip = 'Specifies if Line is ignored.';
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