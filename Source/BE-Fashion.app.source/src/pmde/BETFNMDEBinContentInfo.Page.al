/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407722 "BET FN MDE Bin Content Info"
{
    Caption = 'MDE Bin Contents';
    DataCaptionExpression = DataCaptionExpr_G;
    Editable = false;
    PageType = List;
    SourceTable = "Bin Content";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Item No.';
                }
                field(CurrentColourDescription; Rec."BET FN Colour" + ' ' + Rec."BET FN Colour Description")
                {
                    ApplicationArea = All;
                    Caption = 'Current Colour Description';
                    ToolTip = 'Specifies the current colour description.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current size run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current size.';
                }
                field("InventoryLbl + FORMAT(PhysicalInventory_G)"; InventoryLbl + Format(PhysicalInventory_G))
                {
                    ApplicationArea = All;
                    Caption = 'physically Inventory';
                    ShowCaption = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                    ToolTip = 'Specifies the current Inventory where the item located.';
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

    trigger OnOpenPage()
    begin
        DataCaptionExpr_G := BinContentLbl;
    end;

    var
        PhysicalInventory_G: Decimal;
        DataCaptionExpr_G: Text;
        InventoryLbl: Label 'Inventory: ';
        BinContentLbl: Label 'Bin Content';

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

