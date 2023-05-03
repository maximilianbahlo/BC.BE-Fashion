/// <summary>
/// [olap-tool]
/// Modules: 
/// </summary>
page 5407614 "BET FN OLAP Setup Card"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OLAP Setup Card';
    PageType = Card;
    SourceTable = "BET FN OLAP Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control50008)
                {
                    ShowCaption = false;
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Caption = 'Description';
                    }
                    field("OLEDB User"; Rec."OLEDB User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OLEDB User.';
                        Caption = 'OLEDB User';
                    }
                    field("OLEDB PW"; Rec."OLEDB PW")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OLEDB PW.';
                        Caption = 'OLEDB PW';
                    }
                    field("Connection Timeout"; Rec."Connection Timeout")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Connection Timeout.';
                        Caption = 'Connection Timeout';
                    }
                    field("Command Timeout"; Rec."Command Timeout")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Command Timeout.';
                        Caption = 'Command Timeout';
                    }
                }
                field("API IP"; GetIP())
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the API IP';
                    Caption = 'API';
                    Editable = true;
                    Enabled = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                action("BE OLAP Guide")
                {
                    ApplicationArea = All;
                    Caption = 'BE OLAP Guide';
                    Tooltip = 'BE OLAP Guide';
                    Image = Setup;
                    trigger OnAction()
                    var
                        BETFNFashionSetupWizard: Codeunit "BET FN OLAP Setup Wizard";
                    begin
                        BETFNFashionSetupWizard.OpenWizard(true);
                    end;
                }
            }
        }

        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("BE OLAP Guide_Promoted"; "BE OLAP Guide")
                {
                }
            }
        }
    }
    procedure GetIP(): Text
    var
        Client: HTTPClient;
        Response: HttpResponseMessage;
        JObject: JsonObject;
        ResponseText: Text;
    begin
        if Client.get('https://api.ipify.org?format=json', Response) then
            if Response.IsSuccessStatusCode() then begin
                Response.Content.ReadAs(ResponseText);
                JObject.ReadFrom(ResponseText);
                exit(GetJsonTextField(JObject, 'ip'));
            end
    end;

    procedure GetJsonTextField(O: JsonObject; Member: Text): Text
    var
        Result: JsonToken;
    begin
        if O.Get(Member, Result) then
            exit(Result.AsValue().AsText())
    end;

}