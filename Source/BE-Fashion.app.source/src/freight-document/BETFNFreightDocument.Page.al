/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5079332 "BET FN Freight Document"
{
    // Cancel_G = ist vorgesehen, aber nicht umgesetzt
    // beterna KWE 26.04.19 - Code-Isolierung: FocusHandler + PingPong entfernt
    // beterna KWE 05.06.19 - Code-Isolierung: QuickEntry auf FALSE gesetzt (außer Scanfield)

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Freight Document';
    PageType = Document;
    SourceTable = "BET FN Freight Document Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    QuickEntry = false;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    QuickEntry = false;
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                    QuickEntry = false;
                    ShowMandatory = true;
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                    QuickEntry = false;
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                    QuickEntry = false;
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                    QuickEntry = false;
                }
                field("Shipment Date Filter"; "Shipment Date Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date Filter.';
                    QuickEntry = false;
                    ShowMandatory = true;
                }
                group(Beleginformation)
                {
                    field("License plate truck"; "License plate truck")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the License plate truck.';
                        QuickEntry = false;
                    }
                    field("Seal Number"; "Seal Number")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Seal Number.';
                        QuickEntry = false;
                    }
                    field("Total Quantity"; "Total Quantity")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Quantity.';
                        QuickEntry = false;
                    }
                    field("Total Weight"; "Total Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Weight.';
                        QuickEntry = false;
                    }
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    QuickEntry = false;
                }
            }
            group(Scan)
            {
                Caption = 'Scan';
                field(ScanField; Barcode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scanfield.';
                    Caption = 'Scan';

                    trigger OnValidate()
                    var
                        FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                    begin
                        if Barcode_G = '' then
                            exit;

                        Modify(true);
                        FreightDocumentMgt_LC.InsertFreightDocumentLineFromScanfield(Rec, Barcode_G, Cancel_G);

                        Clear(Barcode_G);
                        Cancel_G := false;
                        CurrPage.Update(false);
                    end;
                }
                field(Cancel; Cancel_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item will be canceled.';
                    Caption = 'Cancel';
                    QuickEntry = false;
                    Visible = false;
                }
            }
            part(Control5079243; "BET FN Freight Document Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Line No.");
            }
            group(Information)
            {
                group(Control5079227)
                {
                    ShowCaption = false;
                    field("Created Date"; "Created Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creation date.';
                        QuickEntry = false;
                    }
                    field("Created Time"; "Created Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                        QuickEntry = false;
                    }
                    field("Created by user"; "Created by user")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creating user.';
                        QuickEntry = false;
                    }
                }
                group(Control5079223)
                {
                    ShowCaption = false;
                    field("Printed Date"; "Printed Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the printing date.';
                        QuickEntry = false;
                    }
                    field("Printed Time"; "Printed Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the printing time.';
                        QuickEntry = false;
                    }
                    field("Printed by user"; "Printed by user")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the printing user.';
                        QuickEntry = false;
                    }
                }
            }
            group("Ship-to Address")
            {
                Caption = 'Ship-to Address';
                field("Ship-to Name"; "Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                    QuickEntry = false;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    QuickEntry = false;
                }
                field("Ship-to Name 3"; "Ship-to Name 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 3.';
                    QuickEntry = false;
                }
                field(Control5079215; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                    QuickEntry = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    QuickEntry = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                    QuickEntry = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    QuickEntry = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                    QuickEntry = false;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    QuickEntry = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    QuickEntry = false;
                }
            }
            group(Control5079208)
            {
                Caption = 'Ship-to Address';
                field("Sender Name"; "Sender Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name.';
                    QuickEntry = false;
                }
                field("Sender Name 2"; "Sender Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name 2.';
                    QuickEntry = false;
                }
                field("Sender Address"; "Sender Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address.';
                    QuickEntry = false;
                }
                field("Sender Address 2"; "Sender Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address 2.';
                    QuickEntry = false;
                }
                field("Sender City"; "Sender City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender City.';
                    QuickEntry = false;
                }
                field("Sender Post Code"; "Sender Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Post Code.';
                    QuickEntry = false;
                }
                field("Sender County"; "Sender County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender County.';
                    QuickEntry = false;
                }
                field("Sender Country/Region Code"; "Sender Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Country/Region Code.';
                    QuickEntry = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Get Source Documents")
                {
                    ApplicationArea = All;
                    Caption = 'Get Source Documents';
                    Tooltip = 'Get Source Documents';
                    Image = GetSourceDoc;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                    begin
                        FreightDocumentMgt_LC.GetSourceDocuments(Rec);
                    end;
                }
            }
            group(Action5079247)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Release)
                {
                    ApplicationArea = All;
                    Caption = 'Re&lease';
                    Tooltip = 'Re&lease';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    var
                        FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                    begin
                        FreightDocumentMgt_LC.ReleaseDocument(Rec, true);
                    end;
                }
                action("Re&open")
                {
                    ApplicationArea = All;
                    Caption = 'Re&open';
                    Tooltip = 'Re&open';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                    begin
                        FreightDocumentMgt_LC.UnReleaseDocument(Rec, true);
                    end;
                }
            }
            group("&Registering")
            {
                Caption = '&Registering';
                Image = PostOrder;
                action("&Register")
                {
                    ApplicationArea = Warehouse;
                    Caption = '&Register';
                    Tooltip = '&Register';
                    Image = RegisterPutAway;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        RegisterFreightDocumentMgt_LC: Codeunit "BET FN Register Frt Doc Mgt";
                    begin
                        RegisterFreightDocumentMgt_LC.RegisterYesNo(Rec, false);
                    end;
                }
                action("&Register and Print")
                {
                    ApplicationArea = Warehouse;
                    Caption = '&Register and Print';
                    Tooltip = '&Register and Print';
                    Image = RegisteredDocs;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        RegisterFreightDocumentMgt_LC: Codeunit "BET FN Register Frt Doc Mgt";
                    begin
                        RegisterFreightDocumentMgt_LC.RegisterYesNo(Rec, true);
                    end;
                }
            }
        }
    }

    var
        Barcode_G: Code[20];
        Cancel_G: Boolean;
}

