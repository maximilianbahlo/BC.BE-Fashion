/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232567 "BET FN Package Archive"
{
    UsageCategory = None;
    Caption = 'Package Archive';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Header Archive";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079230)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Shipment No."; Rec."Shipment No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Status; Rec.Status)
                    {
                        Editable = false;
                    }
                    field("Shipping Unit"; Rec."Shipping Unit")
                    {
                    }
                    field(Weight; Rec.Weight)
                    {
                        Editable = false;
                    }
                    field("Tracking ID"; Rec."Tracking ID")
                    {
                        ObsoleteTag = '23.3';
                        ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
                        ObsoleteState = Pending;
                        Editable = false;
                        Visible = false;
                        Importance = Promoted;
                    }
                    field("Tracking ID No."; Rec."Tracking ID No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Manual Package"; Rec."Manual Package")
                    {
                    }
                }
                group(Control5079246)
                {
                    ShowCaption = false;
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
                group(Control5079231)
                {
                    ShowCaption = false;
                    field("Created Date"; Rec."Created Date")
                    {
                        Editable = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created Time"; Rec."Created Time")
                    {
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created by user"; Rec."Created by user")
                    {
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Archived from user"; Rec."Archived from user")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#28618 Pending removal - field will be removed in the future.';
                        ObsoleteTag = '23.1';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Archived at Date"; Rec."Archived at Date")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#28618 Pending removal - field will be removed in the future.';
                        ObsoleteTag = '23.1';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Archived at Time"; Rec."Archived at Time")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#28618 Pending removal - field will be removed in the future.';
                        ObsoleteTag = '23.1';
                        Enabled = false;
                        Visible = false;
                    }
                }
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                ObsoleteState = Pending;
                ObsoleteReason = 'Actions have been obsoleted';
                ObsoleteTag = '24.0';
            }
            part(Control5079213; "BET FN Package Lines Arch Subp")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship. Consolidation No."; Rec."Ship. Consolidation No.")
                {
                    Editable = false;
                }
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
        area(Processing)
        {
            group(PackageScan)
            {
                Caption = 'Package Scan';
                action("Send Package received mail")
                {
                    Caption = 'Send package received mail';
                    ToolTip = 'Send an e-mail to the consignee of the package after it has been received, to inform them that it can be claimed.';
                    Image = SendMail;

                    trigger OnAction()
                    var
                        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                    begin
                        BETFNPackageScanMgt.SendMailReceiveForPackageArchive(Rec, true);
                    end;
                }
            }
        }

        area(Navigation)
        {
            group(Package)
            {
                Caption = 'Package';
                action("Posted Whs. Shipment")
                {
                    Caption = 'Posted Whs. Shipment';
                    ToolTip = 'Posted Whs. Shipment';
                    Image = PostedShipment;
                    RunObject = page "Posted Whse. Shipment";
                    RunPageLink = "Whse. Shipment No." = field("Shipment No.");
                    RunPageView = sorting("Whse. Shipment No.");
                }
            }
            group("&Print")
            {
                Caption = 'Print';
                action("Print Shipping Label again")
                {
                    Caption = 'Print Shipping Label again';
                    ToolTip = 'Print Shipping Label again';
                    Image = BarCode;

                    trigger OnAction()
                    var
                        BETSALShipLabelPrintMgt: Codeunit "BET SAL Ship. Label Print Mgt.";
                        RecordVariant: Variant;
                    begin
                        RecordVariant := Rec;
                        BETSALShipLabelPrintMgt.PrintShippingLabelFromSourceTable(RecordVariant, true);
                        Rec := RecordVariant;
                    end;
                }
                action("Package Content List")
                {
                    Caption = 'Package Content List';
                    ToolTip = 'Package Content List';
                    Image = PrintDocument;

                    trigger OnAction()
                    var
                        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
                        BETFNPackageArchiveList: Report "BET FN Package Archive List";
                        IsHandled: Boolean;
                    begin
                        BETFNPackageHeaderArchive.Reset();
                        BETFNPackageHeaderArchive.SetRange("No.", Rec."No.");

                        IsHandled := false;
                        OnBeforePrintArchivePkgCntList(BETFNPackageHeaderArchive, IsHandled);
                        if IsHandled then
                            exit;

                        Clear(BETFNPackageArchiveList);
                        BETFNPackageArchiveList.SetTableView(BETFNPackageHeaderArchive);
                        BETFNPackageArchiveList.RunModal();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Print Shipping Label again_Promoted"; "Print Shipping Label again")
                {
                }
                actionref("Send Package received mail_Promoted"; "Send Package received mail")
                {
                }
                actionref("Posted Whs. Shipment_Promoted"; "Posted Whs. Shipment")
                {
                }
                actionref("Package Content List_Promoted"; "Package Content List")
                {
                }
            }
        }
    }
    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintArchivePkgCntList(var BETFNPackageHeaderArchive: Record "BET FN Package Header Archive"; var IsHandled: Boolean)
    begin
    end;
}

