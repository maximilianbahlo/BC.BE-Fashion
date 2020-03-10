page 5407592 "Webshop Order Histories"
{
    // BE.Commerce

    Caption = 'Webshop Order Histories';
    CardPageID = "Webshop Order History";
    Editable = false;
    PageType = List;
    SourceTable = "Webshop Order History Header";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Entry No."; "Entry No.")
                {
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Webshop Order No."; "Webshop Order No.")
                {
                }
                field("Sales Order No."; "Sales Order No.")
                {
                }
                field("Created at"; "Created at")
                {
                }
                field(Type; Type)
                {
                }
                field("Posted Document No."; "Posted Document No.")
                {
                }
                field("Tracking No."; "Tracking No.")
                {
                }
                field("Package No."; "Package No.")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Export XML")
            {
                Caption = 'Export XML';
                Image = XMLFile;

                trigger OnAction()
                var
                    OrderHistoryExport_LX: XMLport "Order History Export";
                begin
                    Clear(OrderHistoryExport_LX);
                    OrderHistoryExport_LX.SetTableView(Rec);
                    OrderHistoryExport_LX.Run();
                end;
            }
        }
    }
}

