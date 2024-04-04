/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079459 "BET FN OUT ORDERS Line"
{
    Caption = 'OUT ORDERS Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN OUT ORDERS Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(101; "Source Subtype"; Enum "Purchase Document Type")
        {
            Caption = 'Source Subtype';
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(103; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#POSORD';
        }
        field(1002; "Position No."; Text[6])
        {
            Caption = 'Position No.';
        }
        field(1003; "Flag Main-/Sub Item"; Text[3])
        {
            Caption = 'Flag Main-/Sub Item';
        }
        field(1004; EAN; Text[13])
        {
            Caption = 'EAN Code';
        }
        field(1005; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
        }
        field(1006; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
        }
        field(1007; Size; Text[35])
        {
            Caption = 'Size';
        }
        field(1008; Colour; Text[35])
        {
            Caption = 'Colour Code';
        }
        field(1009; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
        }
        field(1010; "Item Description"; Text[70])
        {
            Caption = 'Item Description';
        }
        field(1011; "Order Quantity"; Text[15])
        {
            Caption = 'Order Quantity';
        }
        field(1012; "Unit of Measure"; Text[3])
        {
            Caption = 'Unit of Measure';
        }
        field(1013; "Net Price"; Text[17])
        {
            Caption = 'Net Price';
        }
        field(1014; "Suggested Retail Price"; Text[17])
        {
            Caption = 'Suggested Retail Price';
        }
        field(1015; "Form-/Model Code"; Text[35])
        {
            Caption = 'Form-/Model Code';
        }
        field(1016; "Form-/Model Description"; Text[35])
        {
            Caption = 'Form-/Model Description';
        }
        field(1017; "Number of Packages"; Text[8])
        {
            Caption = 'Number of Packages';
        }
        field(1018; "Packing Type"; Text[7])
        {
            Caption = 'Packing Type';
        }
        field(1019; "Stock No."; Text[35])
        {
            Caption = 'Stock No.';
        }
        field(1020; "GLN Branch"; Text[13])
        {
            Caption = 'GLN Branch';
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