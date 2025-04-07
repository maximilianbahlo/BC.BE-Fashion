/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407519 "BET FN Warehouse Shpt Add Info"
{
    Caption = 'Whs. Shipment Ad Inform.';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Warehouse Shipment Header";
    UsageCategory = None;
    ApplicationArea = All;
    ObsoleteState = Pending;
    ObsoleteTag = '25.0';
    ObsoleteReason = '#34201 This page is obsolete and will be removed in a future version.';

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    /// <summary>
    /// SetWhsShipment.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    procedure SetWhsShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        Rec.Get(WarehouseShipmentHeader_PT."No.");
    end;
}

