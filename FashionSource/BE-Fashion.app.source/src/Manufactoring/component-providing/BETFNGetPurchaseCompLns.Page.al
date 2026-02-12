/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407832 "BET FN Get Purchase Comp Lns"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Get Purchase Component Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Purchase Component Line";
    Extensible = true;
    Permissions = tabledata "BET FN Purchase Component Line" = rid;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    HideValue = DocumentNoHideValue_G;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                }
                field("Component Buy-from Vendor No."; Rec."Component Buy-from Vendor No.")
                {
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Model No."; Rec."Model No.")
                {
                }
                field("Model Variant Code"; Rec."Model Variant Code")
                {
                    Visible = false;
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                    Caption = 'Ident Numbers Type';
                    Visible = false;
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                }
                field("Canceled Qty. to Provide"; Rec."Canceled Qty. to Provide")
                {
                    Visible = false;
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    Visible = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                }
                field("Outstanding Unit Amount (LCY)"; Rec."Outstanding Unit Amount (LCY)")
                {
                }
                field("Providing Date"; Rec."Providing Date")
                {
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    Visible = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
                {
                    Visible = false;
                }
                field("Manual changed"; Rec."Manual changed")
                {
                }
                field("Manual Created"; Rec."Manual Created")
                {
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

