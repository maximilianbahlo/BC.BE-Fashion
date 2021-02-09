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
                field("Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshop channel code.';
                    Visible = true;
                }
                field("Webshop Channel Description"; "Webshop Channel Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the description of the webshop channel.';
                }
                field("Max No.of http request channel"; "Max No. of HTTP Requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum number of changes that will be processed. Changes for another channel are then processed preferentially.';
                }
                field("HTTP Request Url"; "HTTP Request URL")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the URL that is called via http request.';
                }
                field("HTTP Request BasicAuth"; "Basic Auth")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if basic authorization is used for the http request.';
                }
                field("HTTP Request User"; "HTTP Request User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that is called for the http request (BasicAuth).';
                }
                field("HTTP Request Password"; "HTTP Request Password")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that is called for the http request (BasicAuth).';
                    ExtendedDatatype = Masked;
                }
                field("Default Windows Auth"; "Default Windows Auth")
                {
                    ApplicationArea = All;
                    Tooltip = 'Sets the HttpClient credentials to use the default network credentials for Windows authentication.';
                }
                field("Send HTTP Requests"; "Send HTTP Requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests are active.';
                }
                field("COMMIT Before Sending"; "COMMIT Before Sending")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a commit will be executed before and after each http request.';
                }
                field("Sleep Time between requests"; "Sleep Time between Requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sleep time in milliseconds between requests.';
                }
                field("Successful Endpoint Response"; "Successful Endpoint Response")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the response of the endpoint that identifies a successful http request.';
                }
                field("Timeout"; "Timeout")
                {
                    ApplicationArea = All;
                    Tooltip = 'Sets the duration in milliseconds to wait before the request times out.';
                }
                field("Activate Item Request"; "Activate Item Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';

                }
                field("Update Item Command"; "Update Item Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Item Command LU"; "Update Item Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }

                field("Activate Stock Request"; "Activate Stock Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Stock Command"; "Update Stock Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Stock Command LU"; "Update Stock Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Stock Doc. Request"; "Activate Stock Doc. Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Stock Doc. Command"; "Update Stock Doc. Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Stock Doc. Command LU"; "Update Stock Doc. Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Price Request"; "Activate Price Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Price Command"; "Update Price Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Price Command LU"; "Update Price Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Dyn.Attribute Request"; "Activate Dyn.Attribute Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Dyn.Attribute Command"; "Update Dyn.Attribute Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update DynAttribute Command LU"; "Update DynAttribute Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Freetext Attr.Request"; "Activate Freetext Attr.Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Freetext Attr. Command"; "Update Freetext Attr. Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update FreetextAttr.Command LU"; "Update FreetextAttr.Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Brand Request"; "Activate Brand Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Brand Command"; "Update Brand Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Brand Command LU"; "Update Brand Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate StoreCategory Request"; "Activate ShopCategory Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Store Category Command"; "Update Shop Category Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Store Cat. Command LU"; "Update Shop Cat. Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Contact Request"; "Activate Contact Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Contact Command"; "Update Contact Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Contact Command LU"; "Update Contact Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Location Request"; "Activate Location Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Location Command"; "Update Location Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Location Command LU"; "Update Location Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Web Doc Process Req."; "Activate Web Doc Process Req.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Web Doc Process Command"; "Update Web Doc Process Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Web Doc Process Com. LU"; "Update Web Doc Process Com. LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Sales Cancel Request"; "Activate Sales Cancel Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Cancel Command"; "Update Sale Cancel Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Sale Cancel Command LU"; "Update Sale Cancel Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate SaleCancReset Request"; "Activate SaleCancReset Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Cancel Res.Command"; "Update Sale Cancel Res.Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Sale Canc.ResCommand LU"; "Update Sale Canc.ResCommand LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Sale Shipped Request"; "Activate Sale Shipped Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Shipped Command"; "Update Sale Shipped Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Sale Shipped Command LU"; "Update Sale Shipped Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Sale Invoiced Request"; "Activate Sale Invoiced Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Invoiced Command"; "Update Sale Invoiced Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update SaleInvoiced Command LU"; "Update SaleInvoiced Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Sale Return Request"; "Activate Sale Return Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Sale Return Command"; "Update Sale Return Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Sale Return Command LU"; "Update Sale Return Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Credit Memo Request"; "Activate Credit Memo Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update CreditMemo Post Command"; "Update CreditMemo Post Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Cred.MemoPostCommand LU"; "Update Cred.MemoPostCommand LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Activate Voucher Request"; "Activate Voucher Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Voucher Command"; "Update Voucher Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Voucher Command LU"; "Update Voucher Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Voucher Command LU.';
                }
                field("Activate Disc.Reason Request"; "Activate Disc.Reason Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';
                }
                field("Update Discount Reason Command"; "Update Discount Reason Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';
                }
                field("Update Disc. Reason Command LU"; "Update Disc. Reason Command LU")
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

