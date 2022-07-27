/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594093 "BET FN Deficiency Tmplt Line"
{
    Caption = 'Deficiency Template Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Deficiency Tmplt Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Headline,Task';
            OptionMembers = Headline,Task;
        }
        field(4; "Task No."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Task No.';
            TableRelation = "BET FN Deficiency Task";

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
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(6; "Base Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Base Quantity';
            DecimalPlaces = 0 : 5;
            MaxValue = 1;
            MinValue = 0;
        }
        field(7; "Unit Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price (LCY)';
        }
        field(8; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
        }
        field(9; "Description 2"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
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

