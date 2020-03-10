table 5232723 "Fashion Doc. Types Assigned"
{
    // BEDAV DAN 15.04.2014 Neu erstellt für FDOC
    // BEDAV LT 26.03.15 LoopUp/DrillDownPage ID eintragen
    // BEDAV USC 17.07.15 Korrektur in Attachment Type - OnValidate
    // beterna DAN 18.05.17 #896 Vorgabe für Blättern hinterlegen

    Caption = 'Fashion Document Types Assigned';
    DrillDownPageID = "Fashion Doc. Types Assigned";
    LookupPageID = "Fashion Doc. Types Assigned";

    fields
    {
        field(1; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            TableRelation = "Fashion Document Source Tables";
        }
        field(2; "Attachment Type"; Code[10])
        {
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
            Caption = 'Description';
        }
        field(5; "Attachment Type Description"; Text[50])
        {
            CalcFormula = Lookup ("Attachment Type".Description WHERE(Code = FIELD("Attachment Type")));
            Caption = 'Attacment Type Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Output Sequence"; Integer)
        {
            Caption = 'Output Sequence';
        }
        field(7; "Set Use for Scrolling"; Boolean)
        {
            Caption = 'Set Use for Scrolling';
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

