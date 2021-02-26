/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407604 "BET FN Http Setups"
{

    ApplicationArea = All;
    Caption = 'HTTP Setups';
    CardPageID = "BET FN Http Setup";
    DeleteAllowed = true;
    Editable = false;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "BET FN HTTP Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshop channel code.';
                    Visible = true;
                }
                field("Webshop Channel Description"; Rec."Webshop Channel Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the description of the webshop channel.';
                }
                field("Max No.of http request channel"; Rec."Max No. of HTTP Requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum number of changes that will be processed. Changes for another channel are then processed preferentially.';
                }
                field("HTTP Request Url"; Rec."HTTP Request URL")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the URL that is called via http request.';
                }
                field("HTTP Request BasicAuth"; Rec."Basic Auth")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if basic authorization is used for the http request.';
                }
                field("HTTP Request User"; Rec."HTTP Request User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that is called for the http request (BasicAuth).';
                }
                field("HTTP Request Password"; Rec."HTTP Request Password")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that is called for the http request (BasicAuth).';
                    ExtendedDatatype = Masked;
                }
                field("Default Windows Auth"; Rec."Default Windows Auth")
                {
                    ApplicationArea = All;
                    Tooltip = 'Sets the HttpClient credentials to use the default network credentials for Windows authentication.';
                }
                field("Send HTTP Requests"; Rec."Send HTTP Requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests are active.';
                }
                field("COMMIT Before Sending"; Rec."COMMIT Before Sending")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a commit will be executed before and after each http request.';
                }
                field("Sleep Time between requests"; Rec."Sleep Time between Requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sleep time in milliseconds between requests.';
                }
                field("Successful Endpoint Response"; Rec."Successful Endpoint Response")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the response of the endpoint that identifies a successful http request.';
                }
                field("Timeout"; Rec."Timeout")
                {
                    ApplicationArea = All;
                    Tooltip = 'Sets the duration in milliseconds to wait before the request times out.';
                }
                field("Activate Item Request"; Rec."Activate Item Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';

                }
                field("Update Item Command"; Rec."Update Item Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Item Command LU"; Rec."Update Item Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }

                field("Activate Stock Request"; Rec."Activate Stock Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Stock Command"; Rec."Update Stock Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Stock Command LU"; Rec."Update Stock Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Stock Doc. Request"; Rec."Activate Stock Doc. Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Stock Doc. Command"; Rec."Update Stock Doc. Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Stock Doc. Command LU"; Rec."Update Stock Doc. Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Price Request"; Rec."Activate Price Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Price Command"; Rec."Update Price Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Price Command LU"; Rec."Update Price Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Dyn.Attribute Request"; Rec."Activate Dyn.Attribute Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Dyn.Attribute Command"; Rec."Update Dyn.Attribute Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update DynAttribute Command LU"; Rec."Update DynAttribute Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Freetext Attr.Request"; Rec."Activate Freetext Attr.Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Freetext Attr. Command"; Rec."Update Freetext Attr. Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update FreetextAttr.Command LU"; Rec."Update FreetextAttr.Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Brand Request"; Rec."Activate Brand Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Brand Command"; Rec."Update Brand Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Brand Command LU"; Rec."Update Brand Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate StoreCategory Request"; Rec."Activate ShopCategory Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Store Category Command"; Rec."Update Shop Category Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Store Cat. Command LU"; Rec."Update Shop Cat. Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Contact Request"; Rec."Activate Contact Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Contact Command"; Rec."Update Contact Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Contact Command LU"; Rec."Update Contact Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Location Request"; Rec."Activate Location Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Location Command"; Rec."Update Location Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Location Command LU"; Rec."Update Location Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Web Doc Process Req."; Rec."Activate Web Doc Process Req.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Web Doc Process Command"; Rec."Update Web Doc Process Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Web Doc Process Com. LU"; Rec."Update Web Doc Process Com. LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Sales Cancel Request"; Rec."Activate Sales Cancel Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Cancel Command"; Rec."Update Sale Cancel Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Sale Cancel Command LU"; Rec."Update Sale Cancel Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate SaleCancReset Request"; Rec."Activate SaleCancReset Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Cancel Res.Command"; Rec."Update Sale Cancel Res.Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Sale Canc.ResCommand LU"; Rec."Update Sale Canc.ResCommand LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Sale Shipped Request"; Rec."Activate Sale Shipped Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Shipped Command"; Rec."Update Sale Shipped Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Sale Shipped Command LU"; Rec."Update Sale Shipped Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Sale Invoiced Request"; Rec."Activate Sale Invoiced Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Invoiced Command"; Rec."Update Sale Invoiced Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update SaleInvoiced Command LU"; Rec."Update SaleInvoiced Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Sale Return Request"; Rec."Activate Sale Return Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Return Command"; Rec."Update Sale Return Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Sale Return Command LU"; Rec."Update Sale Return Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Credit Memo Request"; Rec."Activate Credit Memo Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update CreditMemo Post Command"; Rec."Update CreditMemo Post Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Cred.MemoPostCommand LU"; Rec."Update Cred.MemoPostCommand LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Voucher Request"; Rec."Activate Voucher Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Voucher Command"; Rec."Update Voucher Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Voucher Command LU"; Rec."Update Voucher Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Voucher Command LU.';
                }
                field("Activate Disc.Reason Request"; Rec."Activate Disc.Reason Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Discount Reason Command"; Rec."Update Discount Reason Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Disc. Reason Command LU"; Rec."Update Disc. Reason Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

