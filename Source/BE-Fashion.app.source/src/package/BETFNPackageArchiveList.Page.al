/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232569 "BET FN Package Archive List"
{
    ApplicationArea = All;
    Caption = 'Package Archives';
    CardPageID = "BET FN Package Archive";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Header Archive";
    UsageCategory = History;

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
                field("Posted Ship. No."; Rec."Posted Ship. No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Shipment No.';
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
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
                field("Manual Package"; Rec."Manual Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the package was manually created.';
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
                }
                field("Label Printed from User"; Rec."Label Printed from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has printed the shipping label.';
                    Editable = false;
                    Importance = Additional;
                }
                field("Ship. Consolidation No."; Rec."Ship. Consolidation No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Consolidation No.';
                    Editable = false;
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
                field("1 Step Multip. Colour assigned"; Rec."1 Step Multip. Colour assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "1 Step Multip. Colour assigned".';
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field("1 Step Multip. Colour Picture"; Rec."1 Step Multip. Colour Picture")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "1 Step Multip. Colour Picture".';
                    ColumnSpan = 1;
                    RowSpan = 1;
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field("Package Received Date"; Rec."Package Received Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the package was received.';
                }
                field("Package Claimed Date"; Rec."Package Claimed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the package was claimed.';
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
    }
}

