page 5232552 "Package List"
{
    // BEDAV BSF 31.03.16 - Versandlabel erstellen / löschen

    ApplicationArea = All;
    Caption = 'Package List';
    CardPageID = Package;
    Editable = false;
    PageType = List;
    SourceTable = "Package Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Shipment No."; "Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment No.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Shipping Unit"; "Shipping Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Unit.';
                }
                field(Weight; Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field(Volume; Volume)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Volume.';
                }
                field("Manual Package"; "Manual Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the package was manually created.';
                    Editable = false;
                }
                field("Tracking ID"; "Tracking ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
                field("Package was weighted"; "Package was weighted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Package was weighed.';
                    Editable = false;
                }
                field("Label Printed"; "Label Printed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the shipping label was printed.';
                    Editable = false;
                }
                field("Label Printed at Date"; "Label Printed at Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing date of the shipping label.';
                    Editable = false;
                    Importance = Additional;
                    Visible = false;
                }
                field("Label Printed from User"; "Label Printed from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has printed the shipping label.';
                    Editable = false;
                    Importance = Additional;
                    Visible = false;
                }
                field("Ship. Consolidation No."; "Ship. Consolidation No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Consolidation No.';
                    Editable = false;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Visible = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Visible = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Visible = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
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
                    Visible = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                    Editable = false;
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
                    Editable = false;
                }
                field("Shipping Agent Service Descr."; "Shipping Agent Service Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Description';
                }
                field("1 Step Multip. Colour assigned"; "1 Step Multip. Colour assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "1 Step Multip. Colour assigned".';
                }
                field("1 Step Multip. Colour Picture"; "1 Step Multip. Colour Picture")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "1 Step Multip. Colour Picture".';
                    ColumnSpan = 1;
                    RowSpan = 1;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Line)
            {
                Caption = 'Line';
                action(ExtDocs)
                {
                    ApplicationArea = All;
                    Caption = '&External Documents';
                    Tooltip = '&External Documents';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                        RecordRef_LRR: RecordRef;
                    begin
                        // Fashion FDOC ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                        // ...Fashion FDOC
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Create Shipping Label")
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = PrintCover;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //Versandaukfleber (UPS etc.)
                        PrintShippingAgentLabel(Rec, true);
                    end;
                }
                action(Action5079225)
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
                    begin
                        SalMgt_LC.GetLabel_Package(Rec, true); // ... BEDAV BSF 31.03.16 ...
                    end;
                }
                action(Action5079228)
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
                    begin
                        //SalMgt_LC.GetLabel_Package(Rec,TRUE); // ... BEDAV BSF 31.03.16 ...
                        SalMgt_LC.GetLabelFromExternalDocuments_Package(Rec);
                    end;
                }
                action("Cancel Shipping Label")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Shipping Label';
                    Tooltip = 'Cancel Shipping Label';
                    Image = CancelFALedgerEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
                    begin
                        SalMgt_LC.DeleteShipment_Package(Rec); // ... BEDAV BSF 31.03.16 ...
                    end;
                }
                action("Update Tracking Status")
                {
                    ApplicationArea = All;
                    Caption = 'Update Tracking Status';
                    Tooltip = 'Update Tracking Status';
                    Image = ItemTracking;

                    trigger OnAction()
                    var
                        ShipAgLabelMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
                    begin
                        ShipAgLabelMgt_LC.TrackParcel_Package(Rec); // ... beterna bsf 24.10.2018 ...
                    end;
                }
                action("Show Tracking Status")
                {
                    ApplicationArea = All;
                    Caption = 'Show Tracking Status';
                    Tooltip = 'Show Tracking Status';
                    Image = ItemTracking;
                    RunObject = Page "Shipping Agent Tacking Nos.";
                    RunPageLink = "Tracking-ID" = FIELD("Tracking ID"),
                                  "Source Document" = CONST(Package),
                                  "Source No." = FIELD("No.");
                    RunPageView = SORTING("Tracking-ID", "Source No.", "Shipping Agent Code", "Source Document");
                }
            }
        }
    }
}

