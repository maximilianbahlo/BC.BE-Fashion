#pragma implicitwith disable
page 5079415 "BET FN BE-Code Setup"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Card;
    ShowFilter = false;
    SourceTable = "BET FN BE-Code Setup";
    UsageCategory = Administration;
    Caption = 'BE-Code Setup';

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Connection checked"; Rec."Connection checked")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies if the setup connection is checked.';
                }
                field("Server-API-URL"; Rec."Server-API-URL")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Server-API-URL.';
                }
                field("Use BasicAuth"; Rec."Use BasicAuth")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if HTTP basic authentification should be used.';
                }
                field(Username; Rec.Username)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the username for HTTP basic authentification.';
                }
                field(Password; Password_G)
                {
                    ApplicationArea = All;
                    Caption = 'Password';
                    ExtendedDatatype = Masked;
                    ToolTip = 'Specifies the password for HTTP basic authentification.';

                    trigger OnValidate()
                    var
                        BETFNBECodeFunctions: Codeunit "BET FN BE-Code Functions";
                    begin
                        BETFNBECodeFunctions.EncryptValue(Rec.Password, Password_G);
                    end;
                }
                field("API Token"; Rec."API Token")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the API Token.';
                }
                field("Enable Requests"; Rec."Enable Requests")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if requests should be enabled.';
                }
                field("COMMIT Before Send"; Rec."COMMIT Before Send")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the system must commit before sending a request.';
                }
                field("Pause between requests (ms)"; Rec."Pause between requests (ms)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pause between requests in milliseconds.';
                }
                field("Max No.of request retries"; Rec."Max No. of request retries")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of request retries.';
                }
            }
            group(Artikelbarcodes)
            {
                field("Enable Item Identifier Subs."; Rec."Enable Item Identifier Subs.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether to enable Item Identifier Subs.';
                }
                field("Item Identifier API Path"; Rec."Item Identifier API Path")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Identifier API Path.';
                }
                field("Item Identifier Parameters"; Rec."Item Identifier Parameters")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Identifier Parameters.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Action1117300014)
            {
                action(CheckConnection)
                {
                    ApplicationArea = All;
                    Caption = 'Check Connection';
                    Image = CheckList;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedOnly = true;
                    ToolTip = 'Checks the service connection.';

                    trigger OnAction()
                    var
                        BETFNBECodeFunctions: Codeunit "BET FN BE-Code Functions";
                    begin
                        BETFNBECodeFunctions.CheckRestWebService();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetValues();
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;

    var
        Password_G: Text;

    local procedure GetValues()
    var
        BETFNBECodeFunctions: Codeunit "BET FN BE-Code Functions";
    begin
        if not IsNullGuid(Rec.Password) then
            Password_G := BETFNBECodeFunctions.DecryptValue(Rec.Password);
    end;
}

#pragma implicitwith restore

