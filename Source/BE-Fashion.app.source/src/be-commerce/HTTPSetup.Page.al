page 5407600 "HTTP Setup"
{
    // BE.Commerce
    // 
    // beterna USC 03.07.17 Paswort-Eingabefeld auf ExtendedDatatype = Masked gestellt (#948)

    Caption = 'HTTP Setup';
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = Card;
    SourceTable = "HTTP Setup";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Code)
                {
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
                    ExtendedDatatype = Masked;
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
            }
            group(Request)
            {
                Caption = 'Request';
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                grid(Control5079275)
                {
                    GridLayout = Rows;
                    ShowCaption = false;
                    group(Artikel)
                    {
                        Caption = 'Artikel';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Item Request"; "Activate Item Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Item Command"; "Update Item Command")
                        {
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                CurrPage.Update();
                            end;
                        }
                        field("Update Item Command LU"; "Update Item Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Bestand)
                    {
                        Caption = 'Bestand';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Stock Request"; "Activate Stock Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Stock Command"; "Update Stock Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Stock Command LU"; "Update Stock Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group("Bestand Dokumente")
                    {
                        Caption = 'Bestand Dokumente';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Stock Doc. Request"; "Activate Stock Doc. Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Stock Doc. Command"; "Update Stock Doc. Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Stock Doc. Command LU"; "Update Stock Doc. Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Preise)
                    {
                        Caption = 'Preise';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Price Request"; "Activate Price Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Price Command"; "Update Price Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Price Command LU"; "Update Price Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Attribute)
                    {
                        Caption = 'Attribute';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Dyn.Attribute Request"; "Activate Dyn.Attribute Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Dyn.Attribute Command"; "Update Dyn.Attribute Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update DynAttribute Command LU"; "Update DynAttribute Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Freitext)
                    {
                        Caption = 'Freitext';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Freetext Attr.Request"; "Activate Freetext Attr.Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Freetext Attr. Command"; "Update Freetext Attr. Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update FreetextAttr.Command LU"; "Update FreetextAttr.Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Marken)
                    {
                        Caption = 'Marken';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Brand Request"; "Activate Brand Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Brand Command"; "Update Brand Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Brand Command LU"; "Update Brand Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Storekategorie)
                    {
                        Caption = 'Storekategorie';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate StoreCategory Request"; "Activate StoreCategory Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Store Category Command"; "Update Store Category Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Store Cat. Command LU"; "Update Store Cat. Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Kontakt)
                    {
                        Caption = 'Kontakt';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Contact Request"; "Activate Contact Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Contact Command"; "Update Contact Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Contact Command LU"; "Update Contact Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Location)
                    {
                        Caption = 'Location';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Location Request"; "Activate Location Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Location Command"; "Update Location Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Location Command LU"; "Update Location Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group("Webshop Doc. Processed")
                    {
                        Caption = 'Webshop Doc. Processed';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Web Doc Process Req."; "Activate Web Doc Process Req.")
                        {
                            ShowCaption = false;
                        }
                        field("Update Web Doc Process Command"; "Update Web Doc Process Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Web Doc Process Com. LU"; "Update Web Doc Process Com. LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group("Auftrag Storno")
                    {
                        Caption = 'Auftrag Storno';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Sales Cancel Request"; "Activate Sales Cancel Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Cancel Command"; "Update Sale Cancel Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Cancel Command LU"; "Update Sale Cancel Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group("Auftrag Storno Reset")
                    {
                        Caption = 'Auftrag Storno Reset';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate SaleCancReset Request"; "Activate SaleCancReset Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Cancel Res.Command"; "Update Sale Cancel Res.Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Canc.ResCommand LU"; "Update Sale Canc.ResCommand LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group("Auftrag Lieferung")
                    {
                        Caption = 'Auftrag Lieferung';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Sale Shipped Request"; "Activate Sale Shipped Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Shipped Command"; "Update Sale Shipped Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Shipped Command LU"; "Update Sale Shipped Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group("Auftrag Rechnung")
                    {
                        Caption = 'Auftrag Rechnung';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Sale Invoiced Request"; "Activate Sale Invoiced Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Invoiced Command"; "Update Sale Invoiced Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update SaleInvoiced Command LU"; "Update SaleInvoiced Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group("Auftrag Retoure")
                    {
                        Caption = 'Auftrag Retoure';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Sale Return Request"; "Activate Sale Return Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Return Command"; "Update Sale Return Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Sale Return Command LU"; "Update Sale Return Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group("Auftrag Gutschrift")
                    {
                        Caption = 'Auftrag Gutschrift';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Credit Memo Request"; "Activate Credit Memo Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update CreditMemo Post Command"; "Update CreditMemo Post Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Cred.MemoPostCommand LU"; "Update Cred.MemoPostCommand LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Gutscheine)
                    {
                        Caption = 'Gutscheine';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Voucher Request"; "Activate Voucher Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Voucher Command"; "Update Voucher Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Voucher Command LU"; "Update Voucher Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                    group(Rabatt)
                    {
                        Caption = 'Rabatt';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Activate Disc.Reason Request"; "Activate Disc.Reason Request")
                        {
                            ShowCaption = false;
                        }
                        field("Update Discount Reason Command"; "Update Discount Reason Command")
                        {
                            ShowCaption = false;
                        }
                        field("Update Disc. Reason Command LU"; "Update Disc. Reason Command LU")
                        {
                            ShowCaption = false;
                        }
                    }
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                Enabled = false;
                Visible = false;
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
    }
}

