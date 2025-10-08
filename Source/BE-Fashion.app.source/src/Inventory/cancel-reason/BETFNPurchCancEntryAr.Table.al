table 5079426 "BET FN Purch. Canc. Entry Ar."
{
    Caption = 'Purchase Cancel Entry Archive';
    LookupPageId = "BET FN Purch Canc. Entries Ar.";
    DrillDownPageId = "BET FN Purch Canc. Entries Ar.";
    DataClassification = CustomerContent;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Access = Internal;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
            AutoIncrement = true;
        }
        field(2; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No.';
        }
        field(4; "Document Line No."; Integer)
        {
            Caption = 'Source Line No.';
            ToolTip = 'Specifies the Source Line No.';
        }
        field(5; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the Quantity.';
            DecimalPlaces = 0 : 5;
        }
        field(6; "Cancel Reason Code"; Code[10])
        {
            Caption = 'Cancel Reason Code';
            ToolTip = 'Specifies the Cancel Reason Code.';
            TableRelation = "BET FN Cancel Reason";
        }
        field(7; "Cancel (Date)"; Date)
        {
            Caption = 'Cancel (Date)';
            ToolTip = 'Specifies the Cancel (Date).';
        }
        field(8; "Cancel (Time)"; Time)
        {
            Caption = 'Cancel (Time)';
            ToolTip = 'Specifies the Cancel (Time).';
        }
        field(9; "Cancel (User)"; Code[50])
        {
            Caption = 'Cancel (User)';
            ToolTip = 'Specifies the Cancel (User).';
            TableRelation = User;
        }
        field(100; "Cancel Reason Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Cancel Reason".Description where(Code = field("Cancel Reason Code")));
            Caption = 'Cancel Reason Description';
            ToolTip = 'Specifies the Cancel Reason Description.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1000; "Version No."; Integer)
        {
            Caption = 'Source Version No.';
            ToolTip = 'Specifies the Source Version No.';
        }
        field(1001; "Doc. No. Occurrence"; Integer)
        {
            Caption = 'Source Doc. No. Occurrence';
            ToolTip = 'Specifies the Source Doc. No. Occurrence.';
        }
    }
    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Doc. No. Occurrence", "Version No.", "Document Line No.")
        {
        }
    }
    fieldgroups
    {
    }
}
