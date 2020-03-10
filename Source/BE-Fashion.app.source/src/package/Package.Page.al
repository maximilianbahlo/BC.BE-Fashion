page 5232550 Package
{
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
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Shipment No."; "Shipment No.")
                {
                    Importance = Promoted;
                }
                field(Status; Status)
                {
                }
                field(Weight; Weight)
                {
                }
                field(Volume; Volume)
                {
                    Editable = true;
                }
                field("Shipping Unit"; "Shipping Unit")
                {
                }
                field("Tracking ID"; "Tracking ID")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
                field("Created by user"; "Created by user")
                {
                }
                field("Manual Package"; "Manual Package")
                {
                    Editable = false;
                }
                field("Package was weighted"; "Package was weighted")
                {
                    Editable = false;
                }
                field("Label Printed"; "Label Printed")
                {
                    Editable = false;
                }
                field("Label Printed at Date"; "Label Printed at Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Label Printed from User"; "Label Printed from User")
                {
                    Editable = false;
                    Importance = Additional;
                }
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Colour assigned"; "1 Step Multip. Colour assigned")
                {
                }
                field("1 Step Multip. Colour Picture"; "1 Step Multip. Colour Picture")
                {
                    ColumnSpan = 1;
                    RowSpan = 1;
                }
            }
            part(Control5079223; "Package Lines Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship. Consolidation No."; "Ship. Consolidation No.")
                {
                    Editable = false;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    Editable = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    Editable = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    Editable = false;
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    Editable = false;
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    Editable = false;
                }
                field("Shipping Agent Service Descr."; "Shipping Agent Service Descr.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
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
                    Caption = 'Warehouse Shipment';
                    Image = Shipment;
                    RunObject = Page "Warehouse Shipment";
                    RunPageLink = "No." = FIELD("Shipment No.");
                }
                action(ExtDocs)
                {
                    Caption = '&External Documents';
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
                    Caption = 'Delete empty package';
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
                    Caption = 'Delete manual package';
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
                    Caption = 'Create Shipping Label';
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
                    Caption = 'Packagecontenlist';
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
                    Caption = 'Create Shipping Label';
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
                    Caption = 'Cancel Shipping Label';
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

