/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
table 5232723 "Fashion Doc. Types Assigned"
{

    Caption = 'Assigned Attachment Types';
    DrillDownPageID = "Fashion Doc. Types Assigned";
    LookupPageID = "Fashion Doc. Types Assigned";

    fields
    {
        field(1; "Source Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table';
            TableRelation = "Fashion Document Source Tables";
        }
        field(2; "Attachment Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Attachment Type';
            NotBlank = true;
            TableRelation = "Attachment Type";

            trigger OnValidate()
            var
                AttachmentType_LT: Record "Attachment Type";
            begin
                if AttachmentType_LT.Get("Attachment Type") then
                    Description := AttachmentType_LT.Description
                else
                    Description := '';   // BEDAV USC 17.07.15
            end;
        }
        field(3; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; "Attachment Type Description"; Text[50])
        {

            CalcFormula = Lookup ("Attachment Type".Description WHERE(Code = FIELD("Attachment Type")));
            Caption = 'Attachment Type Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Output Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Output Sequence';
        }
        field(7; "Set Use for Factbox Scrolling"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Set Use for Factbox Scrolling';
        }
        field(8; "Create thumbnail"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create thumbnail';
        }
    }

    keys
    {
        key(Key1; "Source Table", "Attachment Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

