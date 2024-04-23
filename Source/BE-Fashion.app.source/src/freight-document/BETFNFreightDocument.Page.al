/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5079332 "BET FN Freight Document"
{
    // Cancel_G = ist vorgesehen, aber nicht umgesetzt
    // beterna KWE 26.04.19 - Code-Isolierung: FocusHandler + PingPong entfernt
    // beterna KWE 05.06.19 - Code-Isolierung: QuickEntry auf FALSE gesetzt (außer Scanfield)

    Caption = 'Freight Document';
    PageType = Document;
    SourceTable = "BET FN Freight Document Header";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';
                    QuickEntry = false;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                    QuickEntry = false;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Code.';
                    QuickEntry = false;
                    ShowMandatory = true;
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Name.';
                    QuickEntry = false;
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                    QuickEntry = false;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer No.';
                    QuickEntry = false;
                }
                field("Shipment Date Filter"; Rec."Shipment Date Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipment Date Filter.';
                    QuickEntry = false;
                    ShowMandatory = true;
                }
                group(Beleginformation)
                {
                    field("License plate truck"; Rec."License plate truck")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the License plate truck.';
                        QuickEntry = false;
                    }
                    field("Seal Number"; Rec."Seal Number")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Seal Number.';
                        QuickEntry = false;
                    }
                    field("Total Quantity"; Rec."Total Quantity")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Total Quantity.';
                        QuickEntry = false;
                    }
                    field("Total Weight"; Rec."Total Weight")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Total Weight.';
                        QuickEntry = false;
                    }
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status.';
                    QuickEntry = false;
                }
            }
            group(Scan)
            {
                Caption = 'Scan';
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    begin
                        CurrPage.BETFNScanField.Caption('Scan');
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                        Barcode_L: Code[20];
                    begin
                        if Value = '' then
                            exit;

                        Rec.Modify(true);
                        Barcode_L := Value;
                        FreightDocumentMgt_LC.InsertFreightDocumentLineFromScanfield(Rec, Barcode_L, Cancel_G);

                        Cancel_G := false;
                        CurrPage.Update(false);
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
                field(Cancel; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item will be canceled.';
                    Caption = 'Cancel';
                    QuickEntry = false;
                    Visible = false;
                }
            }
            part(Control5079243; "BET FN Freight Document Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "Line No.");
            }
            group(Information)
            {
                group(Control5079227)
                {
                    ShowCaption = false;
                    field("Created Date"; Rec."Created Date")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the creation date.';
                        QuickEntry = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created Time"; Rec."Created Time")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Creation Time.';
                        QuickEntry = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created by user"; Rec."Created by user")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the creating user.';
                        QuickEntry = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                }
                group(Control5079223)
                {
                    ShowCaption = false;
                    field("Printed Date"; Rec."Printed Date")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the printing date.';
                        QuickEntry = false;
                    }
                    field("Printed Time"; Rec."Printed Time")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the printing time.';
                        QuickEntry = false;
                    }
                    field("Printed by user"; Rec."Printed by user")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the printing user.';
                        QuickEntry = false;
                    }
                }
            }
            group("Ship-to Address")
            {
                Caption = 'Ship-to Address';
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Name.';
                    QuickEntry = false;
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Name 2.';
                    QuickEntry = false;
                }
                field("Ship-to Name 3"; Rec."Ship-to Name 3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Name 3.';
                    QuickEntry = false;
                }
                field(Control5079215; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Address.';
                    QuickEntry = false;
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Address 2.';
                    QuickEntry = false;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to City.';
                    QuickEntry = false;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Contact.';
                    QuickEntry = false;
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Post Code.';
                    QuickEntry = false;
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to County.';
                    QuickEntry = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to Country/Region Code.';
                    QuickEntry = false;
                }
            }
            group(Control5079208)
            {
                Caption = 'Ship-to Address';
                field("Sender Name"; Rec."Sender Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sender Name.';
                    QuickEntry = false;
                }
                field("Sender Name 2"; Rec."Sender Name 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sender Name 2.';
                    QuickEntry = false;
                }
                field("Sender Address"; Rec."Sender Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sender Address.';
                    QuickEntry = false;
                }
                field("Sender Address 2"; Rec."Sender Address 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sender Address 2.';
                    QuickEntry = false;
                }
                field("Sender City"; Rec."Sender City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sender City.';
                    QuickEntry = false;
                }
                field("Sender Post Code"; Rec."Sender Post Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sender Post Code.';
                    QuickEntry = false;
                }
                field("Sender County"; Rec."Sender County")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sender County.';
                    QuickEntry = false;
                }
                field("Sender Country/Region Code"; Rec."Sender Country/Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sender Country/Region Code.';
                    QuickEntry = false;
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Get Source Documents")
                {
                    ApplicationArea = All;
                    Caption = 'Get Source Documents';
                    ToolTip = 'Get Source Documents';
                    Image = GetSourceDoc;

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
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Release Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action(Release)
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    ToolTip = 'Release';
                    Image = ReleaseDoc;
                    ShortcutKey = 'Ctrl+F9';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Release2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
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
                    Caption = 'Reopen';
                    ToolTip = 'Reopen';
                    Image = ReOpen;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Re&open2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    trigger OnAction()
                    var
                        FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                    begin
                        FreightDocumentMgt_LC.UnReleaseDocument(Rec, true);
                    end;
                }
            }
            group("Release Group")
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Release2)
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    ToolTip = 'Release.';
                    Image = ReleaseDoc;
                    ShortcutKey = 'Ctrl+F9';

                    trigger OnAction()
                    var
                        FreightDocumentMgt_LC: Codeunit "BET FN Freight Document Mgt";
                    begin
                        FreightDocumentMgt_LC.ReleaseDocument(Rec, true);
                    end;
                }
                action("Re&open2")
                {
                    ApplicationArea = All;
                    Caption = 'Reopen';
                    ToolTip = 'Reopen.';
                    Image = ReOpen;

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
                Caption = 'Registering';
                Image = PostOrder;
                action("&Register")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Register';
                    ToolTip = 'Register';
                    Image = RegisterPutAway;
                    ShortcutKey = 'F9';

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
                    Caption = 'Register and Print';
                    ToolTip = 'Register and Print';
                    Image = RegisteredDocs;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    var
                        RegisterFreightDocumentMgt_LC: Codeunit "BET FN Register Frt Doc Mgt";
                    begin
                        RegisterFreightDocumentMgt_LC.RegisterYesNo(Rec, true);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Get Source Documents_Promoted"; "Get Source Documents")
                {
                }
#pragma warning disable AL0432
                actionref(Release_Promoted; Release)
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = 'Action has been obsoleted.';
                }
                actionref("Re&open_Promoted"; "Re&open")
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = 'Action has been obsoleted.';
                }
#pragma warning restore AL0432
                actionref("&Register_Promoted"; "&Register")
                {
                }
                actionref("&Register and Print_Promoted"; "&Register and Print")
                {
                }
            }
        }
    }

    var
        Cancel_G: Boolean;
}

