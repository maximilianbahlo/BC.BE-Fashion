page 5232550 Package
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Package';
    PageType = ListPlus;
    SourceTable = "Package Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Shipment No."; "Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment No.';
                    Importance = Promoted;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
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
                    Editable = true;
                }
                field("Shipping Unit"; "Shipping Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Unit.';
                }
                field("Tracking ID"; "Tracking ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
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
                field("Manual Package"; "Manual Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the package was created manually.';
                    Editable = false;
                }
                field("Package was weighted"; "Package was weighted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the package was weighed.';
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
                }
                field("Label Printed from User"; "Label Printed from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has printed the shipping label.';
                    Editable = false;
                    Importance = Additional;
                }
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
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
            part(Control5079223; "Package Lines Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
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
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Editable = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Editable = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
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
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("P&ackage")
            {
                Caption = 'P&ackage';
                action("Warehouse Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipment';
                    Tooltip = 'Warehouse Shipment';
                    Image = Shipment;
                    RunObject = Page "Warehouse Shipment";
                    RunPageLink = "No." = FIELD("Shipment No.");
                }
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
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Delete empty package")
                {
                    ApplicationArea = All;
                    Caption = 'Delete empty package';
                    Tooltip = 'Delete empty package';
                    Image = Delete;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        DeleteEmptyPackage(Rec, true);
                    end;
                }
                action("Delete manual package")
                {
                    ApplicationArea = All;
                    Caption = 'Delete manual package';
                    Tooltip = 'Delete manual package';
                    Image = Delete;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        DeleteManualPackage(Rec, true);
                    end;
                }
            }
            group("&Print")
            {
                Caption = '&Print';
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
                action(Packagecontenlist)
                {
                    ApplicationArea = All;
                    Caption = 'Packagecontenlist';
                    Tooltip = 'Packagecontenlist';
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PackageHeader_LT: Record "Package Header";
                        PackageContentlist_LR: Report "Package Contentlist";
                    begin
                        PackageHeader_LT.Reset();
                        PackageHeader_LT.SetRange("No.", "No.");

                        Clear(PackageContentlist_LR);
                        PackageContentlist_LR.SetTableView(PackageHeader_LT);
                        PackageContentlist_LR.RunModal();
                    end;
                }
                action(Action5079248)
                {
                    ApplicationArea = All;
                    Caption = 'Print Shipping Label again';
                    Tooltip = 'Print Shipping Label again';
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
            }
        }
    }
}

