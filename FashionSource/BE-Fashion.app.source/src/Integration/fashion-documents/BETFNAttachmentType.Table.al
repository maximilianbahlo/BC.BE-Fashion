/// <summary>
/// This table stores the attachment type.
/// 
/// Modules: [fashion-documents]
/// </summary>
table 5138719 "BET FN Attachment Type"
{
    Caption = 'Attachment Type';
    DrillDownPageId = "BET FN Attachment Type";
    LookupPageId = "BET FN Attachment Type";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Doc Typ Assgd" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies a code for the attachment type.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description for the attachment type.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        DocTypAssgdExistErr: Label 'Attachment type %1 is assigned to table %2 and therefore cannot be deleted.', Comment = '%1: attachment type, %2: source table id';
    begin
        BETFNFashionDocTypAssgd.Reset();
        BETFNFashionDocTypAssgd.SetRange("Attachment Type", Code);
        if BETFNFashionDocTypAssgd.FindFirst() then
            Dialog.Error(DocTypAssgdExistErr, BETFNFashionDocTypAssgd."Attachment Type", BETFNFashionDocTypAssgd."Source Table");
    end;
}