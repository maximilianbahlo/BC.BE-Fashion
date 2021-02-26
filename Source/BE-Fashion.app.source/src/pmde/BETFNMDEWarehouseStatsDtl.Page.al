/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407693 "BET FN MDE Warehouse Stats Dtl"
{
    Caption = 'MDE Warehouse Statistic Detail';
    DataCaptionFields = "No.";
    Editable = false;
    PageType = Document;
    SourceTable = "Warehouse Shipment Line";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item no..';
                }
                field(SKU; Rec."BET FN Colour" + '  ' + Rec."BET FN Colour Description" + '  ' + Rec."BET FN Size Run" + '  ' + Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Caption = 'Colour';
                    Style = Attention;
                    StyleExpr = ColourAttention;
                    ToolTip = 'Specifies the SKU (Colour, Colour Description, Size Run, Size).';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item variant.';
                    Visible = false;
                }
                field("Quantity in Package"; Rec."BET FN Quantity In Package")
                {
                    ApplicationArea = All;
                    Caption = 'Quantity in Package';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the quantity in package.';
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the outstanding quantity for the warehouse shipment line.';
                }
                field(QuantityToPack; Rec."Qty. Outstanding" - Rec."BET FN Quantity In Package")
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
        SetColourAttention();

        Rec.CalcFields("BET FN Quantity In Package");
    end;

    trigger OnOpenPage()
    begin
        Rec.SetRange("No.", WarehouseShipmentHeader_GT."No.");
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
        if Rec."Qty. Outstanding" - Rec."BET FN Quantity In Package" > 0 then
            ColourAttention := true;
    end;
}

