page 5594078 "BET FN Whse. Cockpit Freight"
{
    Caption = 'Freight Documents';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Freight Document Header";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field(Control5079219; Rec.GetFilters)
            {
                CaptionClass = Format(Rec.GetFilters);
                Editable = false;
                ShowCaption = false;
                Style = Unfavorable;
                StyleExpr = true;
                ToolTip = 'Specifies the Filters.';
            }
            repeater(Group)
            {
                FreezeColumn = Description;
                field(No; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(ShippingAgentName; Rec."Shipping Agent Name")
                {
                }
                field(ShippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                }
                field(ShipmentDateFilter; Rec."Shipment Date Filter")
                {
                }
                field(TotalWeight; Rec."Total Weight")
                {
                }
                field(TotalQuantity; Rec."Total Quantity")
                {
                }
                field(LogisticDocumentAreToPost; Rec."Logistic Document are to post")
                {
                }
                field(CreatedDate; Rec."Created Date")
                {
                    ToolTip = 'Specifies the Created Date.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedTime; Rec."Created Time")
                {
                    ToolTip = 'Specifies the Created Time.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedByUser; Rec."Created by user")
                {
                    ToolTip = 'Specifies the Created by user.';
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(PrintedDate; Rec."Printed Date")
                {
                    ToolTip = 'Specifies the Printed Date.';
                }
                field(PrintedTime; Rec."Printed Time")
                {
                    ToolTip = 'Specifies the Printed Time.';
                }
                field(PrintedByUser; Rec."Printed by user")
                {
                    ToolTip = 'Specifies the Printed by user.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(FreightDocument)
            {
                Caption = 'Freight Document';
                ToolTip = 'Freight Document.';
                Image = Shipment;
                RunObject = page "BET FN Freight Document";
                RunPageLink = "No." = field("No.");
            }
        }
    }
}

