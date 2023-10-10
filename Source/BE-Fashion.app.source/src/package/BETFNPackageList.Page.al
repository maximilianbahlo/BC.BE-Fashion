/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232552 "BET FN Package List"
{
    // BEDAV BSF 31.03.16 - Versandlabel erstellen / löschen

    ApplicationArea = All;
    Caption = 'Packages';
    CardPageID = "BET FN Package";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment No.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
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
                }
                field(Volume; Rec.Volume)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Volume.';
                }
                field("Manual Package"; Rec."Manual Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the package was manually created.';
                    Editable = false;
                }
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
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
                    Visible = false;
                }
                field("Label Printed from User"; Rec."Label Printed from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has printed the shipping label.';
                    Editable = false;
                    Importance = Additional;
                    Visible = false;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Visible = false;
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Visible = false;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Visible = false;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    Visible = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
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
            group("F&unctions")
            {
                Caption = 'Functions';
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
                action(Action5079225)
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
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
                action(Action5079228)
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = BarCode;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                    begin
                        //SalMgt_LC.GetLabel_Package(Rec,true); // ... BEDAV BSF 31.03.16 ...
                        SalMgt_LC.GetLabelFromExternalDocuments_Package(Rec);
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
                action("Update Tracking Status")
                {
                    ApplicationArea = All;
                    Caption = 'Update Tracking Status';
                    Tooltip = 'Update Tracking Status';
                    Image = ItemTracking;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';

                    trigger OnAction()
                    var
                        ShipAgLabelMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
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
                    RunObject = Page "BET FN Shipping Agent Trkg Nos";
                    RunPageLink = "Tracking-ID" = FIELD("Tracking ID"),
                                  "Source Document" = CONST(Package),
                                  "Source No." = FIELD("No.");
                    RunPageView = SORTING("Tracking-ID", "Source No.", "Shipping Agent Code", "Source Document");
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create Shipping Label_Promoted"; "Create Shipping Label")
                {
                }
                actionref(Action5079225_Promoted; Action5079225)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Pending removal';
                    ObsoleteTag = '20.2';
                }
                actionref(Action5079228_Promoted; Action5079228)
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

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

}

