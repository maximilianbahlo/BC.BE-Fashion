/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232567 "BET FN Package Archive"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Package Archive';
    Editable = false;
    PageType = ListPlus;
    SourceTable = "BET FN Package Header Archive";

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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Shipment No."; "Shipment No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Status; Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                        Editable = false;
                    }
                    field("Shipping Unit"; "Shipping Unit")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipping Unit.';
                    }
                    field(Weight; Weight)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Weight.';
                        Editable = false;
                    }
                    field("Tracking ID"; "Tracking ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Tracking ID.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Manual Package"; "Manual Package")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the package was manually created.';
                    }
                }
                group(Control5079246)
                {
                    ShowCaption = false;
                    field("Package was weighted"; "Package was weighted")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Package was weighed.';
                        Editable = false;
                    }
                    field("Label Printed"; "Label Printed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the shipping label was printed.';
                        Editable = false;
                    }
                    field("Label Printed at Date"; "Label Printed at Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the printing date of the shipping label.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Label Printed from User"; "Label Printed from User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the user that has printed the shipping label.';
                        Editable = false;
                        Importance = Additional;
                    }
                }
                group(Control5079231)
                {
                    ShowCaption = false;
                    field("Created Date"; "Created Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creation date.';
                    }
                    field("Created Time"; "Created Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                    }
                    field("Created by user"; "Created by user")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creating user.';
                    }
                    field("Archived from user"; "Archived from user")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the archiving user.';
                    }
                    field("Archived at Date"; "Archived at Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Date.';
                    }
                    field("Archived at Time"; "Archived at Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Time.';
                    }
                }
            }
            group("1 Step Multipicking")
            {
                Caption = '1 Step Multipicking';
                field("1 Step Multip. Colour assigned"; "1 Step Multip. Colour assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "1 Step Multip. Colour assigned".';
                    Editable = false;
                }
                field("1 Step Multip. Colour Picture"; "1 Step Multip. Colour Picture")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "1 Step Multip. Colour Picture".';
                    ColumnSpan = 1;
                    Editable = false;
                    RowSpan = 1;
                }
            }
            part(Control5079213; "BET FN Package Lines Arch Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Shipmentaddress)
            {
                Caption = 'Shipmentaddress';
                field("Ship. Consolidation No."; "Ship. Consolidation No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Consolidation No.';
                    Editable = false;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to Name 2"; "Ship-to Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name 2.';
                    Editable = false;
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                    Editable = false;
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                    Editable = false;
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                    Editable = false;
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                    Editable = false;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Ship-to County"; "Ship-to County")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to County.';
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                    Editable = false;
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                    Editable = false;
                }
                field("Shipping Agent Service Descr."; "Shipping Agent Service Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Description';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Posted Whs. Shipment';
                    Tooltip = 'Posted Whs. Shipment';
                    Image = PostedShipment;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    RunObject = Page "Posted Whse. Shipment";
                    RunPageLink = "Whse. Shipment No." = FIELD("Shipment No.");
                    RunPageView = SORTING("Whse. Shipment No.");
                }
            }
            group("&Print")
            {
                Caption = '&Print';
                action("Print Shipping Label again")
                {
                    Caption = 'Print Shipping Label again';
                    ToolTip = 'Print Shipping Label again';
                    Image = BarCode;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                    begin
                        SalMgt_LC.GetLabel_PackageArchive(Rec, true);
                    end;
                }
            }
        }
    }
}

