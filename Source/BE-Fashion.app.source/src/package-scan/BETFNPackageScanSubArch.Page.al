/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
page 5232685 "BET FN Package Scan Sub Arch"
{
    Caption = 'Packages';
    PageType = ListPart;
    SourceTable = "BET FN Package Scan Line Arch";
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Package No."; Rec."Package No.")
                {
                    ToolTip = 'Specifies the Package No.';
                    ApplicationArea = All;
                    Visible = ShowPackageInfo;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the External Document No.';
                    Visible = ShowExternalDocNo;
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    ToolTip = 'Specifies the Warehouse Shipment No.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    ApplicationArea = All;
                }
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ToolTip = 'Specifies the Tracking ID.';
                    ApplicationArea = All;
                    Visible = ShowPackageInfo;
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the Package Weight.';
                    ApplicationArea = All;
                    Visible = ShowPackageInfo;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to name.';
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to name 2.';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to address.';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to address 2.';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ship-to city.';
                }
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
                Image = Line;
                action(NavigatePostedInvoice)
                {
                    ApplicationArea = All;
                    Caption = 'Posted Invoice';
                    Image = RelatedInformation;
                    ToolTip = 'Opens the card page of the posted sales invoice for the selected line.';
                    Visible = (Rec."Document Type" = Rec."Document Type"::"In-house Collect");

                    trigger OnAction()
                    var
                        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                    begin
                        BETFNPackageScanMgt.NavigatePostedInvoice(Rec);
                    end;
                }
            }
        }
    }

    var
        ShowPackageInfo: Boolean;
        ShowExternalDocNo: Boolean;

    procedure SetVisibility(HeaderDocumentType: Enum "BET FN Package Scan Type")
    begin
        ShowPackageInfo := HeaderDocumentType in ["BET FN Package Scan Type"::Receive, "BET FN Package Scan Type"::Claim];
        ShowExternalDocNo := HeaderDocumentType = "BET FN Package Scan Type"::"In-house Collect";
    end;
}
