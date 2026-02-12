/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
table 5232723 "BET FN Fashion Doc Typ Assgd"
{
    Caption = 'Assigned Attachment Types';
    DrillDownPageId = "BET FN Fashion Doc Typ Assgd";
    LookupPageId = "BET FN Fashion Doc Typ Assgd";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Attachment Type" = r,
                      tabledata "BET FN Fashion Doc Src Tabs" = r;

    fields
    {
        field(1; "Source Table"; Integer)
        {
            Caption = 'Source Table';
            TableRelation = "BET FN Fashion Doc Src Tabs";
            ToolTip = 'Specifies the source table id where the external documents are assigned to.';
        }
        field(2; "Attachment Type"; Code[10])
        {
            Caption = 'Attachment Type';
            NotBlank = true;
            TableRelation = "BET FN Attachment Type";
            ToolTip = 'Specifies the attachment type that is assigned to the source table.';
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
            Caption = 'Description';
            ToolTip = 'Specifies the description. Can be used for additional description of the assignment.';
        }
#pragma warning disable AL0432
        field(4; "Storage Type"; Enum "BET FN FN Doc Stg Provider")
        {
            Caption = 'Storage Type';
            ObsoleteState = Removed;
            ObsoleteReason = 'replaced by field "Storage Type Ex"';
            ObsoleteTag = '20.4';
        }
#pragma warning restore AL0432
        field(5; "Attachment Type Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Attachment Type".Description where(Code = field("Attachment Type")));
            Caption = 'Attachment Type Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the description of the attachment type.';
        }
        field(6; "Output Sequence"; Integer)
        {
            Caption = 'Output Sequence';
            ToolTip = 'Specifies the output sequence of the attached files, e.g. on reports.';
        }
        field(7; "Set Use for Factbox Scrolling"; Boolean)
        {
            Caption = 'Set Use for Factbox Scrolling';
            ToolTip = 'Specifies if the use for factbox scrolling is set by default for this attachment type.';
        }
        field(8; "Create thumbnail"; Boolean)
        {
            Caption = 'Create thumbnail';
            InitValue = true;
            ToolTip = 'Specifies if a thumbnail is created for external files. The thumbnail is used in images and factboxes. This is suggested for all images.';
        }
        field(9; "Delete Storage File"; Boolean)
        {
            Caption = 'Delete Storage File';
            InitValue = true;
            ToolTip = 'Specifies if a file will be physically deleted in the implemented storage when the external document record is deleted.';
        }
        field(13; Timeout; Integer)
        {
            Caption = 'Timeout';
            MinValue = 0;
            ToolTip = 'Specifies the duration in milliseconds to wait before the request times out. Timeout is used for fetching files with Attachment Type "URL".';
        }
        field(14; "Az Shared Key"; Text[100])
        {
            Caption = 'Az Shared Key';
            ExtendedDatatype = Masked;
            ObsoleteState = Removed;
            ObsoleteReason = '#25413 Removed - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';
            ToolTip = 'Specifies the Azure Blob Storage Shared Key.';
        }
        field(15; "Az Storage Account"; Text[50])
        {
            Caption = 'Az Storage Account';
            ToolTip = 'Specifies the Azure Blob Storage Account.';
        }
        field(16; "Az Storage Container"; Text[50])
        {
            Caption = 'Az Storage Container';
            ToolTip = 'Specifies the Azure Blob Storage Container.';
        }
        field(17; "Az Storage Directory"; Text[50])
        {
            Caption = 'Az Storage Directory';
            ToolTip = 'Specifies the Azure Blob Storage Directory.';
        }
        field(18; "Az Shared Access Signature"; Text[1024])
        {
            Caption = 'Az Shared Access Signature';
            ExtendedDatatype = Masked;
            ObsoleteState = Removed;
            ObsoleteReason = '#25413 Removed - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';
            ToolTip = 'Specifies the value of the Az Shared Access Signature field.';
        }
        field(19; "Storage Type Ex"; Enum "BET FN FN Doc Stg Provider Ex")
        {
            Caption = 'Storage Type';
            ToolTip = 'Specifies the value of the Storage Type field.';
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
            Caption = 'Shrink Image';
            ToolTip = 'Specifies if an image will be shrunk for the thumbnail.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38279 Pending removal - functionality moved to field "Create thumbnail" (will be removed on version 29)';
            ObsoleteTag = '26.5';
        }

        field(21; "SAS Expiry Date"; DateTime)
        {
            Caption = 'SAS-token Expiry Date';
            ToolTip = 'Specifies the SAS-token Expiry Date';
            ObsoleteState = Pending;
            ObsoleteReason = '#35642 Pending removal - field will be removed not needed for AZ shared access signature.';
            ObsoleteTag = '25.2';
        }
        field(22; "Adjust Resolution"; Boolean)
        {
            Caption = 'Adjust Resolution';
            ToolTip = 'Specifies if an image will be adjusted for the thumbnail, so that it isn''t cut off.';
        }
        field(23; "Default Resolution"; Integer)
        {
            Caption = 'Default Resolution';
            ToolTip = 'Specifies the heigth/width default resolution for the thumbnail.';
            InitValue = 320;
        }
    }

    keys
    {
        key(Key1; "Source Table", "Attachment Type")
        {
            Clustered = true;
        }
    }

    var
        FNDocAzSharedKeyTok: Label 'FNDoc-AzSharedKey', Locked = true;
        FNDocAzSharedAccessSignatureTok: Label 'FNDoc-AzSharedAccessSignature', Locked = true;

    /// <summary>
    /// Sets the Azure Shared Key for the specified Storage Account.
    /// </summary>
    /// <param name="AzSharedKey"></param>
    [NonDebuggable]
    procedure SetAzSharedKey(AzSharedKey: Text)
    var
        AzSharedKeySecretText: SecretText;
    begin
        AzSharedKeySecretText := Format(AzSharedKey);
        IsolatedStorage.Set(this.GetIsolatedStorageKey(Rec."Az Storage Account"), AzSharedKeySecretText, DataScope::Module);
    end;

    /// <summary>
    /// Sets the Azure Shared Access Signature for the specified Storage Account and Container.
    /// </summary>
    /// <param name="AzSharedAccessSignature"></param>
    [NonDebuggable]
    procedure SetAzSharedAccessSignature(AzSharedAccessSignature: Text)
    var
        AzSharedAccessSignatureSecret: SecretText;
    begin
        AzSharedAccessSignatureSecret := Format(AzSharedAccessSignature);
        IsolatedStorage.Set(this.GetIsolatedStorageKey(Rec."Az Storage Account", Rec."Az Storage Container"), AzSharedAccessSignatureSecret, DataScope::Module);
    end;

    [Obsolete('#35642 Pending removal - use GetAzSharedKeySecretText()', '25.2')]
    [NonDebuggable]
    procedure GetAzSharedKey(): Text
    var
        AzSharedKey: Text;
    begin
        if IsolatedStorage.Get(this.FNDocAzSharedKeyTok, DataScope::Module, AzSharedKey) then
            exit(AzSharedKey);
    end;

    [Obsolete('#35642 Pending removal - use GetAzSharedAccessSignatureSecret()', '25.2')]
    [NonDebuggable]
    procedure GetAzSharedAccessSignature(): Text
    var
        AzSharedAccessSignature: Text;
    begin
        if IsolatedStorage.Get(this.FNDocAzSharedAccessSignatureTok, DataScope::Module, AzSharedAccessSignature) then
            exit(AzSharedAccessSignature);
    end;

    /// <summary>
    /// Gets the Azure Shared Access Signature Secret Text for the specified Storage Account and Container.
    /// </summary>
    /// <returns>Returns the Azure Shared Access Signature as Secret Text.</returns>
    [NonDebuggable]
    procedure GetAzSharedAccessSignatureSecret(): SecretText
    var
        AzSharedAccessSignature: SecretText;
    begin
        if IsolatedStorage.Get(this.GetIsolatedStorageKey(Rec."Az Storage Account", Rec."Az Storage Container"), DataScope::Module, AzSharedAccessSignature) then
            exit(AzSharedAccessSignature);
    end;

    /// <summary>
    /// Gets the Azure Shared Key Secret Text for the specified Storage Account.
    /// </summary>
    /// <returns>Returns the Azure Shared Key as Secret Text.</returns>
    [NonDebuggable]
    procedure GetAzSharedKeySecretText(): SecretText
    var
        AzSharedKey: SecretText;
    begin
        if IsolatedStorage.Get(this.GetIsolatedStorageKey(Rec."Az Storage Account"), DataScope::Module, AzSharedKey) then
            exit(AzSharedKey);
    end;

    internal procedure GetIsolatedStorageKey(StorageAccount: Text[50]): Text
    begin
        exit(this.FNDocAzSharedKeyTok + '_' + StorageAccount);
    end;

    internal procedure GetIsolatedStorageKey(StorageAccount: Text[50]; StorageContainer: Text[50]): Text
    begin
        exit(this.FNDocAzSharedAccessSignatureTok + '_' + StorageAccount + '_' + StorageContainer);
    end;
}