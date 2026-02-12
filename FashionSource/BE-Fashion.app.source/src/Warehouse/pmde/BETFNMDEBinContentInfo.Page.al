/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407722 "BET FN MDE Bin Content Info"
{
    Caption = 'Bin Content';
    Editable = false;
    PageType = List;
    SourceTable = "Bin Content";
    UsageCategory = None;
    CardPageId = "BET FN MDE Bin Ctnt Info Card";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the current Item No.';
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                    Caption = 'Colour Code';
                    ToolTip = 'Specifies the current colour.';
                }
                field("BET FN Colour Description"; Rec."BET FN Colour Description")
                {
                    Caption = 'Colour Description';
                    ToolTip = 'Specifies the current colour description.';
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                    Caption = 'Size Run Code';
                    ToolTip = 'Specifies the current size run.';
                }
                field("BET FN Size"; Rec."BET FN Size")
                {
                    Caption = 'Size Code';
                    ToolTip = 'Specifies the current size.';
                }
                field("BET FN First EAN"; Rec."BET FN First EAN")
                {
                    Caption = 'First EAN';
                    ToolTip = 'Specifies the first EAN.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by BET FN First GTIN. Switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("BET FN First GTIN"; Rec."BET FN First GTIN")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the Quantity.';
                    Style = Strong;
                    StyleExpr = true;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079202; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
    }

    /// <summary>
    /// SetFilterItemVariant.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="Variant_P">Code[10].</param>
    procedure SetFilterItemVariant(ItemNo_P: Code[20]; Variant_P: Code[10])
    begin
        Rec.SetRange("Item No.", ItemNo_P);
        Rec.SetRange("Variant Code", Variant_P);
    end;

    /// <summary>
    /// SetFilterLocation.
    /// </summary>
    /// <param name="LocationCode_P">Code[10].</param>
    procedure SetFilterLocation(LocationCode_P: Code[10])
    begin
        Rec.SetRange("Location Code", LocationCode_P);
    end;

    /// <summary>
    /// SetFilterBin.
    /// </summary>
    /// <param name="BinCode_P">Code[20].</param>
    procedure SetFilterBin(BinCode_P: Code[20])
    begin
        Rec.SetRange("Bin Code", BinCode_P);
    end;
}

