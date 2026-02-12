/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407705 "BET FN Scan Package Lines"
{
    Caption = 'Scan Package Lines';
    PageType = ListPart;
    SourceTable = "BET FN Package Line";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079212)
            {
                ShowCaption = false;
                field("Shipment No."; Rec."Shipment No.")
                {
                    ToolTip = 'Specifies the Whs. Shipment Number.';
                }
                field("Shipment Line No."; Rec."Shipment Line No.")
                {
                    ToolTip = 'Specifies the Whs. Shipment Line.';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN for the current SKU.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replace by GTIN Code, switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                    ToolTip = 'Specifies the GTIN for the current SKU.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the current Item Number.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the current Item Number 2.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the current Size Run of the Item No.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the current colour of the Item No.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the current Size of the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the current variant of the Item No.';
                }
                field("Sequence Size"; Rec."Sequence Size")
                {
                    ToolTip = 'Specifies the Sequence Size of the corresponding size of the Item No.';
                }
                field(Quantity; Rec.Quantity)
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the quantity of the current SKU in Package.';
                }
                field("Manual Packageline"; Rec."Manual Packageline")
                {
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


    /// <summary>
    /// SetPackageNoFilter.
    /// </summary>
    /// <param name="PackageHeaderNo_P">Code[20].</param>
    procedure SetPackageNoFilter(PackageHeaderNo_P: Code[20])
    begin
        Rec.SetRange("Document No.", PackageHeaderNo_P);
        CurrPage.Update(false);
    end;
}

