page 5232567 "Package Archive"
{
    Caption = 'Package Archive';
    Editable = false;
    PageType = ListPlus;
    SourceTable = "Package Header Archive";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079230)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Shipment No."; "Shipment No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Status; Status)
                    {
                        Editable = false;
                    }
                    field("Shipping Unit"; "Shipping Unit")
                    {
                    }
                    field(Weight; Weight)
                    {
                        Editable = false;
                    }
                    field("Tracking ID"; "Tracking ID")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Manual Package"; "Manual Package")
                    {
                    }
                }
                group(Control5079246)
                {
                    ShowCaption = false;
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
                }
                group(Control5079231)
                {
                    ShowCaption = false;
                    field("Created Date"; "Created Date")
                    {
                    }
                    field("Created Time"; "Created Time")
                    {
                    }
                    field("Created by user"; "Created by user")
                    {
                    }
                    field("Archived from user"; "Archived from user")
                    {
                    }
                    field("Archived at Date"; "Archived at Date")
                    {
                    }
                    field("Archived at Time"; "Archived at Time")
                    {
                    }
                }
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Colour assigned"; "1 Step Multip. Colour assigned")
                {
                    Editable = false;
                }
                field("1 Step Multip. Colour Picture"; "1 Step Multip. Colour Picture")
                {
                    ColumnSpan = 1;
                    Editable = false;
                    RowSpan = 1;
                }
            }
            part(Control5079213; "Package Lines Archive Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship. Consolidation No."; "Ship. Consolidation No.")
                {
                    Editable = false;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    Editable = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    Editable = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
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
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Package)
            {
                Caption = 'Package';
                action("Posted Whs. Shipment")
                {
                    Caption = 'Posted Whs. Shipment';
                    Image = PostedShipment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Posted Whse. Shipment";
                    RunPageLink = "Whse. Shipment No." = FIELD("Shipment No.");
                    RunPageView = SORTING("Whse. Shipment No.");
                }
            }
        }
    }
}

