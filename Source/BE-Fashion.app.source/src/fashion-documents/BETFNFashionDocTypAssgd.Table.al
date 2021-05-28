#if ONPREM
/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
table 5232723 "BET FN Fashion Doc Typ Assgd"
{

    Caption = 'Assigned Attachment Types';
    DrillDownPageID = "BET FN Fashion Doc Typ Assgd";
    LookupPageID = "BET FN Fashion Doc Typ Assgd";

    fields
    {
        field(1; "Source Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table';
            TableRelation = "BET FN Fashion Doc Src Tabs";
        }
        field(2; "Attachment Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Attachment Type';
            NotBlank = true;
            TableRelation = "BET FN Attachment Type";

            trigger OnValidate()
            var
                AttachmentType_LT: Record "BET FN Attachment Type";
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

            CalcFormula = Lookup("BET FN Attachment Type".Description WHERE(Code = FIELD("Attachment Type")));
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
        field(9; "Basic Auth"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Basic Authentication';
        }
        field(10; "HTTP Request Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Request Password';
        }
        field(11; "HTTP Request User"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Request User';
        }
        field(12; "Default Windows Auth"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Windows Authentication';
        }
        field(13; "Timeout"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Timeout';
            MinValue = 0;
        }
        field(4; "Storage Type"; Enum "BET FN Fashion Doc. Storage Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Type';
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
#endif