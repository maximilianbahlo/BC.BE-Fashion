/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
table 5407668 "BET FN Sanction Template Line"
{
    Caption = 'Sanction Template Line';
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - table will be replaced by new table BET FN Deficiency Tmplt Line';
    ObsoleteTag = '20.2';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Sanction Template Hdr";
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
            TableRelation = "BET FN Sanction Task";

            trigger OnValidate()
            var
                SanctionTask_LT: Record "BET FN Sanction Task";
            begin
                TestField(Type, Type::Task);
                if (xRec."Task No." <> "Task No.") and SanctionTask_LT.Get("Task No.") then begin
                    Description := SanctionTask_LT.Description;
                    "Description 2" := SanctionTask_LT."Description 2";
                    "Base Quantity" := SanctionTask_LT."Base Quantity";
                    "Unit Price (LCY)" := SanctionTask_LT."Price (LCY)";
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

