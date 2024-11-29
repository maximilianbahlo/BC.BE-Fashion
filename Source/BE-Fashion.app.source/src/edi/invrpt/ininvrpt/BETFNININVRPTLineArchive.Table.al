/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407720 "BET FN IN INVRPT Line Archive"
{
    // BEDAV BL 17.01.2017 : Feld 1022 "Whse. Rcpt. Qty." gelöscht --> nicht im Import verwendet (#815)
    // BEDAV BL 01.02.2017 : div. Felder eingefügt
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete

    Caption = 'IN INVRPT Line Archive';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN IN INVRPT Header"."No.";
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

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = const(5079466),
                                                                                           "Source No." = field("Document No."),
                                                                                           "Source Line No." = field("Line No."),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = 'beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
        }
        field(22; "Item Jnl. Line No."; Integer)
        {
            Caption = 'Item Jnl. Line No.';
            Editable = false;
            ToolTip = 'Specifies the Item Jnl. Line No.';
        }
        field(100; "Inventory Qty. (internal)"; Decimal)
        {
            Caption = 'Inventory Qty. (internal)';
            ToolTip = 'Specifies the Inventory Qty. (internal).';
        }
        field(101; "Transfer Qty. (internal)"; Decimal)
        {
            Caption = 'Transfer Qty. (internal)';
            ToolTip = 'Specifies the Transfer Qty. (internal).';
        }
        field(110; "Origin EAN"; Text[13])
        {
            Caption = 'Origin EAN';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(111; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies if Line is ignored.';
        }
        field(112; "Item No. (internal)"; Code[20])
        {
            Caption = 'Item No. (internal)';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. (internal).';
        }
        field(113; "Variant Code (internal)"; Code[10])
        {
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No. (internal)"));
            ToolTip = 'Specifies the Variant Code (internal).';
        }
        field(114; "Inventory Withdraw Qty. (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory withdraw Qty. (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Inventory Withdraw Qty. (internal).';
        }
        field(116; "Inv. Correction Qty. (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inv. Correction Qty. (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Inv. Correction Qty. (internal).';
        }
        field(117; "Return Qty. Customer (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Return Qty. Customer (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Return Qty. Customer (internal).';
        }
        field(118; "Return Qty. to Vendor (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Return Qty. to Vendor (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Return Qty. to Vendor (internal).';
        }
        field(119; "Real. Gross Sales Price (int.)"; Decimal)
        {
            AutoFormatExpression = GetCurrency();
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Realized Gross Sales Price';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Real. Gross Sales Price (internal).';
        }
        field(120; "Internal Receipts (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Internal Receipts (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Internal Receipts (internal).';
        }
        field(121; "Exchange Quantity Branch (int)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Exchange Quantity Branch (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Exchange Quantity Branch (int).';
        }
        field(122; "Transit Inventory (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Transit Inventory (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Transit Inventory (internal).';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; EAN; Text[13])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
        }
        field(1003; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(1004; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
            ToolTip = 'Specifies the Customer Item No.';
        }
        field(1005; Size; Text[35])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the Size.';
        }
        field(1006; Colour; Text[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(1007; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1008; "Current Inventory"; Text[15])
        {
            Caption = 'Current Inventory';
            ToolTip = 'Specifies the Current Inventory.';
        }
        field(1009; "Inventory Withdraw Quantity"; Text[15])
        {
            Caption = 'Inventory Withdraw Quantity';
            ToolTip = 'Specifies the Inventory Withdraw Quantity.';
        }
        field(1010; "Outstanding Quantity"; Text[15])
        {
            Caption = 'Outstanding Quantity';
            ToolTip = 'Specifies the Outstanding Quantity.';
        }
        field(1011; "Shortfall Quantity"; Text[15])
        {
            Caption = 'Shortfall Quantity';
            ToolTip = 'Specifies the Shortfall Quantity.';
        }
        field(1012; Receipts; Text[15])
        {
            Caption = 'Receipts';
            ToolTip = 'Specifies the Receipts.';
        }
        field(1013; "Inventory Movement Quantity"; Text[15])
        {
            Caption = 'Inventory Movement Quantity';
            ToolTip = 'Specifies the Inventory Movement Quantity.';
        }
        field(1014; "Returned Quantity"; Text[15])
        {
            Caption = 'Returned Quantity';
            ToolTip = 'Specifies the Returned Quantity.';
        }
        field(1015; "Inventory Correction Quantity"; Text[15])
        {
            Caption = 'Inventory Correction Quantity';
            ToolTip = 'Specifies the Inventory Correction Quantity.';
        }
        field(1016; "Reserved Quantity"; Text[15])
        {
            Caption = 'Reserved Quantity';
            ToolTip = 'Specifies the Reserved Quantity.';
        }
        field(1017; "Available Quantity"; Text[15])
        {
            Caption = 'Available Quantity';
            ToolTip = 'Specifies the Available Quantity.';
        }
        field(1018; "Return Customer"; Text[15])
        {
            Caption = 'Return Customer';
            ToolTip = 'Specifies the Return Customer.';
        }
        field(1019; "Return Central Whse. to Vendor"; Text[15])
        {
            Caption = 'Return Central Whse. to Vendor';
            ToolTip = 'Specifies the Return Central Whse. to Vendor.';
        }
        field(1020; "Exchange Quantity Branch"; Text[15])
        {
            Caption = 'Exchange Quantity Branch';
            ToolTip = 'Specifies the Exchange Quantity Branch.';
        }
        field(1021; "Realized Gross Sales Price"; Text[15])
        {
            Caption = 'Realized Gross Sales Price';
            ToolTip = 'Specifies the Realized Gross Sales Price.';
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
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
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
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVRPT Line", "Document No.", "Line No."); //beterna BL 16.03.2017
    end;

    procedure GetCurrency(): Code[10]
    var
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
    begin
        if ININVRPTHeader_LT.Get("Document No.") then
            exit(ININVRPTHeader_LT."Currency Code (internal)");
    end;
}