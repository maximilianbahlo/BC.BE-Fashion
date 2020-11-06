/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
page 5407856 "Freight Document Archive"
{
    // Cancel_G = ist vorgesehen, aber nicht umgesetzt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Freight Document Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Freight DocumentHeader Archive";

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
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                    ShowMandatory = true;
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Shipment Date Filter"; "Shipment Date Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date Filter.';
                    ShowMandatory = true;
                }
                group(Beleginformation)
                {
                    field("License plate truck"; "License plate truck")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the License plate truck.';
                    }
                    field("Seal Number"; "Seal Number")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Seal Number.';
                    }
                    field("Total Quantity"; "Total Quantity")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Quantity.';
                    }
                    field("Total Weight"; "Total Weight")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Total Weight.';
                    }
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
            }
            part(Control5079249; "Freight Document Sub Archive")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Information)
            {
                field("Logistic Document are to post"; "Logistic Document are to post")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the logistic document should be posted.';
                    Editable = false;
                }
                field("All Lines are posted"; "All Lines are posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies that all lines are posted.';
                }
                field("Error in Lines"; "Error in Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies that an error exists in the lines.';
                }
                group(Control5079246)
                {
                    ShowCaption = false;
                    field("Registering Date"; "Registering Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Registering Date.';
                    }
                    field("Registering Time"; "Registering Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Registering Time.';
                    }
                    field("Registering by User"; "Registering by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the user that has registered the document.';
                    }
                }
                group(Control5079227)
                {
                    ShowCaption = false;
                    field("Created Date"; "Created Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creation date.';
                    }
                    field("Created Time"; "Created Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                    }
                    field("Created by user"; "Created by user")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creating user.';
                    }
                }
                group(Control5079223)
                {
                    ShowCaption = false;
                    field("Printed Date"; "Printed Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the printing date.';
                    }
                    field("Printed Time"; "Printed Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the printing time.';
                    }
                    field("Printed by user"; "Printed by user")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the printing user.';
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
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                }
                field("Ship-to Name 3"; "Ship-to Name 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 3.';
                }
                field(Control5079215; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to County"; "Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
            }
            group(Control5079208)
            {
                Caption = 'Ship-to Address';
                field("Sender Name"; "Sender Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name.';
                }
                field("Sender Name 2"; "Sender Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Name 2.';
                }
                field("Sender Address"; "Sender Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address.';
                }
                field("Sender Address 2"; "Sender Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Address 2.';
                }
                field("Sender City"; "Sender City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender City.';
                }
                field("Sender Post Code"; "Sender Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Post Code.';
                }
                field("Sender County"; "Sender County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender County.';
                }
                field("Sender Country/Region Code"; "Sender Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender Country/Region Code.';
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
            group("&Print")
            {
                Caption = '&Print';
                action("Print Load List")
                {
                    ApplicationArea = All;
                    Caption = 'Print Load List';
                    Tooltip = 'Print Load List';
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    var
                        FreightDocumentHeaderArchive_LT: Record "Freight DocumentHeader Archive";
                        RegisterFreightDocumentMgt_LC: Codeunit "Register Freight Document Mgt.";
                    begin
                        FreightDocumentHeaderArchive_LT.Get("No.");
                        FreightDocumentHeaderArchive_LT.SetRecFilter();
                        //FreightDocumentHeaderArchive_LT.SetRange("No.","No.");
                        RegisterFreightDocumentMgt_LC.PrintDocument(FreightDocumentHeaderArchive_LT);
                    end;
                }
            }
            group("&Post Logistic documents")
            {
                Caption = '&Post Logistic documents';
                Image = PostOrder;
                action(Post)
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Post';
                    Tooltip = 'Post';
                    Image = PostDocument;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        RegisterFreightDocumentMgt_LC: Codeunit "Register Freight Document Mgt.";
                    begin
                        RegisterFreightDocumentMgt_LC.PostLogistikDocuments(Rec, true);
                    end;
                }
            }
        }
    }

    var
    // Cancel_G: Boolean;
}

