page 5594079 "BET FN Whse. Cockpit Advices"
{
    Caption = 'Advices';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Advice Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = FirstOrderNo;
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';
                }
                field(FirstOrderNo; Rec."First Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the First Order No.';
                }
                field(VendorShipmentNo; Rec."Vendor Shipment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vendor Shipment No.';
                }
                field(VendorInvoiceNo; Rec."Vendor Invoice No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vendor Invoice No.';
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field(BuyFromVendorNo; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field(BuyFromVendorName; Rec."Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Buy-from Vendor Name.';
                }
                field(QtyOutstanding; Rec."Qty. Outstanding")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Qty. Outstanding.';
                }
                field(NoOfBoxes; Rec."No. of Boxes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Boxes.';
                }
                field(UnitVolume; Rec."Unit Volume")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Unit Volume (m³).';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Weight (kg).';
                }
                field(TransportReference; Rec."Transport Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Transport Reference.';
                }
                field(PortOfDeparture; Rec."Port of Departure")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Port of Departure.';
                }
                field(PortOfArrival; Rec."Port of Arrival")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Port of Arrival.';
                }
                field(BillOfLadingNo; Rec."Bill of Lading No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Bill of Lading No.';
                }
                field(TypeOfShipment; Rec."Type of shipment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Type of shipment.';
                }
                field(TransportMethodDesc; Rec."Transport Method Desc.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Transport Method Description.';
                }
                field(ContainerType; Rec."Container Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Container Type.';
                }
                field(ContainerNo; Rec."Container No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Information Container No.';
                }
                field(CustomsRegistrationNo; Rec."Customs Registration No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customs Registration No.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Advice)
            {
                ApplicationArea = All;
                Caption = 'Advice';
                ToolTip = 'Advice.';
                Image = "Order";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page "BET FN Advice";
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

