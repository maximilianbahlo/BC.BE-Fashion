page 5407856 "Freight Document Archive"
{
    // Cancel_G = ist vorgesehen, aber nicht umgesetzt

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

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ShowMandatory = true;
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("Shipment Date Filter"; "Shipment Date Filter")
                {
                    ShowMandatory = true;
                }
                group(Beleginformation)
                {
                    field("License plate truck"; "License plate truck")
                    {
                    }
                    field("Seal Number"; "Seal Number")
                    {
                    }
                    field("Total Quantity"; "Total Quantity")
                    {
                    }
                    field("Total Weight"; "Total Weight")
                    {
                    }
                }
                field(Status; Status)
                {
                }
            }
            part(Control5079249; "Freight Document Sub Archive")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Information)
            {
                field("Logistic Document are to post"; "Logistic Document are to post")
                {
                    Editable = false;
                }
                field("All Lines are posted"; "All Lines are posted")
                {
                }
                field("Error in Lines"; "Error in Lines")
                {
                }
                group(Control5079246)
                {
                    ShowCaption = false;
                    field("Registering Date"; "Registering Date")
                    {
                    }
                    field("Registering Time"; "Registering Time")
                    {
                    }
                    field("Registering by User"; "Registering by User")
                    {
                    }
                }
                group(Control5079227)
                {
                    ShowCaption = false;
                    field("Created Date"; "Created Date")
                    {
                    }
                    field("Created Time"; "Created Time")
                    {
                    }
                    field("Created by user"; "Created by user")
                    {
                    }
                }
                group(Control5079223)
                {
                    ShowCaption = false;
                    field("Printed Date"; "Printed Date")
                    {
                    }
                    field("Printed Time"; "Printed Time")
                    {
                    }
                    field("Printed by user"; "Printed by user")
                    {
                    }
                }
            }
            group("Ship-to Address")
            {
                Caption = 'Ship-to Address';
                field("Ship-to Name"; "Ship-to Name")
                {
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                }
                field("Ship-to Name 3"; "Ship-to Name 3")
                {
                }
                field(Control5079215; "Ship-to Address")
                {
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                }
                field("Ship-to City"; "Ship-to City")
                {
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                }
                field("Ship-to County"; "Ship-to County")
                {
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                }
            }
            group(Control5079208)
            {
                Caption = 'Ship-to Address';
                field("Sender Name"; "Sender Name")
                {
                }
                field("Sender Name 2"; "Sender Name 2")
                {
                }
                field("Sender Address"; "Sender Address")
                {
                }
                field("Sender Address 2"; "Sender Address 2")
                {
                }
                field("Sender City"; "Sender City")
                {
                }
                field("Sender Post Code"; "Sender Post Code")
                {
                }
                field("Sender County"; "Sender County")
                {
                }
                field("Sender Country/Region Code"; "Sender Country/Region Code")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
            }
            systempart(Control1905767507; Notes)
            {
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
                    Caption = 'Print Load List';
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    var
                        FreightDocumentHeaderArchive_LT: Record "Freight DocumentHeader Archive";
                        RegisterFreightDocumentMgt_LC: Codeunit "Register Freight Document Mgt.";
                    begin
                        FreightDocumentHeaderArchive_LT.Get("No.");
                        FreightDocumentHeaderArchive_LT.SetRecFilter();
                        //FreightDocumentHeaderArchive_LT.SETRANGE("No.","No.");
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
                    Image = PostDocument;
                    Promoted = true;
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

