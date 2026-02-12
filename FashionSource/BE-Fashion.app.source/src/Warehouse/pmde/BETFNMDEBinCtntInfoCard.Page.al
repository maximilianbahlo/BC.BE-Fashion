/// <summary>
/// This page shows detailed information about the selected bin content.
/// 
/// Modules: [pmde]
/// </summary>
page 5079271 "BET FN MDE Bin Ctnt Info Card"
{
    Caption = 'Bin Content';
    PageType = Card;
    UsageCategory = None;
    SourceTable = "Bin Content";
    Editable = false;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the current Item No.';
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
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Available Quantity"; Format(PhysicalInventory_G))
                {
                    Caption = 'Available quantity';
                    ToolTip = 'Specifies the available quantity.';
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

    trigger OnAfterGetRecord()
    begin
        CalcValues();
    end;

    var
        PhysicalInventory_G: Decimal;

    /// <summary>
    /// CalcValues.
    /// </summary>
    procedure CalcValues()
    var
        CalcWHSKeydataMgt_LC: Codeunit "BET FN Calc Whse Keydata Mgt";
    begin
        // Fashion WHS...
        PhysicalInventory_G := CalcWHSKeydataMgt_LC.CalcPhysicalInventory(Rec."Item No.",
                                                                          Rec."Variant Code",
                                                                          Rec."Location Code",
                                                                          Rec."Zone Code",
                                                                          Rec."Bin Code",
                                                                          false);
    end;
}