/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079472 "BET FN IN ORDRSP Line Archive"
{
    // BEDAV BL 02.02.2017 : Feld 1038
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete Trigger (#891)

    Caption = 'IN ORDRSP Line Archive';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN IN ORDRSP Hdr Archive"."No." where("Version No." = field("Version No."));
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

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = const(5079470),
                                                                                           "Source No." = field("Document No."),
                                                                                           "Source Line No." = field("Line No."),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 BEDAV CZ 12.02.16 FlowField, beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "EAN (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN (internal)';
        }
        field(102; "Shipment Date from (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date from (internal)';
        }
        field(103; "Shipment Date to (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date to (internal)';
        }
        field(104; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(105; "Order Quantity (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity (internal)';
        }
        field(106; "Net Price (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Net Price (internal)';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#ORDRSP';
        }
        field(1002; "Order Response No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response No.';
        }
        field(1003; "Message Function Code"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Function Code';
        }
        field(1004; "Order Response Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Response Date';
        }
        field(1005; "Vendor Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No. Vendor';
        }
        field(1006; "Mobi Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Mobi Order No.';
        }
        field(1007; "Customer Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Order No.';
        }
        field(1008; "Shipment Date from"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date from';
        }
        field(1009; "Shipment Date to"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date to';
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
        field(1013; "GLN Invoice Recipient"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Invoice Recipient';
        }
        field(1014; "GLN Invoicing Party"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Invoicing Party';
        }
        field(1015; "Currency Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(1016; "Sales Campaign Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Campaign Code';
        }
        field(1017; "Price Catalog Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Catalog Code';
        }
        field(1018; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1019; "Flag Main-/Sub Item"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Flag Main-/Sub Item';
        }
        field(1020; "Activity Type"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Activity Type';
        }
        field(1021; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1022; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1023; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1024; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1025; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1026; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1027; "Item Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(1028; "Order Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity';
        }
        field(1029; "Unit of Measure"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
        }
        field(1030; "Quantity Difference"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity Difference';
        }
        field(1031; "Qty. Difference Reason Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Difference Reason Code';
        }
        field(1032; "Changing Reason Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Changing Reason Code';
        }
        field(1033; "Net Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Net Price';
        }
        field(1034; "Suggested Retail Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
        }
        field(1035; "Cancelling Reason Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancelling Reason Code';
        }
        field(1036; "GLN Branch"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Branch';
        }
        field(1037; "Miscellaneous Text"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Miscellaneous Text';
        }
        field(1038; "Price Base"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Base';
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
        field(5407704; "Suggested Retail Price (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price (int.)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407705; "Purchase Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order No.';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407706; "Purchase Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order Line No.';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407707; "Customer Order No. (int.)"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Order No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407708; "Location Name (int.)"; Text[100])
        {

            CalcFormula = lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name (int.)';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407709; "Net Price (LCY) (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Net Price (internal)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407710; "Gr. Sales Price (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gr. Sales Price (internal)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407711; "Origin EAN"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin EAN';
            Description = 'BEDAV CZ 02.05.16';
        }
        field(5407712; "Ignore Line"; Boolean)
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
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN ORDRSP Line", "Document No.", "Line No."); //beterna BL 16.03.2017
    end;
}