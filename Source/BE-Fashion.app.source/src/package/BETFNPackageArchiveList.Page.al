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
                field("Posted Ship. No."; Rec."Posted Ship. No.")
                {
                    ToolTip = 'Specifies the Posted Shipment No.';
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
                field("Tracking ID"; Rec."Tracking ID")
                {
                    ToolTip = 'Specifies the Tracking ID.';
                }
                field("Manual Package"; Rec."Manual Package")
                {
                    ToolTip = 'Specifies if the package was manually created.';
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
                }
                field("Label Printed from User"; Rec."Label Printed from User")
                {
                    ToolTip = 'Specifies the user that has printed the shipping label.';
                    Editable = false;
                    Importance = Additional;
                }
                field("Ship. Consolidation No."; Rec."Ship. Consolidation No.")
                {
                    ToolTip = 'Specifies the Shipping Consolidation No.';
                    Editable = false;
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
                field("1 Step Multip. Colour assigned"; Rec."1 Step Multip. Colour assigned")
                {
                    ToolTip = 'Specifies "1 Step Multip. Colour assigned".';
                    Editable = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                field("1 Step Multip. Colour Picture"; Rec."1 Step Multip. Colour Picture")
                {
                    ToolTip = 'Specifies "1 Step Multip. Colour Picture".';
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
                    ToolTip = 'Specifies the date the package was received.';
                }
                field("Package Claimed Date"; Rec."Package Claimed Date")
                {
                    ToolTip = 'Specifies the date the package was claimed.';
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

