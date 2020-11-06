/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407693 "MDE Warehouse Statistic Detail"
{
    Caption = 'MDE Warehouse Statistic Detail';
    DataCaptionFields = "No.";
    Editable = false;
    PageType = Document;
    SourceTable = "Warehouse Shipment Line";

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item no..';
                }
                field(SKU; Colour + '  ' + "Colour Description" + '  ' + "Size Run" + '  ' + Size)
                {
                    ApplicationArea = All;
                    Caption = 'Colour';
                    Style = Attention;
                    StyleExpr = ColourAttention;
                    ToolTip = 'Specifies the SKU (Colour, Colour Description, Size Run, Size).';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item variant.';
                    Visible = false;
                }
                field("Quantity in Package"; "Quantity in Package")
                {
                    ApplicationArea = All;
                    Caption = 'Quantity in Package';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the quantity in package.';
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the outstanding quantity for the warehouse shipment line.';
                }
                field("""Qty. Outstanding"" - ""Quantity in Package"""; "Qty. Outstanding" - "Quantity in Package")
                {
                    ApplicationArea = All;
                    BlankZero = true;
                    Caption = 'To Pack';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the quantity to pack.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        SetColourAttention;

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

