/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
page 5232727 "BET FN Shpg Agt Lbl Setup"
{
    // beterna YB 28.08.17 neue Felder ID 600-691 für Post CH angelegt

    ApplicationArea = All;
    Caption = 'Shipping Agent Label Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Shipping Agt Lbl Setup";
    UsageCategory = Administration;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Print Type PDF"; Rec."Print Type PDF")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Print Type PDF.';
                }
                field("Ghost Script Path"; Rec."Ghostscript Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ghostscript Path.';
                }
                field("Sumatra PDF Path"; Rec."Sumatra PDF Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sumatra PDF Path.';
                }
                field("Goods Description"; Rec."Goods Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Goods Description.';
                }
                field("Mail for Test Mode"; Rec."Mail for Test Mode")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Mail for Test Mode.';
                }
                field("Mail for undeliverable Email"; Rec."Mail for undeliverable Email")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Mail for undeliverable Email.';
                }
                field("Mail Notif. from Name"; Rec."Mail Notif. from Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Mail Notif. from Name.';
                }
                field("Default Phone No."; Rec."Default Phone No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Phone No.';
                }
            }
            group("Internal Process")
            {
                Caption = 'Internal Process';
                field("Create FN Document"; Rec."Create FN Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if External Document will be created.';
                }
                field("Attachment Type for Label"; Rec."Attachment Type for Label")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attachment Type for Labels.';
                }
                field("Attachment Type Return Label"; Rec."Attachment Type Return Label")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attachment Type for Return Labels.';
                }
                field("Attachment Type for Exp. Doc."; Rec."Attachment Type for Exp. Doc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attachment Type for Export Documents.';
                }
                field("Create Link"; Rec."Create Link")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a link will be created.';
                }
                field("Create Event Jnl. Entries"; Rec."Create Event Jnl. Entries")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if EDI Event Journal Entries will be created.';
                }
                field("Archive Request Files"; Rec."Archive Request Files")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Request Files will be archived.';
                }
                field("Archive Reponse Files"; Rec."Archive Reponse Files")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the responded files will be archived.';
                }
                field("Archive Reponse only Errors"; Rec."Archive Reponse only Errors")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if only responses with errors will be archived.';
                }
            }
            group("DHL - Send")
            {
                Caption = 'DHL - Send';
                group(Productive)
                {
                    Caption = 'Productive';
                    field("DHL Shipping Application ID"; Rec."DHL Shipping Application ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Application ID.';
                    }
                    field("DHL Shipping Application Token"; Rec."DHL Shipping Application Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Application Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Shipping Url SOAP"; Rec."DHL Shipping Url SOAP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Url SOAP.';
                    }
                    field("DHL Shipping Url REST"; Rec."DHL Shipping Url REST")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Url REST.';
                    }
                    field("DHL Shipping Label File Type"; Rec."DHL Shipping Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Label File Type.';
                    }
                    field("DHL Shipping Archive Request"; Rec."DHL Shipping Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Archive Request.';
                    }
                    field("DHL Shipping Archive Response"; Rec."DHL Shipping Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Archive Response.';
                    }
                    field("DHL Shipping Cis User"; Rec."DHL Shipping Cis User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Cis User.';
                    }
                    field("DHL Shipping Cis Signature"; Rec."DHL Shipping Cis Signature")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Cis Signature.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Shipping Cis EKP"; Rec."DHL Shipping Cis EKP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Cis EKP.';
                    }
                    field("DHL Shipping Label Report No."; Rec."DHL Shipping Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Label Report No.';
                    }
                    field("DHL Shipping Def. Pack. Weight"; Rec."DHL Shipping Def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Def. Pack. Weight.';
                    }
                    field("DHL Shpg Skip Addr. Validation"; Rec."DHL Shpg Skip Addr. Validation")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies whether to skip the DHL Shipping address validation.';
                    }
                }
                group(Test)
                {
                    Caption = 'Test';
                    field("DHL Shipping Test Mode"; Rec."DHL Shipping Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Test Mode.';
                    }
                    field("DHL Shipping Developer ID"; Rec."DHL Shipping Developer ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Developer ID.';
                    }
                    field("DHL Shipping Dev. Password"; Rec."DHL Shipping Dev. Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Dev. Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Shipping Test Cis User"; Rec."DHL Shipping Test Cis User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Test Cis User.';
                    }
                    field("DHL Shpg. Test Cis Signature"; Rec."DHL Shpg. Test Cis Signature")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Test Cis Signature.';
                    }
                    field("DHL Shipping Test Cis EKP"; Rec."DHL Shipping Test Cis EKP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Test Cis EKP.';
                    }
                    field("DHL Shipping Test Url SOAP"; Rec."DHL Shipping Test Url SOAP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Test Url SOAP.';
                    }
                    field("DHL Shipping Test Url REST"; Rec."DHL Shipping Test Url REST")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Shipping Test Url REST.';
                    }
                }
            }
            group("DHL - Express Global Webservices")
            {
                Caption = 'DHL - Express Global Webservices';
                group(Control5079300)
                {
                    Caption = 'Productive';
                    field("DHL Express Username"; Rec."DHL Express Username")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Username.';
                    }
                    field("DHL Express Password"; Rec."DHL Express Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Express Account"; Rec."DHL Express Account")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Account.';
                    }
                    field("DHL Express Url"; Rec."DHL Express Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Url.';
                    }
                    field("DHL Express Label File Type"; Rec."DHL Express Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Label File Type.';
                    }
                    field("DHL Express Archive Request"; Rec."DHL Express Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Archive Request.';
                    }
                    field("DHL Express Archive Response"; Rec."DHL Express Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Archive Response.';
                    }
                    field("DHL Express Label Report No."; Rec."DHL Express Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Label Report No.';
                    }
                    field("DHL Express Def. Pack. Weight"; Rec."DHL Express Def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Def. Pack. Weight.';
                    }
                    field("DHL Express Def. Pack. Length"; Rec."DHL Express Def. Pack. Length")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Def. Pack. Length.';
                    }
                    field("DHL Express Def. Pack. Width"; Rec."DHL Express Def. Pack. Width")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Def. Pack. Width.';
                    }
                    field("DHL Express Def. Pack. Height"; Rec."DHL Express Def. Pack. Height")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Def. Pack. Height.';
                    }
                    field("DHL Express Def. Pickup Time"; Rec."DHL Express Def. Pickup Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Def. Pickup Time.';
                    }
                }
                group(Control5079290)
                {
                    Caption = 'Test';
                    field("DHL Express Test Mode"; Rec."DHL Express Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Test Mode.';
                    }
                    field("DHL Express Test Username"; Rec."DHL Express Test Username")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Test Username.';
                    }
                    field("DHL Express Test Password"; Rec."DHL Express Test Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Test Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Express Test Account"; Rec."DHL Express Test Account")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Test Account.';
                    }
                    field("DHL Express Test Url"; Rec."DHL Express Test Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Express Test Url.';
                    }
                }
            }
            group("DHL - Intraship")
            {
                Caption = 'DHL - Intraship';
                group(Control63042)
                {
                    Caption = 'Productive';
                    field("DHL Intraship Application ID"; Rec."DHL Intraship Application ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Application ID.';
                    }
                    field("DHL Intras. Application Token"; Rec."DHL Intras. Application Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Application Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Intraship Url"; Rec."DHL Intraship Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Url.';
                    }
                    field("DHL Intraship Label File Type"; Rec."DHL Intraship Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Label File Type.';
                    }
                    field("DHL Intraship Archive Request"; Rec."DHL Intraship Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Archive Request.';
                    }
                    field("DHL Intraship Archive Response"; Rec."DHL Intraship Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Archive Response.';
                    }
                    field("DHL Intraship Cis User"; Rec."DHL Intraship Cis User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Cis User.';
                    }
                    field("DHL Intraship Cis Signature"; Rec."DHL Intraship Cis Signature")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Cis Signature.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Intraship Cis EKP"; Rec."DHL Intraship Cis EKP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Cis EKP.';
                    }
                    field("DHL Intraship Cis Partner ID"; Rec."DHL Intraship Cis Partner ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Cis Partner ID.';
                    }
                    field("DHL Intraship Label Report No."; Rec."DHL Intraship Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Label Report No.';
                    }
                    field("DHL Intras. Def. Pack. Weight"; Rec."DHL Intras. Def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Def. Pack. Weight.';
                    }
                }
                group(Control63013)
                {
                    Caption = 'Test';
                    field("DHL Intraship Test Mode"; Rec."DHL Intraship Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Test Mode.';
                    }
                    field("DHL Intraship Developer ID"; Rec."DHL Intraship Developer ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Developer ID.';
                    }
                    field("DHL Intraship Dev. Password"; Rec."DHL Intraship Dev. Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Dev. Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Intraship Test Cis User"; Rec."DHL Intraship Test Cis User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Test Cis User.';
                    }
                    field("DHL Intras. Test Cis Signature"; Rec."DHL Intras. Test Cis Signature")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Test Cis Signature.';
                    }
                    field("DHL Intraship Test Cis EKP"; Rec."DHL Intraship Test Cis EKP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Test Cis EKP.';
                    }
                    field("DHL Intra. Test Cis Partner ID"; Rec."DHL Intra. Test Cis Partner ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Test Cis Partner ID.';
                    }
                    field("DHL Intraship Test Url"; Rec."DHL Intraship Test Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Intraship Test Url';
                    }
                }
            }
            group("UPS - United Parcel Service of America")
            {
                Caption = 'UPS - United Parcel Service of America';
                group(Control63046)
                {
                    Caption = 'Productive';
                    field("UPS User ID"; Rec."UPS User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS User ID.';
                    }
                    field("UPS Password"; Rec."UPS Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("UPS Shipper No."; Rec."UPS Shipper No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Shipper No.';
                    }
                    field("UPS Access License No."; Rec."UPS Access License No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Access License No.';
                        ExtendedDatatype = Masked;
                    }
                    field("UPS Url"; Rec."UPS Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Url.';
                    }
                    field("UPS Label File Type"; Rec."UPS Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Label File Type.';
                    }
                    field("UPS Archive Request"; Rec."UPS Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Archive Request.';
                    }
                    field("UPS Archive Response"; Rec."UPS Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Archive Response.';
                    }
                    field("UPS Label Report No."; Rec."UPS Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Label Report No.';
                    }
                    field("UPS Def. Pack. Weight"; Rec."UPS Def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Def. Pack. Weight.';
                    }
                    field("UPS negotiated Rates"; Rec."UPS negotiated Rates")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS negotiated Rates.';
                    }
                    field("UPS own Auth. Count"; Rec."UPS own Auth. Count")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS own Auth. Count.';
                    }
                }
                group(Control63047)
                {
                    Caption = 'Test';
                    field("UPS Test Mode"; Rec."UPS Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Mode.';
                    }
                    field("UPS Test User ID"; Rec."UPS Test User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test User ID.';
                    }
                    field("UPS Test Password"; Rec."UPS Test Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("UPS Test Shipper No."; Rec."UPS Test Shipper No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Shipper No.';
                    }
                    field("UPS Test Access License No."; Rec."UPS Test Access License No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Access License No.';
                        ExtendedDatatype = Masked;
                    }
                    field("UPS Test Url"; Rec."UPS Test Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Url.';
                    }
                }
            }
            group("DPD - Cloud Webservice")
            {
                Caption = 'DPD - Cloud Webservice';
                group(Control63051)
                {
                    Caption = 'Productive';
                    field("DPD Cloud Partner Name"; Rec."DPD Cloud Partner Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Partner Name.';
                    }
                    field("DPD Cloud Partner Token"; Rec."DPD Cloud Partner Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Partner Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Cloud Cloud User ID"; Rec."DPD Cloud Cloud User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Cloud User ID.';
                    }
                    field("DPD Cloud Token"; Rec."DPD Cloud Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Cloud Url"; Rec."DPD Cloud Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Url.';
                    }
                    field("DPD Cloud Archive Request"; Rec."DPD Cloud Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Archive Request.';
                    }
                    field("DPD Cloud Archive Response"; Rec."DPD Cloud Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Archive Response.';
                    }
                    field("DPD Cloud Label Report No."; Rec."DPD Cloud Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Label Report No.';
                    }
                    field("DPD Cloud Def. Pack. Weight"; Rec."DPD Cloud Def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Def. Pack. Weight.';
                    }
                    field("DPD Cloud Label File Type"; Rec."DPD Cloud Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Label File Type.';
                    }
                }
                group(Control63052)
                {
                    Caption = 'Test';
                    field("DPD Cloud Test Mode"; Rec."DPD Cloud Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Mode.';
                    }
                    field("DPD Cloud Test Partner Name"; Rec."DPD Cloud Test Partner Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Partner Name.';
                    }
                    field("DPD Cloud Test Partner Token"; Rec."DPD Cloud Test Partner Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Partner Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Cloud Test Cloud User ID"; Rec."DPD Cloud Test Cloud User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Cloud User ID.';
                    }
                    field("DPD Cloud Test Cloud Token"; Rec."DPD Cloud Test Cloud Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Cloud Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Cloud Test Url"; Rec."DPD Cloud Test Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Url.';
                    }
                }
            }
            group("DPD - Core Webservice")
            {
                Caption = 'DPD - Core Webservice';
                group(Control5079207)
                {
                    Caption = 'Productive';
                    field("DPD Core Cust. No."; Rec."DPD Core Cust. No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Cust. No.';
                    }
                    field("DPD Core Delis. ID"; Rec."DPD Core Delis. ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Delis. ID.';
                    }
                    field("DPD Core Password"; Rec."DPD Core Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Core Token"; Rec."DPD Core Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Token.';
                        Editable = false;
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Core Token Date"; Rec."DPD Core Token Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Token Date.';
                        Editable = false;
                    }
                    field("DPD Core Sending Depot"; Rec."DPD Core Sending Depot")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Sending Depot.';
                        Editable = false;
                    }
                    field("DPD Core Url"; Rec."DPD Core Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Url.';
                    }
                    field("DPD Core own Lbl. Nos."; Rec."DPD Core own Lbl. Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core own Lbl. number-series.';
                    }
                    field("DPD Core Parcel Label Nos."; Rec."DPD Core Parcel Label Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Parcel Label number-series.';
                    }
                    field("DPD Core Archive Request"; Rec."DPD Core Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Archive Request.';
                    }
                    field("DPD Core Archive Response"; Rec."DPD Core Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Archive Response.';
                    }
                    field("DPD Core Label Report No."; Rec."DPD Core Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Label Report No.';
                    }
                    field("DPD Core Def. Pack. Weight"; Rec."DPD Core Def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Def. Pack. Weight.';
                    }
                    field("DPD Core Label File Type"; Rec."DPD Core Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Label File Type.';
                    }
                    field("DPD Core Label Size"; Rec."DPD Core Label Size")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Label Size.';
                    }
                    field("DPD Core 2D Barcode"; Rec."DPD Core 2D Barcode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core 2D Barcode.';
                    }
                }
                group(Control5079208)
                {
                    Caption = 'Test';
                    field("DPD Core Test Mode"; Rec."DPD Core Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Mode.';
                    }
                    field("DPD Core Test Cust. No."; Rec."DPD Core Test Cust. No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Cust. No.';
                    }
                    field("DPD Core Test Delis. ID"; Rec."DPD Core Test Delis. ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Delis. ID.';
                    }
                    field("DPD Core Test Password"; Rec."DPD Core Test Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Core Test Token"; Rec."DPD Core Test Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Token.';
                        Editable = false;
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Core Test Token Date"; Rec."DPD Core Test Token Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Token Date.';
                        Editable = false;
                    }
                    field("DPD Core Test Sending Depot"; Rec."DPD Core Test Sending Depot")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Sending Depot.';
                        Editable = false;
                    }
                    field("DPD Core Test Url"; Rec."DPD Core Test Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Url.';
                    }
                    field("DPD Core Test own Lbl. Nos."; Rec."DPD Core Test own Lbl. Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test own Lbl. number-series.';
                    }
                    field("DPD Core Test Parcel Lbl. Nos."; Rec."DPD Core Test Parcel Lbl. Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Parcel Lbl. number-series.';
                    }
                }
            }
            group("PCH - Webservice")
            {
                Caption = 'PCH - Webservice';
                group(Control5079288)
                {
                    Caption = 'Productive';
                    field("PCH Webservice User"; Rec."PCH Webservice User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Webservice User.';
                    }
                    field("PCH Webservice Password"; Rec."PCH Webservice Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Webservice Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("PCH Webservice License"; Rec."PCH Webservice License")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Webservice License.';
                    }
                    field("PCH Url"; Rec."PCH Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Url.';
                    }
                    field("PCH Archive Request"; Rec."PCH Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Archive Request.';
                        Caption = 'PCH Archive Request';
                    }
                    field("PCH Archive Response"; Rec."PCH Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Archive Response.';
                        Caption = 'PCH Archive Response';
                    }
                    field("PCH Label File Type"; Rec."PCH Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Label File Type.';
                    }
                    field("PCH Label Size"; Rec."PCH Label Size")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Label Size.';
                        ExtendedDatatype = Masked;
                    }
                    field("PCH Label Layout"; Rec."PCH Label Layout")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Label Layout.';
                        ExtendedDatatype = Masked;
                    }
                    field("PCH Label Report No."; Rec."PCH Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Label Report No.';
                    }
                    field("PCH Def. Pack. Weight"; Rec."PCH Def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Def. Pack. Weight.';
                    }
                }
                group(Control5079276)
                {
                    Caption = 'Test';
                    field("PCH Test Mode"; Rec."PCH Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Test Mode.';
                    }
                }
            }
            group(FedEx)
            {
                Caption = 'FedEx';
                group(ControlFedEx)
                {
                    Caption = 'Productive';
                    field(FedExKey; Rec."FedEx Key")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Key.';
                    }
                    field(FedExAccountNumber; Rec."FedEx Account Number")
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        ToolTip = 'Specifies the FedEx Account Number.';
                    }
                    field(FedExMeterNumber; Rec."FedEx Meter Number")
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        ToolTip = 'Specifies the FedEx Meter Number.';
                    }
                    field(FedExPassword; Rec."FedEx Password")
                    {
                        ApplicationArea = All;
                        ExtendedDatatype = Masked;
                        ToolTip = 'Specifies the FedEx Password.';
                    }
                    field(FedExOfficeIntegratorID; Rec."FedEx Office Integrator ID")
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        ToolTip = 'Specifies the FedEx Office Integrator ID.';
                    }
                    field(FedExProductID; Rec."FedEx Product ID")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Product ID.';
                    }
                    field(FedExProductVersion; Rec."FedEx Product Version")
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        ToolTip = 'Specifies the FedEx Product Version.';
                    }
                    field(FedExURL; Rec."FedEx URL")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx URL.';
                    }
                    field(FedExShipperContact; Rec."FedEx Shipper Contact")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Shipper Contact.';
                    }
                    field(FedExArchiveRequest; Rec."FedEx Archive Request")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Archive Request.';
                    }
                    field(FedExArchiveResponse; Rec."FedEx Archive Response")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Archive Response.';
                    }
                    field(FedExLabelReportNo; Rec."FedEx Label Report No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Label Report No.';
                    }
                    field(FedExLabelFileType; Rec."FedEx Label File Type")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Label File Type.';
                    }
                }
                group(ControlFedExTest)
                {
                    Caption = 'Test';
                    field(FedExTestMode; Rec."FedEx Test Mode")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies whether to use FedEx Test Mode.';
                    }
                    field(FedExDeveloperTestKey; Rec."FedEx Developer Test Key")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Developer Test Key.';
                    }
                    field(FedExTestAccountNumber; Rec."FedEx Test Account Number")
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        ToolTip = 'Specifies the FedEx Test Account Number.';
                    }
                    field(FedExTestMeterNumber; Rec."FedEx Test Meter Number")
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        ToolTip = 'Specifies the FedEx Test Meter Number.';
                    }
                    field(FedExTestPassword; Rec."FedEx Test Password")
                    {
                        ApplicationArea = All;
                        ExtendedDatatype = Masked;
                        ToolTip = 'Specifies the FedEx Test Password.';
                    }
                    field(FedExTestOfficeIntID; Rec."FedEx Test Office Int. ID")
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        ToolTip = 'Specifies the FedEx Test Office Integrator ID.';
                    }
                    field(FedExTestProductID; Rec."FedEx Test Product ID")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Test Product ID.';
                    }
                    field(FedExTestProductVersion; Rec."FedEx Test Product Version")
                    {
                        ApplicationArea = All;
                        BlankZero = true;
                        ToolTip = 'Specifies the FedEx Test Product Version.';
                    }
                    field(FedExTestURL; Rec."FedEx Test URL")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the FedEx Test URL.';
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("URL´s")
            {
                ApplicationArea = All;
                Caption = 'URL´s';
                Tooltip = 'URL´s';
                Image = LinkWeb;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action URLs';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                RunObject = Page "BET FN Shpg Agt Lbl URL";
            }
            action("URLs")
            {
                ApplicationArea = All;
                Caption = 'URLs';
                Tooltip = 'URLs.';
                Image = LinkWeb;
                RunObject = Page "BET FN Shpg Agt Lbl URL";
            }
            action("Init Default Values")
            {
                ApplicationArea = All;
                Caption = 'Init Default Values';
                Tooltip = 'Init Default Values';
                Image = FaultDefault;

                trigger OnAction()
                var
                    SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                    RestoreDefaultValuesQst: Label 'Do you want to restore the default values?';
                begin
                    if Confirm(RestoreDefaultValuesQst, false) then
                        SalMgt_LC.InitSetup(Rec);
                end;
            }
        }
        area(navigation)
        {
            action(Incoterms)
            {
                ApplicationArea = All;
                Caption = 'Incoterms';
                Tooltip = 'Incoterms';
                Image = Relationship;
                RunObject = Page "BET FN Assigned Incoterms";
            }
            action("Shipping Agent")
            {
                ApplicationArea = All;
                Caption = 'Shipping Agent';
                Tooltip = 'Shipping Agent';
                Image = ShipAddress;
                RunObject = Page "Shipping Agents";
            }
            action("Shipping Service Options")
            {
                ApplicationArea = All;
                Caption = 'Shipping Service Options';
                Tooltip = 'Shipping Service Options';
                Image = NonStockItemSetup;
                RunObject = Page "BET FN Shipping Agt Serv Opts";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("URL´s_Promoted"; "URL´s")
                {
                }
                actionref("Init Default Values_Promoted"; "Init Default Values")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            SalMgt_LC.InitSetup(Rec);
            Rec.Insert();
        end;
    end;
}

