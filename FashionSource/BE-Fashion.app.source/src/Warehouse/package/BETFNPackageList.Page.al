/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232552 "BET FN Package List"
{
    AccessByPermission = tabledata "BET FN Package Header" = r;
    ApplicationArea = All;
    Caption = 'Packages';
    CardPageId = "BET FN Package";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Header";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Shipping Unit"; Rec."Shipping Unit")
                {
                }
                field(Weight; Rec.Weight)
                {
                }
                field(Volume; Rec.Volume)
                {
                }
                field("Manual Package"; Rec."Manual Package")
                {
                    ToolTip = 'Specifies if the package was manually created.';
                    Editable = false;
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
                    Editable = false;
                }
                field("Label Printed at Date"; Rec."Label Printed at Date")
                {
                    Editable = false;
                    Importance = Additional;
                    Visible = false;
                }
                field("Label Printed from User"; Rec."Label Printed from User")
                {
                    Editable = false;
                    Importance = Additional;
                    Visible = false;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    Visible = false;
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    Visible = false;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    Visible = false;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    Visible = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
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
                        // [fashion-documents]
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
                    ObsoleteTag = '28.4';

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

#pragma warning disable AL0432
                actionref("Create Shipping Label_Promoted"; "Create Shipping Label")
                {
                }
#pragma warning restore AL0432
                actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

