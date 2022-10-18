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
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Package weight.';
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
}
