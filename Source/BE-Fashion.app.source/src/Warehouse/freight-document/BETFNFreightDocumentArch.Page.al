/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5407856 "BET FN Freight Document Arch"
{
    // Cancel_G = ist vorgesehen, aber nicht umgesetzt

    Caption = 'Freight Document Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Freight Doc Hdr Arch";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ApplicationArea = All;
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Shipment Date Filter"; Rec."Shipment Date Filter")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                group(Beleginformation)
                {
                    field("License plate truck"; Rec."License plate truck")
                    {
                        ApplicationArea = All;
                    }
                    field("Seal Number"; Rec."Seal Number")
                    {
                        ApplicationArea = All;
                    }
                    field("Total Quantity"; Rec."Total Quantity")
                    {
                        ApplicationArea = All;
                    }
                    field("Total Weight"; Rec."Total Weight")
                    {
                        ApplicationArea = All;
                    }
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
            part(Control5079249; "BET FN Freight Doc Subp Arch")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
            }
            group(Information)
            {
                field("Logistic Document are to post"; Rec."Logistic Document are to post")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("All Lines are posted"; Rec."All Lines are posted")
                {
                    ApplicationArea = All;
                }
                field("Error in Lines"; Rec."Error in Lines")
                {
                    ApplicationArea = All;
                }
                group(Control5079246)
                {
                    ShowCaption = false;
                    field("Registering Date"; Rec."Registering Date")
                    {
                        ApplicationArea = All;
                    }
                    field("Registering Time"; Rec."Registering Time")
                    {
                        ApplicationArea = All;
                    }
                    field("Registering by User"; Rec."Registering by User")
                    {
                        ApplicationArea = All;
                    }
                }
                group(Control5079227)
                {
                    ShowCaption = false;
                    field("Created Date"; Rec."Created Date")
                    {
                        ApplicationArea = All;
                    }
                    field("Created Time"; Rec."Created Time")
                    {
                        ApplicationArea = All;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created by user"; Rec."Created by user")
                    {
                        ApplicationArea = All;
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
                    }
                    field("Printed Time"; Rec."Printed Time")
                    {
                        ApplicationArea = All;
                    }
                    field("Printed by user"; Rec."Printed by user")
                    {
                        ApplicationArea = All;
                    }
                }
            }
            group("Ship-to Address")
            {
                Caption = 'Ship-to Address';
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Name 3"; Rec."Ship-to Name 3")
                {
                    ApplicationArea = All;
                }
                field(Control5079215; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ApplicationArea = All;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                }
            }
            group(Control5079208)
            {
                Caption = 'Ship-to Address';
                field("Sender Name"; Rec."Sender Name")
                {
                    ApplicationArea = All;
                }
                field("Sender Name 2"; Rec."Sender Name 2")
                {
                    ApplicationArea = All;
                }
                field("Sender Address"; Rec."Sender Address")
                {
                    ApplicationArea = All;
                }
                field("Sender Address 2"; Rec."Sender Address 2")
                {
                    ApplicationArea = All;
                }
                field("Sender City"; Rec."Sender City")
                {
                    ApplicationArea = All;
                }
                field("Sender Post Code"; Rec."Sender Post Code")
                {
                    ApplicationArea = All;
                }
                field("Sender County"; Rec."Sender County")
                {
                    ApplicationArea = All;
                }
                field("Sender Country/Region Code"; Rec."Sender Country/Region Code")
                {
                    ApplicationArea = All;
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
            group("&Print")
            {
                Caption = 'Print';
                action("Print Load List")
                {
                    ApplicationArea = All;
                    Caption = 'Print Load List';
                    ToolTip = 'Print Load List';
                    Image = PrintDocument;

                    trigger OnAction()
                    var
                        FreightDocumentHeaderArchive_LT: Record "BET FN Freight Doc Hdr Arch";
                        RegisterFreightDocumentMgt_LC: Codeunit "BET FN Register Frt Doc Mgt";
                    begin
                        FreightDocumentHeaderArchive_LT.Get(Rec."No.");
                        FreightDocumentHeaderArchive_LT.SetRecFilter();
                        //FreightDocumentHeaderArchive_LT.SetRange("No.","No.");
                        RegisterFreightDocumentMgt_LC.PrintDocument(FreightDocumentHeaderArchive_LT);
                    end;
                }
            }
            group("&Post Logistic documents")
            {
                Caption = 'Post Logistic documents';
                Image = PostOrder;
                action(Post)
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Post';
                    ToolTip = 'Post';
                    Image = PostDocument;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    var
                        RegisterFreightDocumentMgt_LC: Codeunit "BET FN Register Frt Doc Mgt";
                    begin
                        RegisterFreightDocumentMgt_LC.PostLogistikDocuments(Rec, true);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Post_Promoted; Post)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref("Print Load List_Promoted"; "Print Load List")
                {
                }
            }
        }
    }

    var
    // Cancel_G: Boolean;
}

