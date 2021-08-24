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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the current Item No.';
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
                field("BET FN First EAN"; Rec."BET FN First EAN")
                {
                    ApplicationArea = All;
                    Caption = 'First EAN';
                    ToolTip = 'Specifies the first EAN.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the Quantity.';
                    Style = Strong;
                    StyleExpr = true;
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

    procedure SetFilterItemVariant(ItemNo_P: Code[20]; Variant_P: Code[10])
    begin
        Rec.SetRange("Item No.", ItemNo_P);
        Rec.SetRange("Variant Code", Variant_P);
    end;

    procedure SetFilterLocation(LocationCode_P: Code[10])
    begin
        Rec.SetRange("Location Code", LocationCode_P);
    end;

    procedure SetFilterBin(BinCode_P: Code[20])
    begin
        Rec.SetRange("Bin Code", BinCode_P);
    end;
}

