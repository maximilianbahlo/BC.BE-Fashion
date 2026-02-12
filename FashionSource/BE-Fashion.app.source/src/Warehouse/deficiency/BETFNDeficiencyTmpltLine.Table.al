/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594093 "BET FN Deficiency Tmplt Line"
{
    Caption = 'Deficiency Template Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Deficiency Task" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Deficiency Tmplt Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Headline,Task';
            OptionMembers = Headline,Task;
            ToolTip = 'Specifies the Type.';
        }
        field(4; "Task No."; Code[10])
        {
            Caption = 'Task No.';
            TableRelation = "BET FN Deficiency Task";
            ToolTip = 'Specifies the Task No.';
            trigger OnValidate()
            var
                BETFNDeficiencyTask: Record "BET FN Deficiency Task";
            begin
                TestField(Type, Type::Task);
                if (xRec."Task No." <> "Task No.") and BETFNDeficiencyTask.Get("Task No.") then begin
                    Description := BETFNDeficiencyTask.Description;
                    "Description 2" := BETFNDeficiencyTask."Description 2";
                    "Base Quantity" := BETFNDeficiencyTask."Base Quantity";
                    "Unit Price (LCY)" := BETFNDeficiencyTask."Price (LCY)";
                end;
            end;
        }
        field(5; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(6; "Base Quantity"; Decimal)
        {
            Caption = 'Base Quantity';
            DecimalPlaces = 0 : 5;
            MaxValue = 1;
            MinValue = 0;
            ToolTip = 'Specifies the Base Quantity.';
        }
        field(7; "Unit Price (LCY)"; Decimal)
        {
            Caption = 'Unit Price (LCY)';
            ToolTip = 'Specifies the Unit Price (LCY).';
        }
        field(8; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(9; "Description 2"; Text[80])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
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

