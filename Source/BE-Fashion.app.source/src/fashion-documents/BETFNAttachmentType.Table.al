/// <summary>
/// This table stores the attachment type.
/// 
/// Modules: [fashion-documents]
/// </summary>
table 5138719 "BET FN Attachment Type"
{
    Caption = 'Attachment Type';
    DrillDownPageID = "BET FN Attachment Type";
    LookupPageID = "BET FN Attachment Type";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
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