/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
page 5232727 "BET FN Shpg Agt Lbl Setup"
{
    // beterna YB 28.08.17 neue Felder ID 600-691 für Post CH angelegt

    Caption = 'Shipping Agent Label Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Shipping Agt Lbl Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Print Type PDF"; "Print Type PDF")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Print Type PDF.';
                }
                field("Ghost Script Path"; "Ghost Script Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ghost Script Path.';

                    trigger OnAssistEdit()
                    begin
                        SalMgt_GC.UrlDirectFolderSelection("Ghost Script Path", 'GHOST');
                    end;
                }
                field("Sumatra PDF Path"; "Sumatra PDF Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sumatra PDF Path.';
                }
                field("Goods Description"; "Goods Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Goods Description.';
                }
                field("Mail for Test Mode"; "Mail for Test Mode")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Mail for Test Mode.';
                }
                field("Mail for undeliverable E-Mail"; "Mail for undeliverable E-Mail")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Mail for undeliverable E-Mail.';
                }
                field("Mail Notif. from Name"; "Mail Notif. from Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Mail Notif. from Name.';
                }
                field("Default Phone No."; "Default Phone No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Phone No.';
                }
            }
            group("Internal Process")
            {
                Caption = 'Internal Process';
                field("Create FN Document"; "Create FN Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Fashion Document will be created.';
                }
                field("Attachment Type for Label"; "Attachment Type for Label")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attachment Type for Labels.';
                }
                field("Attachment Type Return Label"; "Attachment Type Return Label")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attachment Type for Return Labels.';
                }
                field("Attachment Type for Exp. Doc."; "Attachment Type for Exp. Doc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attachment Type for Export Documents.';
                }
                field("Create Link"; "Create Link")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a link will be created.';
                }
                field("Create Event Jnl. Entries"; "Create Event Jnl. Entries")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if EDI Event Journal Entries will be created.';
                }
                field("Archive Request Files"; "Archive Request Files")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Request Files will be archived.';
                }
                field("Archive Reponse Files"; "Archive Reponse Files")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the responded files will be archived.';
                }
                field("Archive Reponse only Errors"; "Archive Reponse only Errors")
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
                    field("DHL Application ID Vers."; "DHL Application ID Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Application ID Vers.';
                    }
                    field("DHL Application Token Vers."; "DHL Application Token Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Application Token Vers.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Url Vers. SOAP"; "DHL Url Vers. SOAP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Url Vers. SOAP.';
                    }
                    field("DHL Url Vers. REST"; "DHL Url Vers. REST")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Url Vers. REST.';
                    }
                    field("DHL Label File Type Vers."; "DHL Label File Type Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Label File Type Vers.';
                    }
                    field("DHL Archive Request Vers."; "DHL Archive Request Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Archive Request Vers.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DHL Archive Request Vers.", 'DHLV_ARCH_REQ');
                        end;
                    }
                    field("DHL Archive Response Vers."; "DHL Archive Response Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Archive Response Vers.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DHL Archive Response Vers.", 'DHLV_ARCH_RSP');
                        end;
                    }
                    field("DHL Cis User Vers."; "DHL Cis User Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Cis User Vers.';
                    }
                    field("DHL Cis Signature Vers."; "DHL Cis Signature Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Cis Signature Vers.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Cis EKP Vers."; "DHL Cis EKP Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Cis EKP Vers.';
                    }
                    field("DHL Label Report No. Vers."; "DHL Label Report No. Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Label Report No. Vers.';
                    }
                    field("DHL def. Pack. Weight Vers."; "DHL def. Pack. Weight Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL def. Pack. Weight Vers.';
                    }
                }
                group(Test)
                {
                    Caption = 'Test';
                    field("DHL Test Mode Vers."; "DHL Test Mode Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Mode Vers.';
                    }
                    field("DHL Developer ID Vers."; "DHL Developer ID Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Developer ID Vers.';
                    }
                    field("DHL Dev. Password Vers."; "DHL Dev. Password Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Dev. Password Vers.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Test Cis User Vers."; "DHL Test Cis User Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Cis User Vers.';
                    }
                    field("DHL Test Cis Signature Vers."; "DHL Test Cis Signature Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Cis Signature Vers.';
                    }
                    field("DHL Test Cis EKP Vers."; "DHL Test Cis EKP Vers.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Cis EKP Vers.';
                    }
                    field("DHL Test Url Vers. SOAP"; "DHL Test Url Vers. SOAP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Url Vers. SOAP.';
                    }
                    field("DHL Test Url Vers. REST"; "DHL Test Url Vers. REST")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Url Vers. REST.';
                    }
                }
            }
            group("DHL - Express Global Webservices")
            {
                Caption = 'DHL - Express Global Webservices';
                group(Control5079300)
                {
                    Caption = 'Productive';
                    field("DHL Username Express"; "DHL Username Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Username Express.';
                    }
                    field("DHL Password Express"; "DHL Password Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Password Express.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Account Express"; "DHL Account Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Account Express.';
                    }
                    field("DHL Url Express"; "DHL Url Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Url Express.';
                    }
                    field("DHL Label File Type Express"; "DHL Label File Type Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Label File Type Express.';
                    }
                    field("DHL Archive Request Express"; "DHL Archive Request Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Archive Request Express.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DHL Archive Request Express", 'DHLE_ARCH_REQ');
                        end;
                    }
                    field("DHL Archive Response Express"; "DHL Archive Response Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Archive Response Express.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DHL Archive Response Express", 'DHLE_ARCH_RSP');
                        end;
                    }
                    field("DHL Label Report No. Express"; "DHL Label Report No. Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Label Report No. Express.';
                    }
                    field("DHL def. Pack. Weight Express"; "DHL def. Pack. Weight Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL def. Pack. Weight Express.';
                    }
                    field("DHL Def. Pack. Length"; "DHL Def. Pack. Length")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Def. Pack. Length.';
                    }
                    field("DHL Def. Pack. Width"; "DHL Def. Pack. Width")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Def. Pack. Width.';
                    }
                    field("DHL Def. Pack. Height"; "DHL Def. Pack. Height")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Def. Pack. Height.';
                    }
                    field("DHL Def. Pickup Time Express"; "DHL Def. Pickup Time Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Def. Pickup Time Express.';
                    }
                }
                group(Control5079290)
                {
                    Caption = 'Test';
                    field("DHL Test Mode Express"; "DHL Test Mode Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Mode Express.';
                    }
                    field("DHL Test Username Express"; "DHL Test Username Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Username Express.';
                    }
                    field("DHL Test Password Express"; "DHL Test Password Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Password Express.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Test Account Express"; "DHL Test Account Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Account Express.';
                    }
                    field("DHL Test Url Express"; "DHL Test Url Express")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Url Express.';
                    }
                }
            }
            group("DHL - Intraship")
            {
                Caption = 'DHL - Intraship';
                group(Control63042)
                {
                    Caption = 'Productive';
                    field("DHL Application ID Intras."; "DHL Application ID Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Application ID Intras.';
                    }
                    field("DHL Application Token Intras."; "DHL Application Token Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Application Token Intras.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Url Intras."; "DHL Url Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Url Intras.';
                    }
                    field("DHL Label File Type Intras."; "DHL Label File Type Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Label File Type Intras.';
                    }
                    field("DHL Archive Request Intras."; "DHL Archive Request Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Archive Request Intras.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DHL Archive Request Intras.", 'DHL_ARCH_REQ');
                        end;
                    }
                    field("DHL Archive Response Intras."; "DHL Archive Response Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Archive Response Intras.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DHL Archive Response Intras.", 'DHL_ARCH_RSP');
                        end;
                    }
                    field("DHL Cis User Intras."; "DHL Cis User Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Cis User Intras.';
                    }
                    field("DHL Cis Signature Intras."; "DHL Cis Signature Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Cis Signature Intras.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Cis EKP Intras."; "DHL Cis EKP Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Cis EKP Intras.';
                    }
                    field("DHL Cis Partner ID Intras."; "DHL Cis Partner ID Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Cis Partner ID Intras.';
                    }
                    field("DHL Label Report No. Intras."; "DHL Label Report No. Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Label Report No. Intras.';
                    }
                    field("DHL def. Pack. Weight Intras."; "DHL def. Pack. Weight Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL def. Pack. Weight Intras.';
                    }
                }
                group(Control63013)
                {
                    Caption = 'Test';
                    field("DHL Test Mode Intras."; "DHL Test Mode Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Mode Intras.';
                    }
                    field("DHL Developer ID Intras."; "DHL Developer ID Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Developer ID Intras.';
                    }
                    field("DHL Dev. Password Intras."; "DHL Dev. Password Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Dev. Password Intras.';
                        ExtendedDatatype = Masked;
                    }
                    field("DHL Test Cis User Intras."; "DHL Test Cis User Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Cis User Intras.';
                    }
                    field("DHL Test Cis Signature Intras."; "DHL Test Cis Signature Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Cis Signature Intras.';
                    }
                    field("DHL Test Cis EKP Intras."; "DHL Test Cis EKP Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Cis EKP Intras.';
                    }
                    field("DHL Test Cis Partner ID Intras"; "DHL Test Cis Partner ID Intras")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Cis Partner ID Intras.';
                    }
                    field("DHL Test Url Intras."; "DHL Test Url Intras.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DHL Test Url Intras.';
                    }
                }
            }
            group("UPS - United Parcel Service of America")
            {
                Caption = 'UPS - United Parcel Service of America';
                group(Control63046)
                {
                    Caption = 'Productive';
                    field("UPS User ID"; "UPS User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS User ID.';
                    }
                    field("UPS Password"; "UPS Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("UPS Shipper No."; "UPS Shipper No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Shipper No.';
                    }
                    field("UPS Access License No."; "UPS Access License No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Access License No.';
                        ExtendedDatatype = Masked;
                    }
                    field("UPS Url"; "UPS Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Url.';
                    }
                    field("UPS Label File Type"; "UPS Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Label File Type.';
                    }
                    field("UPS Archive Request"; "UPS Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Archive Request.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("UPS Archive Request", 'UPS_ARCH_REQ');
                        end;
                    }
                    field("UPS Archive Response"; "UPS Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Archive Response.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("UPS Archive Response", 'UPS_ARCH_RSP');
                        end;
                    }
                    field("UPS Label Report No."; "UPS Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Label Report No.';
                    }
                    field("UPS def. Pack. Weight"; "UPS def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS def. Pack. Weight.';
                    }
                    field("UPS negotiated Rates"; "UPS negotiated Rates")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS negotiated Rates.';
                    }
                    field("UPS own Auth. Count"; "UPS own Auth. Count")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS own Auth. Count.';
                    }
                }
                group(Control63047)
                {
                    Caption = 'Test';
                    field("UPS Test Mode"; "UPS Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Mode.';
                    }
                    field("UPS Test User ID"; "UPS Test User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test User ID.';
                    }
                    field("UPS Test Password"; "UPS Test Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("UPS Test Shipper No."; "UPS Test Shipper No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Shipper No.';
                    }
                    field("UPS Test Access License No."; "UPS Test Access License No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the UPS Test Access License No.';
                        ExtendedDatatype = Masked;
                    }
                    field("UPS Test Url"; "UPS Test Url")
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
                    field("DPD Cloud Partner Name"; "DPD Cloud Partner Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Partner Name.';
                    }
                    field("DPD Cloud Partner Token"; "DPD Cloud Partner Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Partner Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Cloud Cloud User ID"; "DPD Cloud Cloud User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Cloud User ID.';
                    }
                    field("DPD Cloud Token"; "DPD Cloud Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Cloud Url"; "DPD Cloud Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Url.';
                    }
                    field("DPD Cloud Archive Request"; "DPD Cloud Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Archive Request.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DPD Cloud Archive Request", 'DPD_CLOUD_ARCH_REQ');
                        end;
                    }
                    field("DPD Cloud Archive Response"; "DPD Cloud Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Archive Response.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DPD Cloud Archive Response", 'DPD_CLOUD_ARCH_RSP');
                        end;
                    }
                    field("DPD Cloud Label Report No."; "DPD Cloud Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Label Report No.';
                    }
                    field("DPD Cloud def. Pack. Weight"; "DPD Cloud def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud def. Pack. Weight.';
                    }
                    field("DPD Cloud Label File Type"; "DPD Cloud Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Label File Type.';
                    }
                }
                group(Control63052)
                {
                    Caption = 'Test';
                    field("DPD Cloud Test Mode"; "DPD Cloud Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Mode.';
                    }
                    field("DPD Cloud Test Partner Name"; "DPD Cloud Test Partner Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Partner Name.';
                    }
                    field("DPD Cloud Test Partner Token"; "DPD Cloud Test Partner Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Partner Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Cloud Test Cloud User ID"; "DPD Cloud Test Cloud User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Cloud User ID.';
                    }
                    field("DPD Cloud Test Cloud Token"; "DPD Cloud Test Cloud Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Cloud Test Cloud Token.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Cloud Test Url"; "DPD Cloud Test Url")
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
                    field("DPD Core Cust. No."; "DPD Core Cust. No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Cust. No.';
                    }
                    field("DPD Core Delis. ID"; "DPD Core Delis. ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Delis. ID.';
                    }
                    field("DPD Core Password"; "DPD Core Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Core Token"; "DPD Core Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Token.';
                        Editable = false;
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Core Token Date"; "DPD Core Token Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Token Date.';
                        Editable = false;
                    }
                    field("DPD Core Sending Depot"; "DPD Core Sending Depot")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Sending Depot.';
                        Editable = false;
                    }
                    field("DPD Core Url"; "DPD Core Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Url.';
                    }
                    field("DPD Core own Lbl. Nos."; "DPD Core own Lbl. Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core own Lbl. number-series.';
                    }
                    field("DPD Core Parcel Label Nos."; "DPD Core Parcel Label Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Parcel Label number-series.';
                    }
                    field("DPD Core Archive Request"; "DPD Core Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Archive Request.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DPD Core Archive Request", 'DPD_CORE_ARCH_REQ');
                        end;
                    }
                    field("DPD Core Archive Response"; "DPD Core Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Archive Response.';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DPD Core Archive Response", 'DPD_CORE_ARCH_RSP');
                        end;
                    }
                    field("DPD Core Label Report No."; "DPD Core Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Label Report No.';
                    }
                    field("DPD Core def. Pack. Weight"; "DPD Core def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core def. Pack. Weight.';
                    }
                    field("DPD Core Label File Type"; "DPD Core Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Label File Type.';
                    }
                    field("DPD Core Label Size"; "DPD Core Label Size")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Label Size.';
                    }
                    field("DPD Core 2D Barcode"; "DPD Core 2D Barcode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core 2D Barcode.';
                    }
                }
                group(Control5079208)
                {
                    Caption = 'Test';
                    field("DPD Core Test Mode"; "DPD Core Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Mode.';
                    }
                    field("DPD Core Test Cust. No."; "DPD Core Test Cust. No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Cust. No.';
                    }
                    field("DPD Core Test Delis. ID"; "DPD Core Test Delis. ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Delis. ID.';
                    }
                    field("DPD Core Test Password"; "DPD Core Test Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Core Test Token"; "DPD Core Test Token")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Token.';
                        Editable = false;
                        ExtendedDatatype = Masked;
                    }
                    field("DPD Core Test Token Date"; "DPD Core Test Token Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Token Date.';
                        Editable = false;
                    }
                    field("DPD Core Test Sending Depot"; "DPD Core Test Sending Depot")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Sending Depot.';
                        Editable = false;
                    }
                    field("DPD Core Test Url"; "DPD Core Test Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test Url.';
                    }
                    field("DPD Core Test own Lbl. Nos."; "DPD Core Test own Lbl. Nos.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the DPD Core Test own Lbl. number-series.';
                    }
                    field("DPD Core Test Parcel Lbl. Nos."; "DPD Core Test Parcel Lbl. Nos.")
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
                    field("PCH Webservice User"; "PCH Webservice User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Webservice User.';
                    }
                    field("PCH Webservice Password"; "PCH Webservice Password")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Webservice Password.';
                        ExtendedDatatype = Masked;
                    }
                    field("PCH Webservice License"; "PCH Webservice License")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Webservice License.';
                    }
                    field("PCH Url"; "PCH Url")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Url.';
                    }
                    field("PCH Archive Request"; "PCH Archive Request")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Archive Request.';
                        Caption = 'PCH Archive Request';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DHL Archive Request Vers.", 'DHLV_ARCH_REQ');
                        end;
                    }
                    field("PCH Archive Response"; "PCH Archive Response")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Archive Response.';
                        Caption = 'PCH Archive Response';

                        trigger OnAssistEdit()
                        begin
                            SalMgt_GC.UrlDirectFolderSelection("DHL Archive Response Vers.", 'DHLV_ARCH_RSP');
                        end;
                    }
                    field("PCH Label File Type"; "PCH Label File Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Label File Type.';
                    }
                    field("PCH Label Size"; "PCH Label Size")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Label Size.';
                        ExtendedDatatype = Masked;
                    }
                    field("PCH Label Layout"; "PCH Label Layout")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Label Layout.';
                        ExtendedDatatype = Masked;
                    }
                    field("PCH Label Report No."; "PCH Label Report No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Label Report No.';
                    }
                    field("PCH def. Pack. Weight"; "PCH def. Pack. Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH def. Pack. Weight.';
                    }
                }
                group(Control5079276)
                {
                    Caption = 'Test';
                    field("PCH Test Mode"; "PCH Test Mode")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the PCH Test Mode.';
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
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Shpg Agt Lbl URL";
            }
            action("Init Default Values")
            {
                ApplicationArea = All;
                Caption = 'Init Default Values';
                Tooltip = 'Init Default Values';
                Image = FaultDefault;
                Promoted = true;
                PromotedCategory = Process;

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
    }

    trigger OnOpenPage()
    var
        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
    begin
        Reset();
        if not Get() then begin
            Init();
            SalMgt_LC.InitSetup(Rec);
            Insert();
        end;
    end;

    var
        SalMgt_GC: Codeunit "BET FN Shpg Agt Lbl Mgt";
}

