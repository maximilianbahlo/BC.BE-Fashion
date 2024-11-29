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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    Importance = Promoted;
                }
                field(Status; Rec.Status)
                {
                }
                field(Weight; Rec.Weight)
                {
                }
                field(Volume; Rec.Volume)
                {
                    Editable = true;
                }
                field("Shipping Unit"; Rec."Shipping Unit")
                {
                }
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ObsoleteTag = '23.3';
                    ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
                    ObsoleteState = Pending;
                    Visible = false;
                }
                field("Tracking ID No."; Rec."Tracking ID No.")
                {
                }
                field("Created Date"; Rec."Created Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created Time"; Rec."Created Time")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by user"; Rec."Created by user")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Manual Package"; Rec."Manual Package")
                {
                    Editable = false;
                }
                field("Package was weighted"; Rec."Package was weighted")
                {
                    Editable = false;
                }
                field("Label Printed"; Rec."Label Printed")
                {
                    Editable = false;
                }
                field("Label Printed at Date"; Rec."Label Printed at Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Label Printed from User"; Rec."Label Printed from User")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Package Received"; Rec."Package Received")
                {
                    Editable = false;
                }
                field("Package Received Date"; Rec."Package Received Date")
                {
                    Editable = false;
                }
                field("Package Claimed"; Rec."Package Claimed")
                {
                    Editable = false;
                }
                field("Package Claimed Date"; Rec."Package Claimed Date")
                {
                    Editable = false;
                }
            }
            part(Control5079223; "BET FN Package Lines Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    Editable = false;
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    Editable = false;
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    Editable = false;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    Editable = false;
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    Editable = false;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    Editable = false;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    Editable = false;
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    Editable = false;
                }
                field("Shipping Agent Service Descr."; Rec."Shipping Agent Service Descr.")
                {
                }
            }
            group("Receiving Address")
            {
                Caption = 'Receiving Address';

                field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                {
                    Editable = false;
                }
                field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                {
                    Editable = false;
                }
                field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                {
                    Editable = false;
                }
                field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                {
                    Editable = false;
                }
                field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                {
                    Editable = false;
                }
                field("BET FN Receiving City"; Rec."BET FN Receiving City")
                {
                    Editable = false;
                }
                field("BET FN Receiving County"; Rec."BET FN Receiving County")
                {
                    Editable = false;
                }
                field("BET FN Receiving Post Code"; Rec."BET FN Receiving Post Code")
                {
                    Editable = false;
                }
                field("BET FN Receiving Country/Region Code"; Rec."BET FN Rec. Country/Region")
                {
                    Editable = false;
                }
                field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                {
                    Editable = false;
                }
            }
            group(Container)
            {
                Caption = 'Container No.';
                field("Is Picking Container"; Rec."Is Picking Container")
                {
                    Editable = false;
                }
                field("Warehouse Activity No."; Rec."Warehouse Activity No.")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            group("P&ackage")
            {
                Caption = 'Package';
                action("Warehouse Shipment")
                {
                    Caption = 'Warehouse Shipment';
                    ToolTip = 'Warehouse Shipment';
                    Image = Shipment;
                    RunObject = page "Warehouse Shipment";
                    RunPageLink = "No." = field("Shipment No.");
                }
                action(BETFNExtDocs)
                {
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Delete empty package")
                {
                    Caption = 'Delete empty package';
                    ToolTip = 'Delete empty package';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        Rec.DeleteEmptyPackage(Rec, true);
                    end;
                }
                action("Delete manual package")
                {
                    Caption = 'Delete manual package';
                    ToolTip = 'Delete manual package';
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
                    Caption = 'Create Shipping Label';
                    ToolTip = 'Create Shipping Label';
                    Image = PrintCover;

                    trigger OnAction()
                    begin
                        //Versandaukfleber (UPS etc.)
                        Rec.PrintShippingAgentLabel(Rec, true);
                    end;
                }
                action(Packagecontenlist)
                {
                    Caption = 'Package Content List';
                    ToolTip = 'Package Content List';
                    Image = PrintDocument;

                    trigger OnAction()
                    var
                        PackageHeader_LT: Record "BET FN Package Header";
                        PackageContentlist_LR: Report "BET FN Package Content List";
                        IsHandled: Boolean;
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

