page 5407604 "HTTP Setup List"
{
    // BE.Commerce

    Caption = 'HTTP Setup List';
    CardPageID = "HTTP Setup";
    DeleteAllowed = true;
    Editable = false;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "HTTP Setup";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    Visible = true;
                }
                field("Webchannel Description"; "Webchannel Description")
                {
                }
                field("Max No.of http request channel"; "Max No.of http request channel")
                {
                }
                field("HTTP-Request Url"; "HTTP-Request Url")
                {
                }
                field("HTTP-Request User"; "HTTP-Request User")
                {
                }
                field("HTTP-Request Password"; "HTTP-Request Password")
                {
                }
                field("HTTP-Request BasicAuth"; "HTTP-Request BasicAuth")
                {
                }
                field("Send HTTP-Requests"; "Send HTTP-Requests")
                {
                }
                field("COMMIT Befor Send"; "COMMIT Befor Send")
                {
                }
                field("Sleep Time between requests"; "Sleep Time between requests")
                {
                }
                field("Send Request by EasyLog Import"; "Send Request by EasyLog Import")
                {
                }
                field("Activate Item Request"; "Activate Item Request")
                {
                }
                field("Update Item Command"; "Update Item Command")
                {
                }
                field("Update Item Command LU"; "Update Item Command LU")
                {
                }
                field("HTTP-Request Module"; "HTTP-Request Module")
                {
                }
                field("Response Filename"; "Response Filename")
                {
                }
                field("Update Stock Command"; "Update Stock Command")
                {
                }
                field("Update Stock Command LU"; "Update Stock Command LU")
                {
                }
                field("Update Price Command"; "Update Price Command")
                {
                }
                field("Update Price Command LU"; "Update Price Command LU")
                {
                }
                field("Update Dyn.Attribute Command"; "Update Dyn.Attribute Command")
                {
                }
                field("Update DynAttribute Command LU"; "Update DynAttribute Command LU")
                {
                }
                field("Update Brand Command"; "Update Brand Command")
                {
                }
                field("Update Brand Command LU"; "Update Brand Command LU")
                {
                }
                field("Update Store Category Command"; "Update Store Category Command")
                {
                }
                field("Update Store Cat. Command LU"; "Update Store Cat. Command LU")
                {
                }
                field("Update Contact Command"; "Update Contact Command")
                {
                }
                field("Update Contact Command LU"; "Update Contact Command LU")
                {
                }
                field("Update Sale Cancel Command"; "Update Sale Cancel Command")
                {
                }
                field("Update Sale Cancel Command LU"; "Update Sale Cancel Command LU")
                {
                }
                field("Update Sale Cancel Res.Command"; "Update Sale Cancel Res.Command")
                {
                }
                field("Update Sale Canc.ResCommand LU"; "Update Sale Canc.ResCommand LU")
                {
                }
                field("Update Sale Shipped Command"; "Update Sale Shipped Command")
                {
                }
                field("Update Sale Shipped Command LU"; "Update Sale Shipped Command LU")
                {
                }
                field("Update Sale Return Command"; "Update Sale Return Command")
                {
                }
                field("Update Sale Return Command LU"; "Update Sale Return Command LU")
                {
                }
                field("Update Voucher Command"; "Update Voucher Command")
                {
                }
                field("Update Voucher Command LU"; "Update Voucher Command LU")
                {
                }
                field("Update Discount Reason Command"; "Update Discount Reason Command")
                {
                }
                field("Update Disc. Reason Command LU"; "Update Disc. Reason Command LU")
                {
                }
                field("Update CreditMemo Post Command"; "Update CreditMemo Post Command")
                {
                }
                field("Update Cred.MemoPostCommand LU"; "Update Cred.MemoPostCommand LU")
                {
                }
                field("Activate Stock Request"; "Activate Stock Request")
                {
                }
                field("Activate Price Request"; "Activate Price Request")
                {
                }
                field("Activate Dyn.Attribute Request"; "Activate Dyn.Attribute Request")
                {
                }
                field("Activate Brand Request"; "Activate Brand Request")
                {
                }
                field("Activate StoreCategory Request"; "Activate StoreCategory Request")
                {
                }
                field("Activate Contact Request"; "Activate Contact Request")
                {
                }
                field("Activate Sales Cancel Request"; "Activate Sales Cancel Request")
                {
                }
                field("Activate SaleCancReset Request"; "Activate SaleCancReset Request")
                {
                }
                field("Activate Sale Shipped Request"; "Activate Sale Shipped Request")
                {
                }
                field("Activate Sale Return Request"; "Activate Sale Return Request")
                {
                }
                field("Activate Voucher Request"; "Activate Voucher Request")
                {
                }
                field("Activate Disc.Reason Request"; "Activate Disc.Reason Request")
                {
                }
                field("Activate Credit Memo Request"; "Activate Credit Memo Request")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
    }
}

