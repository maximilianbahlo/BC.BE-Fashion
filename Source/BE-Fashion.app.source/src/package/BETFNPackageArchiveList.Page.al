/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232569 "BET FN Package Archive List"
{
    ApplicationArea = All;
    Caption = 'Package Archives';
    CardPageId = "BET FN Package Archive";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Header Archive";
    UsageCategory = History;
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
                field("Posted Ship. No."; Rec."Posted Ship. No.")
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
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ObsoleteTag = '23.3';
                    ObsoleteReason = '#32217 Pending - field too short for most tracking numbers';
                    ObsoleteState = Pending;
                    Visible = false;
                }
                field("Tracking ID No."; Rec."Tracking ID No.")
                {
                }
                field("Manual Package"; Rec."Manual Package")
                {
                }
                field("Package was weighted"; Rec."Package was weighted")
                {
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
                }
                field("Label Printed from User"; Rec."Label Printed from User")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Ship. Consolidation No."; Rec."Ship. Consolidation No.")
                {
                    Editable = false;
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
                field("Package Received Date"; Rec."Package Received Date")
                {
                }
                field("Package Claimed Date"; Rec."Package Claimed Date")
                {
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
    }
}

