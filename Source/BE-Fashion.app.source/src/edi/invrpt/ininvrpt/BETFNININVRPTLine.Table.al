/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079466 "BET FN IN INVRPT Line"
{
    // BEDAV BL 10.01.2017 : Feld ID von "Manual Archived" von ID 5407700 zu ID 10005 geändert

    Caption = 'IN INVRPT Line';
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
        }
        field(4; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5079466),
                                                                                       "Source No." = field("Document No."),
                                                                                       "Source Line No." = field("Line No.")));
            Caption = 'Error Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Item Jnl. Line No."; Integer)
        {
            Caption = 'Item Jnl. Line No.';
            Editable = false;
        }
        field(100; "Inventory Qty. (internal)"; Decimal)
        {
            Caption = 'Inventory Qty. (internal)';
            DecimalPlaces = 0 : 5;
        }
        field(101; "Transfer Qty. (internal)"; Decimal)
        {
            Caption = 'Transfer Qty. (internal)';
            DecimalPlaces = 0 : 5;
        }
        field(110; "Origin EAN"; Text[13])
        {
            Caption = 'Origin EAN';
            Description = 'HB AxS 11.06.14';
        }
        field(111; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'HB AxS 11.06.14';
        }
        field(112; "Item No. (internal)"; Code[20])
        {
            Caption = 'Item No. (internal)';
            Description = 'HB AxS 11.06.14';
            TableRelation = Item;
        }
        field(113; "Variant Code (internal)"; Code[10])
        {
            Caption = 'Variant Code (internal)';
            Description = 'HB AxS 11.06.14';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No. (internal)"));
        }
        field(114; "Inventory Withdraw Qty. (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory withdraw Qty. (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'HB AxS 11.06.14';
        }
        field(116; "Inv. Correction Qty. (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Bestandskorrekturmenge (intern)';
            DecimalPlaces = 0 : 5;
            Description = 'HB AxS 11.06.14';
        }
        field(117; "Return Qty. Customer (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Return Qty. Customer (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'HB AxS 11.06.14';
        }
        field(118; "Return Qty. to Vendor (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Return Qty. to Vendor (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'HB AxS 11.06.14';
        }
        field(119; "Real. Gross Sales Price (int.)"; Decimal)
        {
            AutoFormatExpression = GetCurrency();
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Realized Gross Sales Price';
            Description = 'HB AxS 11.06.14';
        }
        field(120; "Internal Receipts (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Internal Receipts (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'HB AxS 20.06.14';
        }
        field(121; "Exchange Quantity Branch (int)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Exchange Quantity Branch (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'HB AxS 20.06.14';
        }
        field(122; "Transit Inventory (int.)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Transit Inventory (int.)';
            DecimalPlaces = 0 : 5;
            Description = 'HB AxS 20.06.14';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#POSINR';
        }
        field(1002; EAN; Text[13])
        {
            Caption = 'EAN Code';
        }
        field(1003; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
        }
        field(1004; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
        }
        field(1005; Size; Text[35])
        {
            Caption = 'Size';
        }
        field(1006; Colour; Text[35])
        {
            Caption = 'Colour Code';
        }
        field(1007; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
        }
        field(1008; "Current Inventory"; Text[15])
        {
            Caption = 'Current Inventory';
        }
        field(1009; "Inventory Withdraw Quantity"; Text[15])
        {
            Caption = 'Inventory Withdraw Quantity';
        }
        field(1010; "Outstanding Quantity"; Text[15])
        {
            Caption = 'Outstanding Quantity';
        }
        field(1011; "Shortfall Quantity"; Text[15])
        {
            Caption = 'Shortfall Quantity';
        }
        field(1012; Receipts; Text[15])
        {
            Caption = 'Receipts';
        }
        field(1013; "Inventory Movement Quantity"; Text[15])
        {
            Caption = 'Inventory Movement Quantity';
        }
        field(1014; "Returned Quantity"; Text[15])
        {
            Caption = 'Returned Quantity';
        }
        field(1015; "Inventory Correction Quantity"; Text[15])
        {
            Caption = 'Inventory Correction Quantity';
        }
        field(1016; "Reserved Quantity"; Text[15])
        {
            Caption = 'Reserved Quantity';
        }
        field(1017; "Available Quantity"; Text[15])
        {
            Caption = 'Available Quantity';
        }
        field(1018; "Return Customer"; Text[15])
        {
            Caption = 'Return Customer';
        }
        field(1019; "Return Central Whse. to Vendor"; Text[15])
        {
            Caption = 'Return Central Whse. to Vendor';
        }
        field(1020; "Exchange Quantity Branch"; Text[15])
        {
            Caption = 'Exchange Quantity Branch';
        }
        field(1021; "Realized Gross Sales Price"; Text[15])
        {
            Caption = 'Realized Gross Sales Price';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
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
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVRPT Line", "Document No.", "Line No.");
    end;

    procedure GetCurrency(): Code[10]
    var
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
    begin
        if ININVRPTHeader_LT.Get("Document No.") then
            exit(ININVRPTHeader_LT."Currency Code (internal)");
    end;
}