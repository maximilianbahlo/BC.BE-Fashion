/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407687 "BET FN MDE Bin Contents"
{
    Caption = 'MDE Bin Contents';
    DataCaptionExpression = DataCaptionExpr_G;
    Editable = false;
    PageType = List;
    SourceTable = "Bin Content";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Bin Code"; Rec."Bin Code")
                {
                    ToolTip = 'Specifies the current bin code.';
                }
                field("Bin Description"; Rec."BET FN Bin Description")
                {
                    Style = Strong;
                    StyleExpr = true;
                    ToolTip = 'Specifies the Bin Description where the item located.';
                }
                field("Zone Code"; Rec."Zone Code")
                {
                    ToolTip = 'Specifies the Zone Description where the item located.';
                }
                field("InventoryLbl + FORMAT(PhysicalInventory_G)"; InventoryLbl + Format(PhysicalInventory_G))
                {
                    Caption = 'physically Inventory';
                    ShowCaption = false;
                    Style = Strong;
                    StyleExpr = true;
                    ToolTip = 'Specifies the current Inventory where the item located.';
                }
                field("Colour Description"; Rec."BET FN Colour Description")
                {
                    ToolTip = 'Specifies the current colour description.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the current size run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the current size.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the current colour code.';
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

    trigger OnOpenPage()
    begin
        DataCaptionExpr_G := BinContentLbl;
    end;

    var
        PhysicalInventory_G: Decimal;
        BinContentLbl: Label 'Bin Content';
        InventoryLbl: Label 'Inventory: ';
        DataCaptionExpr_G: Text;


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
        // ...Fashion WHS
    end;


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

