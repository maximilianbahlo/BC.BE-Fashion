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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079230)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Shipment No."; Rec."Shipment No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Status; Rec.Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                        Editable = false;
                    }
                    field("Shipping Unit"; Rec."Shipping Unit")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipping Unit.';
                    }
                    field(Weight; Rec.Weight)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Weight.';
                        Editable = false;
                    }
                    field("Tracking ID"; Rec."Tracking ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Tracking ID.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Manual Package"; Rec."Manual Package")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the package was manually created.';
                    }
                }
                group(Control5079246)
                {
                    ShowCaption = false;
                    field("Package was weighted"; Rec."Package was weighted")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Package was weighed.';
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
                group(Control5079231)
                {
                    ShowCaption = false;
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
                    field("Archived from user"; Rec."Archived from user")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the archiving user.';
                    }
                    field("Archived at Date"; Rec."Archived at Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Date.';
                    }
                    field("Archived at Time"; Rec."Archived at Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Time.';
                    }
                }
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Colour assigned"; Rec."1 Step Multip. Colour assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "1 Step Multip. Colour assigned".';
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field("1 Step Multip. Colour Picture"; Rec."1 Step Multip. Colour Picture")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "1 Step Multip. Colour Picture".';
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
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship. Consolidation No."; Rec."Ship. Consolidation No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Consolidation No.';
                    Editable = false;
                }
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
        area(Processing)
        {
            group(PackageScan)
            {
                Caption = 'Package Scan';
                action("Send Package received mail")
                {
                    ApplicationArea = All;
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

        area(navigation)
        {
            group(Package)
            {
                Caption = 'Package';
                action("Posted Whs. Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whs. Shipment';
                    Tooltip = 'Posted Whs. Shipment';
                    Image = PostedShipment;
                    RunObject = Page "Posted Whse. Shipment";
                    RunPageLink = "Whse. Shipment No." = FIELD("Shipment No.");
                    RunPageView = SORTING("Whse. Shipment No.");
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
                    ApplicationArea = All;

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
                    ApplicationArea = All;
                    Caption = 'Package Content List';
                    Tooltip = 'Package Content List';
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

