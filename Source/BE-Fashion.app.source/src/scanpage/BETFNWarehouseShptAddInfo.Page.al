/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407519 "BET FN Warehouse Shpt Add Info"
{
    Caption = 'Whs. Shipment Ad Inform. ';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Warehouse Shipment Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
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
        Rec.Get(WarehouseShipmentHeader_PT."No.");
    end;
}

