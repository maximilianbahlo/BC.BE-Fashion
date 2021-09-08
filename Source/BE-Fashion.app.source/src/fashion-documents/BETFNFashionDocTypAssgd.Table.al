/// <summary>
/// 
/// Modules: [fashion-documents]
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
                BETFNAttachmentType: Record "BET FN Attachment Type";
            begin
                if BETFNAttachmentType.Get("Attachment Type") then
                    Description := BETFNAttachmentType.Description
                else
                    Description := '';
            end;
        }
        field(3; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Storage Type"; Enum "BET FN FN Doc Stg Provider")
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Type';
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
#if ONPREM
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
#endif
        field(13; "Timeout"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Timeout';
            MinValue = 0;
        }
#if ONPREM
        field(14; "Local Network Share Base Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Local Network Share Base Path';

            trigger OnValidate()
            var
                FileManagement: Codeunit "File Management";
                NotExistingErr: Label 'Directory ''%1'' does not exist. Uploads to this directory will fail.', Comment = '%1 = path';
                FileNameErr: Label '%1 is not a valide file name.', Comment = '%1 = file name';
            begin
                Rec.TestField("Storage Type", Rec."Storage Type"::"Local Network Share");
                if (xRec."Local Network Share Base Path" <> Rec."Local Network Share Base Path") and (Rec."Local Network Share Base Path" <> '') then begin
                    if not FileManagement.IsValidFileName(Rec."Local Network Share Base Path") then
                        Error(FileNameErr);

                    if not FileManagement.ServerDirectoryExists(Rec."Local Network Share Base Path") then
                        Message(NotExistingErr, "Local Network Share Base Path");
                end;
            end;
        }
#endif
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