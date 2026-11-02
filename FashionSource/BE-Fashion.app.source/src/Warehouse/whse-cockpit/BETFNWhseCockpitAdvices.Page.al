page 5594079 "BET FN Whse. Cockpit Advices"
{
    Caption = 'Advices';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Advice Header";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                FreezeColumn = FirstOrderNo;
                field(No; Rec."No.")
                {
                }
                field(FirstOrderNo; Rec."First Order No.")
                {
                }
                field(VendorShipmentNo; Rec."Vendor Shipment No.")
                {
                }
                field(VendorInvoiceNo; Rec."Vendor Invoice No.")
                {
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                }
                field(BuyFromVendorNo; Rec."Buy-from Vendor No.")
                {
                }
                field(BuyFromVendorName; Rec."Buy-from Vend. Name")
                {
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
                }
                field(PortOfDeparture; Rec."Port of Departure")
                {
                }
                field(PortOfArrival; Rec."Port of Arrival")
                {
                }
                field(BillOfLadingNo; Rec."Bill of Lading Number")
                {
                }
                field(TypeOfShipment; Rec."Type of shipment")
                {
                }
                field(TransportMethodDesc; Rec."Transport Method Desc.")
                {
                    ToolTip = 'Specifies the Transport Method Description.';
                }
                field(ContainerType; Rec."Container Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
                    ObsoleteTag = '27.4';
                    Visible = false;
                    Enabled = false;
                    Editable = false;
                }
                field("Container Type 2"; Rec."Container Type 2")
                {
                }
                field(ContainerNo; Rec."Container No.")
                {
                    ToolTip = 'Specifies the Information Container No.';
                }
                field(CustomsRegistrationNo; Rec."Customs Registration No.")
                {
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

