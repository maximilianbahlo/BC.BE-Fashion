/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
page 5232683 "BET FN Package Scan Sub"
{
    Caption = 'Packages';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Package Scan Line";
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
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ObsoleteTag = '23.3';
                    ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
                    ObsoleteState = Pending;
                    Visible = false;
                }
                field("Tracking ID No."; Rec."Tracking ID No.")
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

    var
        ShowExternalDocNo: Boolean;
        ShowPackageInfo: Boolean;

    procedure SetVisibility(HeaderDocumentType: Enum "BET FN Package Scan Type")
    begin
        ShowPackageInfo := HeaderDocumentType in ["BET FN Package Scan Type"::Receive, "BET FN Package Scan Type"::Claim];
        ShowExternalDocNo := HeaderDocumentType = "BET FN Package Scan Type"::"In-house Collect";
    end;
}
