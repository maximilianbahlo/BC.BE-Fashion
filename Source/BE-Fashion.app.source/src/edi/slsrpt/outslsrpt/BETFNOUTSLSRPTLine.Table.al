/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079463 "BET FN OUT SLSRPT Line"
{
    Caption = 'OUT SLSRPT Line';
    LookupPageID = "BET FN OUT SLSRPT Subpage";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN OUT SLSRPT Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Source Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source  Entry No.';
            Editable = false;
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
            Description = '#ORTSLS';
        }
        field(1002; "GLN Point of Sale"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Point of Sale';
        }
        field(1003; "Sales Period Beginning"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period Beginning';
        }
        field(1004; "Sales Period End"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period End';
        }
        field(1005; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1006; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1007; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1008; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1009; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1010; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1011; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1012; "Sales Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Quantity';
        }
        field(1013; "Unit of Measure"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
        }
        field(1014; "Realized Sales Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Sales Price';
        }
        field(1015; "Original Sales Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Original Sales Price';
        }
        field(1016; "Sales Slip No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Slip No.';
        }
        field(1017; "Time (Sales Slip)"; Text[4])
        {
            DataClassification = CustomerContent;
            Caption = 'Time (Sales Slip)';
        }
        field(1018; "Customer No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
        }
        field(1019; "Reduction Type"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Type';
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