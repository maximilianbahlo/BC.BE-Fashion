/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079468 "BET FN OUT INVRPT Line"
{
    Caption = 'OUT INVRPT Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN OUT INVRPT Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(100; "EDI Export Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Export Entry No.';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#POSINR';
        }
        field(1002; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1003; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1004; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1005; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1006; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1007; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1008; "Current Inventory"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Current Inventory';
        }
        field(1009; "Inventory Withdraw Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Withdraw Quantity';
        }
        field(1010; "Outstanding Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Quantity';
        }
        field(1011; "Shortfall Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Shortfall Quantity';
        }
        field(1012; Receipts; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Receipts';
        }
        field(1013; "Inventory Movement Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Movement Quantity';
        }
        field(1014; "Returned Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Returned Quantity';
        }
        field(1015; "Inventory Correction Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Correction Quantity';
        }
        field(1016; "Reserved Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Reserved Quantity';
        }
        field(1017; "Available Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Available Quantity';
        }
        field(1018; "Return Customer"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Customer';
        }
        field(1019; "Return Central Whse. to Vendor"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Central Whse. to Vendor';
        }
        field(1020; "Exchange Quantity Branch"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Exchange Quantity Branch';
        }
        field(1021; "Realized Gross Sales Price"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price';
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
}