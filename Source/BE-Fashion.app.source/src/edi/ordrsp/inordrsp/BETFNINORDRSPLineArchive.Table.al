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
            Caption = 'Document No.';
            TableRelation = "BET FN IN ORDRSP Hdr Archive"."No." where("Version No." = field("Version No."));
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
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
            ToolTip = 'Specifies the Error Text.';
        }
        field(101; "EAN (internal)"; Code[20])
        {
            Caption = 'EAN (internal)';
            ToolTip = 'Specifies the EAN (internal).';
        }
        field(102; "Shipment Date from (internal)"; Date)
        {
            Caption = 'Shipment Date from (internal)';
            ToolTip = 'Specifies the Shipment Date from (internal).';
        }
        field(103; "Shipment Date to (internal)"; Date)
        {
            Caption = 'Shipment Date to (internal)';
            ToolTip = 'Specifies the Shipment Date to (internal).';
        }
        field(104; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
        }
        field(105; "Order Quantity (internal)"; Decimal)
        {
            Caption = 'Order Quantity (internal)';
            ToolTip = 'Specifies the Order Quantity (internal).';
        }
        field(106; "Net Price (internal)"; Decimal)
        {
            Caption = 'Net Price (internal)';
            ToolTip = 'Specifies the Net Price (internal).';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#ORDRSP';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Order Response No."; Text[35])
        {
            Caption = 'Order Response No.';
            ToolTip = 'Specifies the Order Response No.';
        }
        field(1003; "Message Function Code"; Text[2])
        {
            Caption = 'Message Function Code';
            ToolTip = 'Specifies the Message Function Code.';
        }
        field(1004; "Order Response Date"; Text[8])
        {
            Caption = 'Order Response Date';
            ToolTip = 'Specifies the Order Response Date.';
        }
        field(1005; "Vendor Order No."; Text[35])
        {
            Caption = 'Order No. Vendor';
            ToolTip = 'Specifies the Vendor Order No.';
        }
        field(1006; "Mobi Order No."; Text[35])
        {
            Caption = 'Mobi Order No.';
            ToolTip = 'Specifies the Mobi Order No.';
        }
        field(1007; "Customer Order No."; Text[35])
        {
            Caption = 'Customer Order No.';
            ToolTip = 'Specifies the Customer Order No.';
        }
        field(1008; "Shipment Date from"; Text[8])
        {
            Caption = 'Shipment Date from';
            ToolTip = 'Specifies the Shipment Date from.';
        }
        field(1009; "Shipment Date to"; Text[8])
        {
            Caption = 'Shipment Date to';
            ToolTip = 'Specifies the Shipment Date to.';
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
        field(1013; "GLN Invoice Recipient"; Text[13])
        {
            Caption = 'GLN Invoice Recipient';
            ToolTip = 'Specifies the GLN of the invoice recipient.';
        }
        field(1014; "GLN Invoicing Party"; Text[13])
        {
            Caption = 'ILN Invoicing Party';
            ToolTip = 'Specifies the GLN of the invoicing party.';
        }
        field(1015; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the Currency Code.';
        }
        field(1016; "Sales Campaign Code"; Text[35])
        {
            Caption = 'Sales Campaign Code';
            ToolTip = 'Specifies the Sales Campaign Code.';
        }
        field(1017; "Price Catalog Code"; Text[35])
        {
            Caption = 'Price Catalog Code';
            ToolTip = 'Specifies the Price Catalog Code.';
        }
        field(1018; "Position No."; Text[6])
        {
            Caption = 'Position No.';
            ToolTip = 'Specifies the Position No.';
        }
        field(1019; "Flag Main-/Sub Item"; Text[3])
        {
            Caption = 'Flag Main-/Sub Item';
            ToolTip = 'Specifies the Flag Main-/Sub Item.';
        }
        field(1020; "Activity Type"; Text[2])
        {
            Caption = 'Activity Type';
            ToolTip = 'Specifies the Activity Type.';
        }
        field(1021; EAN; Text[13])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
        }
        field(1022; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(1023; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
            ToolTip = 'Specifies the Customer Item No.';
        }
        field(1024; Size; Text[35])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the Size.';
        }
        field(1025; Colour; Text[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(1026; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1027; "Item Description"; Text[70])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(1028; "Order Quantity"; Text[15])
        {
            Caption = 'Order Quantity';
            ToolTip = 'Specifies the Order Quantity.';
        }
        field(1029; "Unit of Measure"; Text[3])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the Unit of Measure.';
        }
        field(1030; "Quantity Difference"; Text[15])
        {
            Caption = 'Quantity Difference';
            ToolTip = 'Specifies the Quantity Difference.';
        }
        field(1031; "Qty. Difference Reason Code"; Text[3])
        {
            Caption = 'Qty. Difference Reason Code';
            ToolTip = 'Specifies the Quantity Difference Reason Code.';
        }
        field(1032; "Changing Reason Code"; Text[3])
        {
            Caption = 'Changing Reason Code';
            ToolTip = 'Specifies the Changing Reason Code.';
        }
        field(1033; "Net Price"; Text[17])
        {
            Caption = 'Net Price';
            ToolTip = 'Specifies the Net Price.';
        }
        field(1034; "Suggested Retail Price"; Text[17])
        {
            Caption = 'Suggested Retail Price';
            ToolTip = 'Specifies the Suggested Retail Price.';
        }
        field(1035; "Cancelling Reason Code"; Text[35])
        {
            Caption = 'Cancelling Reason Code';
            ToolTip = 'Specifies the Cancelling Reason Code.';
        }
        field(1036; "GLN Branch"; Text[13])
        {
            Caption = 'GLN Branch';
            ToolTip = 'Specifies the GLN Branch.';
        }
        field(1037; "Miscellaneous Text"; Text[70])
        {
            Caption = 'Miscellaneous Text';
            ToolTip = 'Specifies the Miscellaneous Text.';
        }
        field(1038; "Price Base"; Text[6])
        {
            Caption = 'Price Base';
            Description = 'BEDAV BL 02.02.2017';
            ToolTip = 'Specifies the Price Base.';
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
        field(5407704; "Suggested Retail Price (int.)"; Decimal)
        {
            Caption = 'Suggested Retail Price (int.)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Suggested Retail Price (internal).';
        }
        field(5407705; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Purchase Order No.';
        }
        field(5407706; "Purchase Order Line No."; Integer)
        {
            Caption = 'Purchase Order Line No.';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Purchase Order Line No.';
        }
        field(5407707; "Customer Order No. (int.)"; Code[35])
        {
            Caption = 'Customer Order No. (int.)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Customer Order No. (internal).';
        }
        field(5407708; "Location Name (int.)"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name (int.)';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Location Name (internal).';
        }
        field(5407709; "Net Price (LCY) (internal)"; Decimal)
        {
            Caption = 'Net Price (internal)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Net Price (LCY) (internal).';
        }
        field(5407710; "Gr. Sales Price (internal)"; Decimal)
        {
            Caption = 'Gr. Sales Price (internal)';
            Description = 'BEDAV CZ 12.02.16';
            ToolTip = 'Specifies the Gr. Sales Price (internal).';
        }
        field(5407711; "Origin EAN"; Text[13])
        {
            Caption = 'Origin EAN';
            Description = 'BEDAV CZ 02.05.16';
            ToolTip = 'Specifies the Origin EAN.';
        }
        field(5407712; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'BEDAV CZ 02.05.16';
            ToolTip = 'Specifies if line is ignored.';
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