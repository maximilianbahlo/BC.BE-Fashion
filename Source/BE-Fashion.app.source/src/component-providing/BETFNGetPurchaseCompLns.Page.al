/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407832 "BET FN Get Purchase Comp Lns"
{
    // beterna MTH 25.07.18 KBS

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Get Purchase Component Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Purchase Component Line";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    HideValue = DocumentNoHideValue_G;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ToolTip = 'Specifies the Document Line No.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Component Buy-from Vendor No."; Rec."Component Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Component Buy-from Vendor No.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the Unit of Measure Code.';
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ToolTip = 'Specifies the quantity per Unit of Measure.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Model No."; Rec."Model No.")
                {
                    ToolTip = 'Specifies the Model No.';
                }
                field("Model Variant Code"; Rec."Model Variant Code")
                {
                    ToolTip = 'Specifies the Model Variant Code.';
                    Visible = false;
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ToolTip = 'Specifies the Ident Numbers Type.';
                    Visible = false;
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    ToolTip = 'Specifies the Purchase Quantity.';
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                    ToolTip = 'Specifies the Component Quantity.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    ToolTip = 'Specifies the Quantity Provided.';
                }
                field("Canceled Qty. to Provide"; Rec."Canceled Qty. to Provide")
                {
                    ToolTip = 'Specifies the Canceled Qty. to Provide.';
                    Visible = false;
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                    ToolTip = 'Specifies the Consumed Quantity.';
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    ToolTip = 'Specifies the Component Location Code.';
                    Visible = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ToolTip = 'Specifies the Vendor Component Location Code.';
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the Unit Cost (LCY).';
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                    ToolTip = 'Specifies the Unit Amount (LCY).';
                }
                field("Outstanding Unit Amount (LCY)"; Rec."Outstanding Unit Amount (LCY)")
                {
                    ToolTip = 'Specifies the Outstanding Unit Amount (LCY).';
                }
                field("Providing Date"; Rec."Providing Date")
                {
                    ToolTip = 'Specifies the Providing Date.';
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ToolTip = 'Specifies the Production BOM No.';
                    Visible = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    ToolTip = 'Specifies the Production BOM Version Code.';
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
                {
                    ToolTip = 'Specifies the Production BOM Line No.';
                    Visible = false;
                }
                field("Manual changed"; Rec."Manual changed")
                {
                    ToolTip = 'Specifies the Manual changed.';
                }
                field("Manual Created"; Rec."Manual Created")
                {
                    ToolTip = 'Specifies the Manual Created.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        DocumentNoHideValue_G := false;
        DocumentNoOnFormat();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        CurrPage.SetSelectionFilter(Rec);

        TEMPPurchaseCompLine_GTT.Reset();
        TEMPPurchaseCompLine_GTT.DeleteAll();

        if Rec.FindSet() then
            repeat
                TEMPPurchaseCompLine_GTT.Init();
                TEMPPurchaseCompLine_GTT := Rec;
                TEMPPurchaseCompLine_GTT.Insert();
            until Rec.Next() = 0;
    end;

    var
        TEMPPurchaseCompLine_GTT: Record "BET FN Purchase Component Line" temporary;
        DocumentNoHideValue_G: Boolean;

    local procedure IsFirstDocLine(): Boolean
    var
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
    begin
        TEMPPurchaseCompLine_GTT.Reset();
        TEMPPurchaseCompLine_GTT.CopyFilters(Rec);
        TEMPPurchaseCompLine_GTT.SetRange("Document No.", Rec."Document No.");
        if not TEMPPurchaseCompLine_GTT.FindFirst() then begin
            PurchaseComponentLine_LT.CopyFilters(Rec);
            PurchaseComponentLine_LT.SetRange("Document No.", Rec."Document No.");
            if PurchaseComponentLine_LT.FindFirst() then begin
                TEMPPurchaseCompLine_GTT := PurchaseComponentLine_LT;
                if TEMPPurchaseCompLine_GTT.Insert() then;
            end;
        end;
        if (Rec."Document Line No." = TEMPPurchaseCompLine_GTT."Document Line No.") and (Rec."Line No." = TEMPPurchaseCompLine_GTT."Line No.") then
            exit(true);
    end;

    local procedure DocumentNoOnFormat()
    begin
        if not IsFirstDocLine() then
            DocumentNoHideValue_G := true;
    end;

    /// <summary>
    /// GetTemporayTable.
    /// </summary>
    /// <param name="TEMPPurchaseCompLine_PTT">Temporary VAR Record "BET FN Purchase Component Line".</param>
    procedure GetTemporayTable(var TEMPPurchaseCompLine_PTT: Record "BET FN Purchase Component Line" temporary)
    begin

        TEMPPurchaseCompLine_GTT.Reset();
        if TEMPPurchaseCompLine_GTT.FindSet() then
            repeat
                TEMPPurchaseCompLine_PTT.Init();
                TEMPPurchaseCompLine_PTT := TEMPPurchaseCompLine_GTT;
                TEMPPurchaseCompLine_PTT.Insert();
            until TEMPPurchaseCompLine_GTT.Next() = 0;
    end;
}

