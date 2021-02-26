/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407600 "BET FN Http Setup"
{
    // beterna USC 03.07.17 Paswort-Eingabefeld auf ExtendedDatatype = Masked gestellt (#948)

    UsageCategory = None;
    Caption = 'HTTP Setup';
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = Card;
    SourceTable = "BET FN HTTP Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the webshop channel code.';
                }
                field("Webshop Channel Description"; Rec."Webshop Channel Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the description of the webshop channel.';
                }
                group("Endpoint")
                {
                    Caption = 'Endpoint';
                    field("HTTP Request Url"; Rec."HTTP Request URL")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the URL that is called via http request.';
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
                }
                group("Change Queue Processing")
                {
                    Caption = 'Change Queue Processing';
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
                    field("Max No. of HTTP Requests"; Rec."Max No. of HTTP Requests")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the maximum number of changes that will be processed. Changes for another channel are then processed preferentially.';
                    }
                    field("Sleep Time between requests"; Rec."Sleep Time between Requests")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the sleep time in milliseconds between requests.';
                    }
                }
                group("Authorization")
                {
                    Caption = 'Authorization';
                    field("HTTP Request BasicAuth"; Rec."Basic Auth")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if basic authorization is used for the http request.';
                    }
                    field("HTTP Request User"; Rec."HTTP Request User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the user that is used for the http request (BasicAuth).';
                    }
                    field("HTTP Request Password"; Rec."HTTP Request Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the password that is used for the http request (BasicAuth).';
                        ExtendedDatatype = Masked;
                    }
                    field("Default Windows Auth"; Rec."Default Windows Auth")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Sets the HttpClient credentials to use the default network credentials for Windows authentication.';
                    }
                }
            }
            group(Item)
            {
                Caption = 'Item';
                field("Activate Item Request"; Rec."Activate Item Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if http requests will be send for changes.';

                }
                field("Update Item Command"; Rec."Update Item Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';


                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Update Item Command LU"; Rec."Update Item Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the http request command that will be used.';

                }
            }
            group(Inventory)
            {
                Caption = 'Inventory';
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
            }
            group("Inventory Documents")
            {
                Caption = 'Inventory Documents';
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
            }
            group("Sales Prices")
            {
                Caption = 'Sales Prices';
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
            }
            group("Dynamic Attributes")
            {
                Caption = 'Dynamic Attributes';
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
            }
            group("Free Text")
            {
                Caption = 'Free Texts';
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
            }
            group(Brands)
            {
                Caption = 'Brands';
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
            }
            group("Shop Categories")
            {
                Caption = 'Shop Categories';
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
            }
            group(Contacts)
            {
                Caption = 'Contacts';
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
            }
            group(Locations)
            {
                Caption = 'Locations';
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
            }
            group("Webshop Documents")
            {
                Caption = 'Webshop Documents';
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
            }
            group("Sales Order Cancellations")
            {
                Caption = 'Sales Order Cancellations';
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
            }
            group("Sales Order Cancellation Resets")
            {
                Caption = 'Sales Order Cancellation Resets';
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
            }
            group("Sales Shipments")
            {
                Caption = 'Sales Shipments';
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
            }
            group("Sales Invoices")
            {
                Caption = 'Sales Invoices';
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
            }
            group("Sales Return Orders")
            {
                Caption = 'Sales Return Orders';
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
            }
            group("Sales Credit Memos")
            {
                Caption = 'Sales Credit Memos';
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
            }
            group(Vouchers)
            {
                Caption = 'Vouchers';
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
            }
            group(Discounts)
            {
                Caption = 'Discounts';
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
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
                Enabled = false;
                Visible = false;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

