page 5594077 "BET FN Whse. Cockpit Rcpts."
{
    Caption = 'Whse. Receipts';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Warehouse Receipt Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field(Control5079217; Rec.GetFilters)
            {
                ToolTip = 'Specifies the Filters.';
                CaptionClass = Format(Rec.GetFilters);
                Editable = false;
                ShowCaption = false;
                Style = Unfavorable;
                StyleExpr = true;
            }
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(ContainerNo; Rec."BET FN Container No")
                {
                    ToolTip = 'Specifies the Information Container No.';
                }
                field(DestinationType; Rec."BET FN Destination Type")
                {
                    ToolTip = 'Specifies the Destination Type.';
                }
                field(DestinationNo; Rec."BET FN Destination No")
                {
                    ToolTip = 'Specifies the Destination No.';
                }
                field(DestinationName; Rec."BET FN Destination Name")
                {
                    ToolTip = 'Specifies the Destination Name.';
                }
                field(NoOfBoxes; Rec."BET FN No Of Boxes")
                {
                    ToolTip = 'Specifies the No. of Boxes.';
                }
                field(TypeOfShipment; Rec."BET FN Type Of Shipment")
                {
                    ToolTip = 'Specifies the Type of shipment.';
                }
                field(PostingDate; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field(SourceNo; Rec."BET FN Source No")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field(VendorShipmentNo; Rec."Vendor Shipment No.")
                {
                    ToolTip = 'Specifies the Vendor Shipment No.';
                }
                field(BillOfLadingNo; Rec."BET FN Bill Of Freight No")
                {
                    ToolTip = 'Specifies the Bill of Lading No.';
                }
                field(TotalQuantity; Rec."BET FN Total Quantity")
                {
                    ToolTip = 'Specifies the Total Quantity.';
                }
                field(TotalQuantityToReceive; Rec."BET FN Total Quantity To Rc")
                {
                    ToolTip = 'Specifies the Total Quantity To Receive.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(WhseReceipt)
            {
                Caption = 'Whse. Receipt';
                ToolTip = 'Whse. Receipt.';
                Image = Receipt;
                RunObject = page "Warehouse Receipt";
                RunPageLink = "No." = field("No.");
            }
        }
    }

    procedure UpdateFilters(LocationCode_P: Code[10])
    begin
        Rec.FilterGroup(2);
        if LocationCode_P <> Rec.GetFilter("Location Code") then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetFilter("Location Code", LocationCode_P);
        end;
        Rec.FilterGroup(0);

        CurrPage.Update(false);
    end;
}

