namespace BeTerna.Fashion.Warehouse;

page 5581084 "BET FN Whse. Rcpt. OCR Setup"
{
    ApplicationArea = All;
    Caption = 'Warehouse Receipt OCR Setup';
    PageType = Card;
    SourceTable = "BET FN Whse. Rcpt. OCR Setup";
    UsageCategory = Administration;
    Extensible = true;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(Foundry)
            {
                Caption = 'Microsoft Foundry';

                field("Azure OpenAI Endpoint"; Rec."Azure OpenAI Endpoint")
                {
                    trigger OnValidate()
                    begin
                        Rec.Modify(true);
                    end;
                }
                field("Model Deployment"; Rec."Model Deployment")
                {
                    trigger OnValidate()
                    begin
                        Rec.Modify(true);
                    end;
                }
                field("Azure AI Services Endpoint"; Rec."Azure AI Services Endpoint")
                {
                    trigger OnValidate()
                    begin
                        Rec.Modify(true);
                    end;
                }
                field(ApiKeyInput; ApiKeyInput)
                {
                    Caption = 'API Key';
                    ExtendedDatatype = Masked;
                    ToolTip = 'Specifies the API key. The key is stored securely and is not displayed again.';

                    trigger OnValidate()
                    begin
                        Rec.SetApiKey(ApiKeyInput);
                        Clear(ApiKeyInput);
                        ApiKeyConfigured := Rec.HasApiKey();
                    end;
                }
                field(ApiKeyConfigured; ApiKeyConfigured)
                {
                    Caption = 'API Key Configured';
                    Editable = false;
                    ToolTip = 'Specifies whether an API key is stored.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(DeleteApiKey)
            {
                ApplicationArea = All;
                Caption = 'Delete API Key';
                Image = Delete;
                ToolTip = 'Deletes the securely stored API key.';

                trigger OnAction()
                begin
                    Rec.DeleteApiKey();
                    ApiKeyConfigured := false;
                end;
            }
        }
        area(Promoted)
        {
            actionref(DeleteApiKeyPromoted; DeleteApiKey)
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        OCRSetup: Record "BET FN Whse. Rcpt. OCR Setup";
    begin
        if not OCRSetup.Get() then begin
            OCRSetup.Init();
            OCRSetup.Insert();
        end;

        Rec.Get();
        ApiKeyConfigured := Rec.HasApiKey();
    end;

    var
        ApiKeyInput: Text[250];
        ApiKeyConfigured: Boolean;
}