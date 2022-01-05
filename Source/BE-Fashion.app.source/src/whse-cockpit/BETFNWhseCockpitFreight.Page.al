page 5594078 "BET FN Whse. Cockpit Freight"
{
    Caption = 'Freight Documents';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Freight Document Header";

    layout
    {
        area(content)
        {
            field(Control5079219; Rec.GetFilters)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status.';
                }
                field(ShippingAgentName; Rec."Shipping Agent Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Name.';
                }
                field(ShippingAgentServiceCode; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                }
                field(ShipmentDateFilter; Rec."Shipment Date Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipment Date Filter.';
                }
                field(TotalWeight; Rec."Total Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Weight.';
                }
                field(TotalQuantity; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Quantity.';
                }
                field(LogisticDocumentAreToPost; Rec."Logistic Document are to post")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Logistic Document are to post.';
                }
                field(CreatedDate; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created Date.';
                }
                field(CreatedTime; Rec."Created Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created Time.';
                }
                field(CreatedByUser; Rec."Created by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created by user.';
                }
                field(PrintedDate; Rec."Printed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Printed Date.';
                }
                field(PrintedTime; Rec."Printed Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Printed Time.';
                }
                field(PrintedByUser; Rec."Printed by user")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Printed by user.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(FreightDocument)
            {
                ApplicationArea = All;
                Caption = 'Freight Document';
                ToolTip = 'Freight Document.';
                Image = Shipment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page "BET FN Freight Document";
                RunPageLink = "No." = field("No.");
            }
        }
    }
}

