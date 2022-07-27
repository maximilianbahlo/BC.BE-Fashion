/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079492 "BET FN VERPAC Line"
{
    Caption = 'VERPAC Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN OUT DESADV Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(4; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(5; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#VERPAC';
        }
        field(1002; "Hierarchical ID No."; Text[12])
        {
            DataClassification = CustomerContent;
            Caption = 'Hierarchical ID No.';
        }
        field(1003; "No. of packages per hierarchy"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'No. of packages per hierarchy';
        }
        field(1004; "Packing Type"; Text[7])
        {
            DataClassification = CustomerContent;
            Caption = 'Packing Type';
        }
        field(1005; "Total Net Weight"; Text[21])
        {
            DataClassification = CustomerContent;
            Caption = 'Total Net Weight';
        }
        field(1006; "Total Gross Weight"; Text[21])
        {
            DataClassification = CustomerContent;
            Caption = 'Total Gross Weight';
        }
        field(1007; "Measuring Unit Weight"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Measuring Unit Weight';
        }
        field(1008; Length; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Length';
        }
        field(1009; Width; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Width';
        }
        field(1010; Height; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Height';
        }
        field(1011; "Measuring Unit of Dimensions"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Measuring Unit of Dimensions';
        }
        field(1012; "Label Indicator Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Indicator Code';
        }
        field(1013; "First ID NVE"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'First ID NVE';
        }
        field(1014; "Last ID NVE"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Last ID NVE';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Source No.", "Source Type", "Source Subtype")
        {
        }
    }

    fieldgroups
    {
    }
}