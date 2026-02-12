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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Package No."; Rec."Package No.")
                {
                    Visible = ShowPackageInfo;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    Visible = ShowExternalDocNo;
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Tracking ID"; Rec."Tracking ID")
                {
                    Visible = ShowPackageInfo;
                }
                field(Weight; Rec.Weight)
                {
                    Visible = ShowPackageInfo;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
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
        ShowExternalDocNo: Boolean;
        ShowPackageInfo: Boolean;

    procedure SetVisibility(HeaderDocumentType: Enum "BET FN Package Scan Type")
    begin
        ShowPackageInfo := HeaderDocumentType in ["BET FN Package Scan Type"::Receive, "BET FN Package Scan Type"::Claim];
        ShowExternalDocNo := HeaderDocumentType = "BET FN Package Scan Type"::"In-house Collect";
    end;
}
