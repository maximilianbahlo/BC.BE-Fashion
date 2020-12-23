/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407604 "BET FN Http Setup List"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'HTTP Setup List';
    CardPageID = "BET FN Http Setup";
    DeleteAllowed = true;
    Editable = false;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "BET FN Http Setup";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Visible = true;
                }
                field("Webchannel Description"; "Webchannel Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webchannel Description.';
                }
                field("Max No.of http request channel"; "Max No.of http request channel")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Max No.of http request channel.';
                }
                field("HTTP-Request Url"; "HTTP-Request Url")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the HTTP-Request Url.';
                }
                field("HTTP-Request User"; "HTTP-Request User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the HTTP-Request User.';
                }
                field("HTTP-Request Password"; "HTTP-Request Password")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the HTTP-Request Password.';
                }
                field("HTTP-Request BasicAuth"; "HTTP-Request BasicAuth")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the HTTP-Request BasicAuth.';
                }
                field("Send HTTP-Requests"; "Send HTTP-Requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Send HTTP-Requests.';
                }
                field("COMMIT Befor Send"; "COMMIT Befor Send")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the COMMIT Befor Send.';
                }
                field("Sleep Time between requests"; "Sleep Time between requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sleep Time between requests.';
                }
                field("Send Request by EasyLog Import"; "Send Request by EasyLog Import")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Send Request by EasyLog Import.';
                }
                field("Activate Item Request"; "Activate Item Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Item Request.';
                }
                field("Update Item Command"; "Update Item Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Item Command.';
                }
                field("Update Item Command LU"; "Update Item Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Item Command LU.';
                }
                field("HTTP-Request Module"; "HTTP-Request Module")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the HTTP-Request Module.';
                }
                field("Response Filename"; "Response Filename")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Response Filename.';
                }
                field("Update Stock Command"; "Update Stock Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Stock Command.';
                }
                field("Update Stock Command LU"; "Update Stock Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Stock Command LU.';
                }
                field("Update Price Command"; "Update Price Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Price Command.';
                }
                field("Update Price Command LU"; "Update Price Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Price Command LU.';
                }
                field("Update Dyn.Attribute Command"; "Update Dyn.Attribute Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Dyn.Attribute Command.';
                }
                field("Update DynAttribute Command LU"; "Update DynAttribute Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update DynAttribute Command LU.';
                }
                field("Update Brand Command"; "Update Brand Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Brand Command.';
                }
                field("Update Brand Command LU"; "Update Brand Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Brand Command LU.';
                }
                field("Update Store Category Command"; "Update Store Category Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Store Category Command.';
                }
                field("Update Store Cat. Command LU"; "Update Store Cat. Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Store Cat. Command LU.';
                }
                field("Update Contact Command"; "Update Contact Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Contact Command.';
                }
                field("Update Contact Command LU"; "Update Contact Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Contact Command LU.';
                }
                field("Update Sale Cancel Command"; "Update Sale Cancel Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Sale Cancel Command.';
                }
                field("Update Sale Cancel Command LU"; "Update Sale Cancel Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Sale Cancel Command LU.';
                }
                field("Update Sale Cancel Res.Command"; "Update Sale Cancel Res.Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Sale Cancel Res.Command.';
                }
                field("Update Sale Canc.ResCommand LU"; "Update Sale Canc.ResCommand LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Sale Canc.ResCommand LU.';
                }
                field("Update Sale Shipped Command"; "Update Sale Shipped Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Sale Shipped Command.';
                }
                field("Update Sale Shipped Command LU"; "Update Sale Shipped Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Sale Shipped Command LU.';
                }
                field("Update Sale Return Command"; "Update Sale Return Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Sale Return Command.';
                }
                field("Update Sale Return Command LU"; "Update Sale Return Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Sale Return Command LU.';
                }
                field("Update Voucher Command"; "Update Voucher Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Voucher Command.';
                }
                field("Update Voucher Command LU"; "Update Voucher Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Voucher Command LU.';
                }
                field("Update Discount Reason Command"; "Update Discount Reason Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Discount Reason Command.';
                }
                field("Update Disc. Reason Command LU"; "Update Disc. Reason Command LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Disc. Reason Command LU.';
                }
                field("Update CreditMemo Post Command"; "Update CreditMemo Post Command")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update CreditMemo Post Command.';
                }
                field("Update Cred.MemoPostCommand LU"; "Update Cred.MemoPostCommand LU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Update Cred.MemoPostCommand LU.';
                }
                field("Activate Stock Request"; "Activate Stock Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Stock Request.';
                }
                field("Activate Price Request"; "Activate Price Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Price Request.';
                }
                field("Activate Dyn.Attribute Request"; "Activate Dyn.Attribute Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Dyn.Attribute Request.';
                }
                field("Activate Brand Request"; "Activate Brand Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Brand Request.';
                }
                field("Activate StoreCategory Request"; "Activate StoreCategory Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate StoreCategory Request.';
                }
                field("Activate Contact Request"; "Activate Contact Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Contact Request.';
                }
                field("Activate Sales Cancel Request"; "Activate Sales Cancel Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Sales Cancel Request.';
                }
                field("Activate SaleCancReset Request"; "Activate SaleCancReset Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate SaleCancReset Request.';
                }
                field("Activate Sale Shipped Request"; "Activate Sale Shipped Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Sale Shipped Request.';
                }
                field("Activate Sale Return Request"; "Activate Sale Return Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Sale Return Request.';
                }
                field("Activate Voucher Request"; "Activate Voucher Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Voucher Request.';
                }
                field("Activate Disc.Reason Request"; "Activate Disc.Reason Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Disc.Reason Request.';
                }
                field("Activate Credit Memo Request"; "Activate Credit Memo Request")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activate Credit Memo Request.';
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

