page 5594079 "BET FN Whse. Cockpit Advices"
{
    Caption = 'Advices';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Advice Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                FreezeColumn = FirstOrderNo;
                field(No; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(FirstOrderNo; Rec."First Order No.")
                {
                    ToolTip = 'Specifies the First Order No.';
                }
                field(VendorShipmentNo; Rec."Vendor Shipment No.")
                {
                    ToolTip = 'Specifies the Vendor Shipment No.';
                }
                field(VendorInvoiceNo; Rec."Vendor Invoice No.")
                {
                    ToolTip = 'Specifies the Vendor Invoice No.';
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field(BuyFromVendorNo; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field(BuyFromVendorName; Rec."Buy-from Vendor Name")
                {
                    ToolTip = 'Specifies the Buy-from Vendor Name.';
                }
                field(QtyOutstanding; Rec."Qty. Outstanding")
                {
                    ToolTip = 'Specifies the Qty. Outstanding.';
                }
                field(NoOfBoxes; Rec."No. of Boxes")
                {
                    ToolTip = 'Specifies the No. of Boxes.';
                }
                field(UnitVolume; Rec."Unit Volume")
                {
                    ToolTip = 'Specifies the Unit Volume (m³).';
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the Weight (kg).';
                }
                field(TransportReference; Rec."Transport Reference")
                {
                    ToolTip = 'Specifies the Transport Reference.';
                }
                field(PortOfDeparture; Rec."Port of Departure")
                {
                    ToolTip = 'Specifies the Port of Departure.';
                }
                field(PortOfArrival; Rec."Port of Arrival")
                {
                    ToolTip = 'Specifies the Port of Arrival.';
                }
                field(BillOfLadingNo; Rec."Bill of Lading No.")
                {
                    ToolTip = 'Specifies the Bill of Lading No.';
                }
                field(TypeOfShipment; Rec."Type of shipment")
                {
                    ToolTip = 'Specifies the Type of shipment.';
                }
                field(TransportMethodDesc; Rec."Transport Method Desc.")
                {
                    ToolTip = 'Specifies the Transport Method Description.';
                }
                field(ContainerType; Rec."Container Type")
                {
                    ToolTip = 'Specifies the Container Type.';
                }
                field(ContainerNo; Rec."Container No.")
                {
                    ToolTip = 'Specifies the Information Container No.';
                }
                field(CustomsRegistrationNo; Rec."Customs Registration No.")
                {
                    ToolTip = 'Specifies the Customs Registration No.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Advice)
            {
                Caption = 'Advice';
                ToolTip = 'Advice.';
                Image = "Order";
                RunObject = page "BET FN Advice";
                RunPageLink = "No." = field("No.");
            }
        }
    }

    procedure UpdateFilters(LocationCode_P: Code[10])
    begin
        Rec.FilterGroup(2);
        if LocationCode_P <> Rec.GetFilter("Target Location Code") then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetFilter("Target Location Code", LocationCode_P);
        end;
        Rec.FilterGroup(0);

        CurrPage.Update(false);
    end;
}

