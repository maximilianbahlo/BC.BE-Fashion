/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407513 "BET FN Scnp Whse Shpt StatsDtl"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."BET FN Item No 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Colour; Rec."BET FN Colour" + '  ' + Rec."BET FN Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Caption = 'Colour';
                    Style = Attention;
                    StyleExpr = ColourAttention;
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the outstanding quantity.';
                }
                field("Quantity in Package"; Rec."BET FN Quantity In Package")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Package.';
                    Caption = 'Quantity in Package';
                    DecimalPlaces = 0 : 2;
                }
                field("To Pack"; Rec."Qty. Outstanding" - Rec."BET FN Quantity In Package")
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

    [Scope('OnPrem')]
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

