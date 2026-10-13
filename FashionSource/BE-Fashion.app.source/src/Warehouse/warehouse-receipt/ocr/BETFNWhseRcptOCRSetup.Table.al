namespace BeTerna.Fashion.Warehouse;

table 5581078 "BET FN Whse. Rcpt. OCR Setup"
{
    Caption = 'Warehouse Receipt OCR Setup';
    DataClassification = CustomerContent;
    Access = Internal;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
            NotBlank = true;
        }
        field(2; "Azure OpenAI Endpoint"; Text[250])
        {
            Caption = 'Azure OpenAI Endpoint';
            ToolTip = 'Specifies the Azure OpenAI endpoint, for example https://resource.openai.azure.com/openai/v1.';
        }
        field(3; "Model Deployment"; Text[100])
        {
            Caption = 'Model Deployment';
            ToolTip = 'Specifies the deployment name of the model used to extract warehouse receipt documents.';
        }
        field(4; "Azure AI Services Endpoint"; Text[250])
        {
            Caption = 'Azure AI Services Endpoint';
            ToolTip = 'Specifies the Azure AI Services endpoint used for document layout analysis, for example https://resource.cognitiveservices.azure.com.';
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }

    var
        ApiKeyTok: Label 'BET-FN-Whse-Rcpt-OCR-Api-Key', Locked = true;

    [NonDebuggable]
    internal procedure SetApiKey(ApiKey: Text)
    var
        ApiKeySecret: SecretText;
    begin
        ApiKeySecret := Format(ApiKey);
        IsolatedStorage.Set(ApiKeyTok, ApiKeySecret, DataScope::Company);
    end;

    [NonDebuggable]
    internal procedure GetApiKey(): SecretText
    var
        ApiKeySecret: SecretText;
    begin
        if IsolatedStorage.Get(ApiKeyTok, DataScope::Company, ApiKeySecret) then
            exit(ApiKeySecret);
    end;

    internal procedure HasApiKey(): Boolean
    begin
        exit(IsolatedStorage.Contains(ApiKeyTok, DataScope::Company));
    end;

    internal procedure DeleteApiKey(): Boolean
    begin
        if not HasApiKey() then
            exit(true);

        exit(IsolatedStorage.Delete(ApiKeyTok, DataScope::Company));
    end;
}