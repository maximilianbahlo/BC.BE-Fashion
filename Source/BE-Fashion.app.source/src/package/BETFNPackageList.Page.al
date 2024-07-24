/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232552 "BET FN Package List"
{
    // BEDAV BSF 31.03.16 - Versandlabel erstellen / löschen

    ApplicationArea = All;
    Caption = 'Packages';
    CardPageId = "BET FN Package";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    ToolTip = 'Specifies the Shipment No.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Shipping Unit"; Rec."Shipping Unit")
                {
                    ToolTip = 'Specifies the Shipping Unit.';
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the Weight.';
                }
                field(Volume; Rec.Volume)
                {
                    ToolTip = 'Specifies the Volume.';
                }
                field("Manual Package"; Rec."Manual Package")
                {
                    ToolTip = 'Specifies if the package was manually created.';
                    Editable = false;
                }
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ObsoleteTag = '23.3';
                    ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
                    ObsoleteState = Pending;
                    ToolTip = 'Specifies the Tracking ID No.';
                    Visible = false;
                }
                field("Tracking ID No."; Rec."Tracking ID No.")
                {
                    ToolTip = 'Specifies the Tracking ID No.';
                }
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
                    Visible = false;
                }
                field("Label Printed from User"; Rec."Label Printed from User")
                {
                    ToolTip = 'Specifies the user that has printed the shipping label.';
                    Editable = false;
                    Importance = Additional;
                    Visible = false;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ToolTip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ToolTip = 'Specifies the Ship-to Name 2.';
                    Visible = false;
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ToolTip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ToolTip = 'Specifies the Ship-to Address 2.';
                    Visible = false;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ToolTip = 'Specifies the Ship-to Contact.';
                    Visible = false;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ToolTip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ToolTip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ToolTip = 'Specifies the Ship-to County.';
                    Visible = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ToolTip = 'Specifies the Ship-to Country/Region Code.';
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
                field("Is Picking Container"; Rec."Is Picking Container")
                {
                    Editable = false;
                    ToolTip = 'Specifies if the package is a picking container.';

                }
                field("Warehouse Activity No."; Rec."Warehouse Activity No.")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Warehouse Activity No.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Line)
            {
                Caption = 'Line';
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
            group("F&unctions")
            {
                Caption = 'Functions';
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

