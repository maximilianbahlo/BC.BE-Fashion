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
                        ToolTip = 'Specifies the No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Shipment No."; Rec."Shipment No.")
                    {
                        ToolTip = 'Specifies the Shipment No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Status; Rec.Status)
                    {
                        ToolTip = 'Specifies the Status.';
                        Editable = false;
                    }
                    field("Shipping Unit"; Rec."Shipping Unit")
                    {
                        ToolTip = 'Specifies the Shipping Unit.';
                    }
                    field(Weight; Rec.Weight)
                    {
                        ToolTip = 'Specifies the Weight.';
                        Editable = false;
                    }
                    field("Tracking ID"; Rec."Tracking ID")
                    {
                        ToolTip = 'Specifies the Tracking ID.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Manual Package"; Rec."Manual Package")
                    {
                        ToolTip = 'Specifies if the package was manually created.';
                    }
                }
                group(Control5079246)
                {
                    ShowCaption = false;
                    field("Package was weighted"; Rec."Package was weighted")
                    {
                        ToolTip = 'Specifies if the Package was weighed.';
                        Editable = false;
                    }
                    field("Label Printed"; Rec."Label Printed")
                    {
                        ToolTip = 'Specifies if the shipping label was printed.';
                        Editable = false;
                    }
                    field("Label Printed at Date"; Rec."Label Printed at Date")
                    {
                        ToolTip = 'Specifies the printing date of the shipping label.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Label Printed from User"; Rec."Label Printed from User")
                    {
                        ToolTip = 'Specifies the user that has printed the shipping label.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Package Received"; Rec."Package Received")
                    {
                        ToolTip = 'Specifies if the package was received.';
                        Editable = false;
                    }
                    field("Package Received Date"; Rec."Package Received Date")
                    {
                        ToolTip = 'Specifies the date the package was received.';
                        Editable = false;
                    }
                    field("Package Claimed"; Rec."Package Claimed")
                    {
                        ToolTip = 'Specifies if the package was claimed.';
                        Editable = false;
                    }
                    field("Package Claimed Date"; Rec."Package Claimed Date")
                    {
                        ToolTip = 'Specifies the date the package was claimed.';
                        Editable = false;
                    }
                }
                group(Control5079231)
                {
                    ShowCaption = false;
                    field("Created Date"; Rec."Created Date")
                    {
                        ToolTip = 'Specifies the creation date.';
                        Editable = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created Time"; Rec."Created Time")
                    {
                        ToolTip = 'Specifies the Creation Time.';
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created by user"; Rec."Created by user")
                    {
                        ToolTip = 'Specifies the creating user.';
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Archived from user"; Rec."Archived from user")
                    {
                        ToolTip = 'Specifies the archiving user.';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#28618 Pending removal - field will be removed in the future.';
                        ObsoleteTag = '23.1';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Archived at Date"; Rec."Archived at Date")
                    {
                        ToolTip = 'Specifies the Archive Date.';
                        ObsoleteState = Pending;
                        ObsoleteReason = '#28618 Pending removal - field will be removed in the future.';
                        ObsoleteTag = '23.1';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Archived at Time"; Rec."Archived at Time")
                    {
                        ToolTip = 'Specifies the Archive Time.';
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
                field("1 Step Multip. Colour assigned"; Rec."1 Step Multip. Colour assigned")
                {
                    ToolTip = 'Specifies "1 Step Multip. Colour assigned".';
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field("1 Step Multip. Colour Picture"; Rec."1 Step Multip. Colour Picture")
                {
                    ToolTip = 'Specifies "1 Step Multip. Colour Picture".';
                    ColumnSpan = 1;
                    Editable = false;
                    RowSpan = 1;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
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
                    ToolTip = 'Specifies the Shipping Consolidation No.';
                    Editable = false;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ToolTip = 'Specifies the Ship-to Name.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ToolTip = 'Specifies the Ship-to Name 2.';
                    Editable = false;
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ToolTip = 'Specifies the Ship-to Address.';
                    Editable = false;
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ToolTip = 'Specifies the Ship-to Address 2.';
                    Editable = false;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ToolTip = 'Specifies the Ship-to Contact.';
                    Editable = false;
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ToolTip = 'Specifies the Ship-to Post Code.';
                    Editable = false;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ToolTip = 'Specifies the Ship-to City.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ToolTip = 'Specifies the Ship-to County.';
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ToolTip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code.';
                    Editable = false;
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ToolTip = 'Specifies the Shipping Agent Name.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                    Editable = false;
                }
                field("Shipping Agent Service Descr."; Rec."Shipping Agent Service Descr.")
                {
                    ToolTip = 'Specifies the Shipping Agent Service Description';
                }
            }
            group("Receiving Address")
            {
                Caption = 'Receiving Address';

                field("BET FN Receiving Location Code"; Rec."BET FN Receiving Location Code")
                {
                    ToolTip = 'Specifies the Receiving Location Code.';
                    Editable = false;
                }
                field("BET FN Receiving Name"; Rec."BET FN Receiving Name")
                {
                    ToolTip = 'Specifies the Receiving Name.';
                    Editable = false;
                }
                field("BET FN Receiving Name 2"; Rec."BET FN Receiving Name 2")
                {
                    ToolTip = 'Specifies the Receiving Name 2.';
                    Editable = false;
                }
                field("BET FN Receiving Address"; Rec."BET FN Receiving Address")
                {
                    ToolTip = 'Specifies the Receiving Address.';
                    Editable = false;
                }
                field("BET FN Receiving Address 2"; Rec."BET FN Receiving Address 2")
                {
                    ToolTip = 'Specifies the Receiving Address 2.';
                    Editable = false;
                }
                field("BET FN Receiving City"; Rec."BET FN Receiving City")
                {
                    ToolTip = 'Specifies the Receiving City.';
                    Editable = false;
                }
                field("BET FN Receiving County"; Rec."BET FN Receiving County")
                {
                    ToolTip = 'Specifies the Receiving County.';
                    Editable = false;
                }
                field("BET FN Receiving Post Code"; Rec."BET FN Receiving Post Code")
                {
                    ToolTip = 'Specifies the Receiving Post Code.';
                    Editable = false;
                }
                field("BET FN Receiving Country/Region Code"; Rec."BET FN Rec. Country/Region")
                {
                    ToolTip = 'Specifies the Receiving Country/Region.';
                    Editable = false;
                }
                field("BET FN Receiving Contact"; Rec."BET FN Receiving Contact")
                {
                    ToolTip = 'Specifies the Receiving Contact.';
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

