table 5079492 "VERPAC Line"
{
    Caption = 'VERPAC Line';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "OUT DESADV Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(4; "Source Subtype"; Option)
        {
            Caption = 'Herkunftsunterart';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9";
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Herkunftsnr.';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#VERPAC';
        }
        field(1002; "Hierarchical ID No."; Text[12])
        {
            Caption = 'Hierarchical ID No.';
        }
        field(1003; "No. of packages per hierarchy"; Text[8])
        {
            Caption = 'No. of packages per hierarchy';
        }
        field(1004; "Packing Type"; Text[7])
        {
            Caption = 'Packing Type';
        }
        field(1005; "Total Net Weight"; Text[21])
        {
            Caption = 'Total Net Weight';
        }
        field(1006; "Total Gross Weight"; Text[21])
        {
            Caption = 'Total Gross Weight';
        }
        field(1007; "Measuring Unit Weight"; Text[3])
        {
            Caption = 'Measuring Unit Weight';
        }
        field(1008; Length; Text[20])
        {
            Caption = 'Length';
        }
        field(1009; Width; Text[20])
        {
            Caption = 'Width';
        }
        field(1010; Height; Text[20])
        {
            Caption = 'Height';
        }
        field(1011; "Measuring Unit of Dimensions"; Text[3])
        {
            Caption = 'Measuring Unit of Dimensions';
        }
        field(1012; "Label Indicator Code"; Text[3])
        {
            Caption = 'Label Indicator Code';
        }
        field(1013; "First ID NVE"; Text[35])
        {
            Caption = 'First ID NVE';
        }
        field(1014; "Last ID NVE"; Text[35])
        {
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

