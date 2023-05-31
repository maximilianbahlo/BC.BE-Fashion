/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232550 "BET FN Package"
{
    UsageCategory = None;
    Caption = 'Package';
    PageType = ListPlus;
    SourceTable = "BET FN Package Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment No.';
                    Importance = Promoted;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field(Volume; Rec.Volume)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Volume.';
                    Editable = true;
                }
                field("Shipping Unit"; Rec."Shipping Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Unit.';
                }
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("Created by user"; Rec."Created by user")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Manual Package"; Rec."Manual Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the package was created manually.';
                    Editable = false;
                }
                field("Package was weighted"; Rec."Package was weighted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the package was weighed.';
                    Editable = false;
                }
                field("Label Printed"; Rec."Label Printed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the shipping label was printed.';
                    Editable = false;
                }
                field("Label Printed at Date"; Rec."Label Printed at Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the printing date of the shipping label.';
                    Editable = false;
                    Importance = Additional;
                }
                field("Label Printed from User"; Rec."Label Printed from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has printed the shipping label.';
                    Editable = false;
                    Importance = Additional;
                }
                field("Package Received"; Rec."Package Received")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the package was received.';
                    Editable = false;
                }
                field("Package Received Date"; Rec."Package Received Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the package was received.';
                    Editable = false;
                }
                field("Package Claimed"; Rec."Package Claimed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the package was claimed.';
                    Editable = false;
                }
                field("Package Claimed Date"; Rec."Package Claimed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the package was claimed.';
                    Editable = false;
                }
            }
            part(Control5079223; "BET FN Package Lines Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Editable = false;
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                    Editable = false;
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Editable = false;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Editable = false;
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                    Editable = false;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                    Editable = false;
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                    Editable = false;
                }
                field("Shipping Agent Service Descr."; Rec."Shipping Agent Service Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Description';
                }
            }
            group("Receiving Address")
            {
                Caption = 'Receiving Address';

                field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Location Code.';
                    Editable = false;
                }
                field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Name.';
                    Editable = false;
                }
                field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Name 2.';
                    Editable = false;
                }
                field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Address.';
                    Editable = false;
                }
                field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Address 2.';
                    Editable = false;
                }
                field("BET FN Receiving City"; Rec."BET FN Receiving City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving City.';
                    Editable = false;
                }
                field("BET FN Receiving County"; Rec."BET FN Receiving County")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving County.';
                    Editable = false;
                }
                field("BET FN Receiving Post Code"; Rec."BET FN Receiving Post Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Post Code.';
                    Editable = false;
                }
                field("BET FN Receiving Country/Region Code"; Rec."BET FN Rec. Country/Region")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Country/Region.';
                    Editable = false;
                }
                field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receiving Contact.';
                    Editable = false;
                }
            }
            group(Container)
            {
                Caption = 'Container No.';
                field("Is Picking Container"; Rec."Is Picking Container")
                {
                    Editable = false;
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the package is a picking container.';
                }
                field("Warehouse Activity No."; Rec."Warehouse Activity No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Activity No.';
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
                Caption = 'Package';
                action("Warehouse Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Warehouse Shipment';
                    Tooltip = 'Warehouse Shipment';
                    Image = Shipment;
                    RunObject = Page "Warehouse Shipment";
                    RunPageLink = "No." = FIELD("Shipment No.");
                }
                action(BETFNExtDocs)
                {
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    ToolTip = 'External Documents';
                    Image = Approve;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        // [fashion-documents] ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                        // ...[fashion-documents]
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Delete empty package")
                {
                    ApplicationArea = All;
                    Caption = 'Delete empty package';
                    Tooltip = 'Delete empty package';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        Rec.DeleteEmptyPackage(Rec, true);
                    end;
                }
                action("Delete manual package")
                {
                    ApplicationArea = All;
                    Caption = 'Delete manual package';
                    Tooltip = 'Delete manual package';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        Rec.DeleteManualPackage(Rec, true);
                    end;
                }
            }
            group("&Print")
            {
                Caption = 'Print';
                action("Create Shipping Label")
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = PrintCover;

                    trigger OnAction()
                    begin
                        //Versandaukfleber (UPS etc.)
                        Rec.PrintShippingAgentLabel(Rec, true);
                    end;
                }
                action(Packagecontenlist)
                {
                    ApplicationArea = All;
                    Caption = 'Package Content List';
                    Tooltip = 'Package Content List';
                    Image = PrintDocument;

                    trigger OnAction()
                    var
                        PackageHeader_LT: Record "BET FN Package Header";
                        PackageContentlist_LR: Report "BET FN Package Content List";
                        IsHandled: boolean;
                    begin
                        PackageHeader_LT.Reset();
                        PackageHeader_LT.SetRange("No.", Rec."No.");

                        Clear(PackageContentlist_LR);

                        IsHandled := false;
                        OnBeforePrintPackageContenlist(PackageHeader_LT, IsHandled);
                        if IsHandled then
                            exit;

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
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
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
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                    begin
                        SalMgt_LC.DeleteShipment_Package(Rec); // ... BEDAV BSF 31.03.16 ...
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Delete empty package_Promoted"; "Delete empty package")
                {
                }
                actionref("Delete manual package_Promoted"; "Delete manual package")
                {
                }
                actionref("Create Shipping Label_Promoted"; "Create Shipping Label")
                {
                }
                actionref(Packagecontenlist_Promoted; Packagecontenlist)
                {
                }
                actionref(Action5079248_Promoted; Action5079248)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';
                }
                actionref("Cancel Shipping Label_Promoted"; "Cancel Shipping Label")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';
                }
                actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
                {
                }
            }
        }
    }
    
    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintPackageContenlist(var BETFNPackageHeader: Record "BET FN Package Header"; var IsHandled: Boolean)
    begin
    end;
}

