/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
table 5232723 "BET FN Fashion Doc Typ Assgd"
{
    Caption = 'Assigned Attachment Types';
    DrillDownPageID = "BET FN Fashion Doc Typ Assgd";
    LookupPageID = "BET FN Fashion Doc Typ Assgd";
    DataClassification = CustomerContent;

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
#pragma warning disable AL0432
        field(4; "Storage Type"; Enum "BET FN FN Doc Stg Provider")
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Type';
            ObsoleteState = Pending;
            ObsoleteReason = 'replaced by field "Storage Type Ex"';
            ObsoleteTag = '20.4';

            trigger OnValidate()
            var
                BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
                RecordRef: RecordRef;
            begin
                if Rec."Storage Type" = Rec."Storage Type"::"Azure Blob Storage" then
                    if BETFNFashionDocSrcTabs.Get(Rec."Source Table") then begin
                        RecordRef.Open(Rec."Source Table");
                        Rec."Az Storage Directory" := CopyStr(LowerCase(RecordRef.Caption()), 1, MaxStrLen(Rec."Az Storage Directory"));
                    end;
            end;
        }
#pragma warning restore AL0432
        field(5; "Attachment Type Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Attachment Type".Description where(Code = field("Attachment Type")));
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
            InitValue = true;
        }
        field(9; "Delete Storage File"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Storage File';
            InitValue = true;
        }
        field(13; Timeout; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Timeout';
            MinValue = 0;
        }
        field(14; "Az Shared Key"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Az Shared Key';
            ExtendedDatatype = Masked;
            ObsoleteState = Pending;
            ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';

            trigger OnValidate()
            begin
                if (Rec."Az Shared Access Signature" <> '') and (xRec."Az Shared Key" <> Rec."Az Shared Key") and (Rec."Az Shared Key" <> '') then
                    Rec."Az Shared Access Signature" := '';
            end;
        }
        field(15; "Az Storage Account"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Az Storage Account';
        }
        field(16; "Az Storage Container"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Az Storage Container';
        }
        field(17; "Az Storage Directory"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Az Storage Directory';
        }
        field(18; "Az Shared Access Signature"; Text[1024])
        {
            DataClassification = CustomerContent;
            Caption = 'Az Shared Access Signature';
            ExtendedDatatype = Masked;
            ObsoleteState = Pending;
            ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';

            trigger OnValidate()
            begin
                if (Rec."Az Shared Key" <> '') and (xRec."Az Shared Access Signature" <> Rec."Az Shared Access Signature") and (Rec."Az Shared Access Signature" <> '') then
                    Rec."Az Shared Key" := '';
            end;
        }
        field(19; "Storage Type Ex"; Enum "BET FN FN Doc Stg Provider Ex")
        {
            DataClassification = CustomerContent;
            Caption = 'Storage Type';

            trigger OnValidate()
            var
                BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
                RecordRef: RecordRef;
            begin
                if Rec."Storage Type Ex" = Rec."Storage Type Ex"::"Azure Blob Storage" then
                    if BETFNFashionDocSrcTabs.Get(Rec."Source Table") then begin
                        RecordRef.Open(Rec."Source Table");
                        Rec."Az Storage Directory" := CopyStr(LowerCase(RecordRef.Caption()), 1, MaxStrLen(Rec."Az Storage Directory"));
                    end;
            end;
        }
        field(20; "Shrink Image"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Shrink Image';
        }
    }

    keys
    {
        key(Key1; "Source Table", "Attachment Type")
        {
            Clustered = true;
        }
    }

    internal procedure SetAzSharedKey(AzSharedKey: Text)
    begin
        IsolatedStorage.Set('FNDoc-AzSharedKey', AzSharedKey, DataScope::Module);
    end;

    internal procedure SetAzSharedAccessSignature(AzSharedAccessSignature: Text)
    begin
        IsolatedStorage.Set('FNDoc-AzSharedAccessSignature', AzSharedAccessSignature, DataScope::Module);
    end;

    procedure GetAzSharedKey(): Text
    var
        AzSharedKey: Text;
    begin
        if IsolatedStorage.Get('FNDoc-AzSharedKey', DataScope::Module, AzSharedKey) then
            exit(AzSharedKey);
    end;

    procedure GetAzSharedAccessSignature(): Text
    var
        AzSharedAccessSignature: Text;
    begin
        if IsolatedStorage.Get('FNDoc-AzSharedAccessSignature', DataScope::Module, AzSharedAccessSignature) then
            exit(AzSharedAccessSignature);
    end;
}