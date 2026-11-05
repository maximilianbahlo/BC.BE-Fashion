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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(InformationLocationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    Visible = ContextMode_G = ContextMode_G::Information;
                    ToolTip = 'Specifies the location of the displayed bin inventory.';
                }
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
                    Visible = ContextMode_G = ContextMode_G::Legacy;
                    Caption = 'physically Inventory';
                    ShowCaption = false;
                    Style = Strong;
                    StyleExpr = true;
                    ToolTip = 'Specifies the current Inventory where the item located.';
                }
                field(InformationPhysicalInventory; PhysicalInventory_G)
                {
                    Caption = 'Inventory (Base)';
                    Visible = ContextMode_G = ContextMode_G::Information;
                    Style = Strong;
                    StyleExpr = true;
                    ToolTip = 'Specifies the bin balance in base units after pending outbound movements and transfers.';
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
        ContextMode_G: Option Legacy,Information;


    /// <summary>
    /// CalcValues.
    /// </summary>
    procedure CalcValues()
    var
        CalcWHSKeydataMgt_LC: Codeunit "BET FN Calc Whse Keydata Mgt";
    begin
        if ContextMode_G = ContextMode_G::Information then begin
            PhysicalInventory_G := CalcWHSKeydataMgt_LC.CalcPhysicalInventoryForInformation(Rec);
            exit;
        end;
        // Fashion WHS...
        PhysicalInventory_G := CalcWHSKeydataMgt_LC.CalcPhysicalInventory(Rec."Item No.",
                                                                          Rec."Variant Code",
                                                                          Rec."Location Code",
                                                                          Rec."Zone Code",
                                                                          Rec."Bin Code",
                                                                          false);
    end;


    /// <summary>
    /// Sets the exact read-only SKU information context.
    /// </summary>
    /// <param name="ItemNo">Resolved item.</param>
    /// <param name="VariantCode">Exact variant, including blank.</param>
    /// <param name="LocationCodeFilter">Optional location restriction.</param>
    procedure SetInformationContext(ItemNo: Code[20]; VariantCode: Code[10]; LocationCodeFilter: Code[10])
    var
        MissingItemErr: Label 'MDE bin information in location %1 requires a resolved item. Scan a valid item identity first.', Comment = '%1 = location';
    begin
        if ItemNo = '' then
            Error(MissingItemErr, LocationCodeFilter);
        ContextMode_G := ContextMode_G::Information;
        SetFilterItemVariant(ItemNo, VariantCode);
        Rec.SetRange("Location Code");
        Rec.SetRange("Bin Code");
        if LocationCodeFilter <> '' then
            SetFilterLocation(LocationCodeFilter);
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

