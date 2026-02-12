/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079492 "BET FN VERPAC Line"
{
    Caption = 'VERPAC Line';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN VERPAC";
    DrillDownPageId = "BET FN VERPAC";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN OUT DESADV Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(4; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(5; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Hierarchical ID No."; Text[12])
        {
            Caption = 'Hierarchical ID No.';
            ToolTip = 'Specifies the Hierarchical ID No.';
        }
        field(1003; "No. of packages per hierarchy"; Text[8])
        {
            Caption = 'No. of packages per hierarchy';
            ToolTip = 'Specifies the number of packages per hierarchy.';
        }
        field(1004; "Packing Type"; Text[7])
        {
            Caption = 'Packing Type';
            ToolTip = 'Specifies the Packing Type.';
        }
        field(1005; "Total Net Weight"; Text[21])
        {
            Caption = 'Total Net Weight';
            ToolTip = 'Specifies the Total Net Weight.';
        }
        field(1006; "Total Gross Weight"; Text[21])
        {
            Caption = 'Total Gross Weight';
            ToolTip = 'Specifies the Total Gross Weight.';
        }
        field(1007; "Measuring Unit Weight"; Text[3])
        {
            Caption = 'Measuring Unit Weight';
            ToolTip = 'Specifies the Measuring Unit Weight.';
        }
        field(1008; Length; Text[20])
        {
            Caption = 'Length';
            ToolTip = 'Specifies the Length.';
        }
        field(1009; Width; Text[20])
        {
            Caption = 'Width';
            ToolTip = 'Specifies the Width.';
        }
        field(1010; Height; Text[20])
        {
            Caption = 'Height';
            ToolTip = 'Specifies the Height.';
        }
        field(1011; "Measuring Unit of Dimensions"; Text[3])
        {
            Caption = 'Measuring Unit of Dimensions';
            ToolTip = 'Specifies the Measuring Unit of Dimensions.';
        }
        field(1012; "Label Indicator Code"; Text[3])
        {
            Caption = 'Label Indicator Code';
            ToolTip = 'Specifies the Label Indicator Code.';
        }
        field(1013; "First ID NVE"; Text[35])
        {
            Caption = 'First ID NVE';
            ToolTip = 'Specifies the First ID NVE.';
        }
        field(1014; "Last ID NVE"; Text[35])
        {
            Caption = 'Last ID NVE';
            ToolTip = 'Specifies the Last ID NVE.';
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