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

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Package No."; Rec."Package No.")
                {
                    ToolTip = 'Specifies the Package No.';
                    Visible = ShowPackageInfo;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ToolTip = 'Specifies the External Document No.';
                    Visible = ShowExternalDocNo;
                }
                field("Shipment No."; Rec."Shipment No.")
                {
                    ToolTip = 'Specifies the Warehouse Shipment No.';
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
                    Visible = ShowPackageInfo;
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the Package weight.';
                    Visible = ShowPackageInfo;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ToolTip = 'Specifies the Ship-to name.';
                }
                field("Ship-to Name 2"; Rec."Ship-to Name 2")
                {
                    ToolTip = 'Specifies the Ship-to name 2.';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ToolTip = 'Specifies the Ship-to address.';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ToolTip = 'Specifies the Ship-to address 2.';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ToolTip = 'Specifies the Ship-to city.';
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
