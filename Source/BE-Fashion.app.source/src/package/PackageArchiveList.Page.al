page 5232569 "Package Archive List"
{
    Caption = 'Package Archive List';
    CardPageID = "Package Archive";
    Editable = false;
    PageType = List;
    SourceTable = "Package Header Archive";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Shipment No."; "Shipment No.")
                {
                }
                field("Posted Ship. No."; "Posted Ship. No.")
                {
                }
                field(Status; Status)
                {
                }
                field("Shipping Unit"; "Shipping Unit")
                {
                }
                field(Weight; Weight)
                {
                }
                field("Tracking ID"; "Tracking ID")
                {
                }
                field("Manual Package"; "Manual Package")
                {
                }
                field("Package was weighted"; "Package was weighted")
                {
                    Editable = false;
                }
                field("Label Printed"; "Label Printed")
                {
                    Editable = false;
                }
                field("Label Printed at Date"; "Label Printed at Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Label Printed from User"; "Label Printed from User")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Ship. Consolidation No."; "Ship. Consolidation No.")
                {
                    Editable = false;
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    Editable = false;
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    Editable = false;
                }
                field("Shipping Agent Service Descr."; "Shipping Agent Service Descr.")
                {
                }
                field("1 Step Multip. Colour assigned"; "1 Step Multip. Colour assigned")
                {
                }
                field("1 Step Multip. Colour Picture"; "1 Step Multip. Colour Picture")
                {
                    ColumnSpan = 1;
                    RowSpan = 1;
                }
            }
        }
        area(factboxes)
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

