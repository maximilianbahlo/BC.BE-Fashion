/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407519 "Whs. Shipment Ad Inform."
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Whs. Shipment Ad Inform. ';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Warehouse Shipment Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    [Scope('OnPrem')]
    procedure SetWhsShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        Get(WarehouseShipmentHeader_PT."No.");
    end;
}

