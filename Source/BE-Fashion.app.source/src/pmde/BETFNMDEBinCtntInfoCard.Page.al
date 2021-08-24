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

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the current Item No.';
                }
                field("BET FN First EAN"; Rec."BET FN First EAN")
                {
                    ApplicationArea = All;
                    Caption = 'First EAN';
                    ToolTip = 'Specifies the first EAN.';
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Caption = 'Colour Code';
                    ToolTip = 'Specifies the current colour.';
                }
                field("BET FN Colour Description"; Rec."BET FN Colour Description")
                {
                    ApplicationArea = All;
                    Caption = 'Colour Description';
                    ToolTip = 'Specifies the current colour description.';
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Caption = 'Size Run Code';
                    ToolTip = 'Specifies the current size run.';
                }
                field("BET FN Size"; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Caption = 'Size Code';
                    ToolTip = 'Specifies the current size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Available Quantity"; Format(PhysicalInventory_G))
                {
                    ApplicationArea = All;
                    Caption = 'Available quantity';
                    ToolTip = 'Specifies the available quantity.';
                }
            }
        }

        area(factboxes)
        {
            systempart(Control5079202; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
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
        // ...Fashion WHS
    end;
}