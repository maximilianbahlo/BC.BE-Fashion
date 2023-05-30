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

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Package No."; Rec."Package No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Package No.';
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Warehouse Shipment No.';
                }
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Tracking ID.';
                    Visible = ShowPackageInfo;
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Package weight.';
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

    var
        ShowPackageInfo: Boolean;
        ShowExternalDocNo: Boolean;

    procedure SetVisibility(HeaderDocumentType: Enum "BET FN Package Scan Type")
    begin
        ShowPackageInfo := HeaderDocumentType in ["BET FN Package Scan Type"::Receive, "BET FN Package Scan Type"::Claim];
        ShowExternalDocNo := HeaderDocumentType = "BET FN Package Scan Type"::"In-house Collect";
    end;
}
