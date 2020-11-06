/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407513 "Scanpage WS Statistic Details"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Scanpage WS Statistic Details';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "Warehouse Shipment Line";

    layout
    {
        area(content)
        {
            group(Control5079210)
            {
                ShowCaption = false;
                field(InputWS_N; WarehouseShipmentHeader_GT."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the InputWS_N.';
                    Caption = 'WS-No.';
                    Editable = false;
                    TableRelation = "Warehouse Shipment Header";
                }
            }
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Colour; Colour + '  ' + "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Caption = 'Colour';
                    Style = Attention;
                    StyleExpr = ColourAttention;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the outstanding quantity.';
                }
                field("Quantity in Package"; "Quantity in Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Package.';
                    Caption = 'Quantity in Package';
                    DecimalPlaces = 0 : 2;
                }
                field("To Pack"; "Qty. Outstanding" - "Quantity in Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity To Pack.';
                    BlankZero = true;
                    Caption = 'To Pack';
                    DecimalPlaces = 0 : 2;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        SetColourAttention();

        CalcFields("Quantity in Package");
    end;

    trigger OnOpenPage()
    begin
        SetRange("No.", WarehouseShipmentHeader_GT."No.");
    end;

    var
        WarehouseShipmentHeader_GT: Record "Warehouse Shipment Header";
        [InDataSet]
        ColourAttention: Boolean;

    [Scope('OnPrem')]
    procedure SetWhseShipmentHeader(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        WarehouseShipmentHeader_GT := WarehouseShipmentHeader_PT;
    end;

    local procedure SetColourAttention()
    begin
        ColourAttention := false;
        if "Qty. Outstanding" - "Quantity in Package" > 0 then
            ColourAttention := true;
    end;
}

