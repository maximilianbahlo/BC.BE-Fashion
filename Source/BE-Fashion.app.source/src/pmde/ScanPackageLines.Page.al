/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407705 "Scan Package Lines"
{
    Caption = 'Scan Package Lines';
    PageType = ListPart;
    SourceTable = "Package Line";

    layout
    {
        area(content)
        {
            repeater(Control5079212)
            {
                ShowCaption = false;
                field("Shipment No."; "Shipment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Whs. Shipment Number.';
                }
                field("Shipment Line No."; "Shipment Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Whs. Shipment Line.';
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the EAN for the current SKU.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Item Number.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Item Number 2.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Size Run of the Item No.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current colour of the Item No.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Size of the Item No.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current variant of the Item No.';
                }
                field("Sequence Size"; "Sequence Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sequence Size of the corresponding size of the Item No.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the quantity of the current SKU in Package.';
                }
                field("Manual Packageline"; "Manual Packageline")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies whether it is a manual package line.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }


    procedure SetPackageNoFilter(PackageHeaderNo_P: Code[20])
    begin
        SetRange("Document No.", PackageHeaderNo_P);
        CurrPage.Update;
    end;
}

