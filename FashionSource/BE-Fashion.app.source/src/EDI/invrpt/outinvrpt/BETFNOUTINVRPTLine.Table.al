/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079468 "BET FN OUT INVRPT Line"
{
    Caption = 'OUT INVRPT Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN OUT INVRPT Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(100; "EDI Export Entry No."; Integer)
        {
            Caption = 'EDI Export Entry No.';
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