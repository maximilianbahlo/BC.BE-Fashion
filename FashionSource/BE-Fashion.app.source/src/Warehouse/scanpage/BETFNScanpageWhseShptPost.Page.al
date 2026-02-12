/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407516 "BET FN Scanpage Whse Shpt Post"
{
    Caption = 'Scanpage Whse. Ship. Posting';
    PageType = CardPart;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Warehouse Shipment Header" = r;

    layout
    {
        area(Content)
        {
            group(ScanFrame_N)
            {
                Caption = 'Post Whse. Ship';
                field(InputWS_N; WarehouseShipmentHeader_GT."No.")
                {
                    ToolTip = 'Specifies the InputWS_N.';
                    Caption = 'Input WS-No.';
                    TableRelation = "Warehouse Shipment Header";

                    trigger OnValidate()
                    begin
                        WarehouseShipmentHeaderGTNoOnA();
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";

    local procedure WarehouseShipmentHeaderGTNoOnA()
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipment_LF: Page "Warehouse Shipment";
    begin
        WarehouseShipmentHeader_GT.Find();
        WarehouseShipmentHeader_LT.FilterGroup(8);
        WarehouseShipmentHeader_LT.Copy(WarehouseShipmentHeader_GT);
        WarehouseShipmentHeader_LT.SetRange("No.", WarehouseShipmentHeader_LT."No.");
        WarehouseShipmentHeader_LT.FilterGroup(0);
        Clear(WarehouseShipment_LF);
        WarehouseShipment_LF.SetTableView(WarehouseShipmentHeader_LT);
        WarehouseShipment_LF.RunModal();
        Clear(WarehouseShipmentHeader_GT);
    end;
}

