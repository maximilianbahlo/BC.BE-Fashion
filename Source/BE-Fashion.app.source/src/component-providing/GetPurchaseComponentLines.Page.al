page 5407832 "Get Purchase Component Lines"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Get Purchase Component Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Purchase Component Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                    HideValue = DocumentNoHideValue_G;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Document Line No."; "Document Line No.")
                {
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                }
                field("Component Buy-from Vendor No."; "Component Buy-from Vendor No.")
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Model No."; "Model No.")
                {
                }
                field("Model Variant Code"; "Model Variant Code")
                {
                    Visible = false;
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    Visible = false;
                }
                field("Purchase Quantity"; "Purchase Quantity")
                {
                }
                field("Component Quantity"; "Component Quantity")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                }
                field("Quantity Provided"; "Quantity Provided")
                {
                }
                field("Canceled Qty. to Provide"; "Canceled Qty. to Provide")
                {
                    Visible = false;
                }
                field("Consumed Quantity"; "Consumed Quantity")
                {
                }
                field("Component Location Code"; "Component Location Code")
                {
                    Visible = false;
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    Visible = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                }
                field("Unit Amount (LCY)"; "Unit Amount (LCY)")
                {
                }
                field("Outstanding Unit Amount (LCY)"; "Outstanding Unit Amount (LCY)")
                {
                }
                field("Providing Date"; "Providing Date")
                {
                }
                field("Production BOM No."; "Production BOM No.")
                {
                    Visible = false;
                }
                field("Production BOM Version Code"; "Production BOM Version Code")
                {
                    Visible = false;
                }
                field("Production BOM Line No."; "Production BOM Line No.")
                {
                    Visible = false;
                }
                field("Manual changed"; "Manual changed")
                {
                }
                field("Manual Created"; "Manual Created")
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

        if FindSet() then
            repeat
                TEMPPurchaseCompLine_GTT.Init();
                TEMPPurchaseCompLine_GTT := Rec;
                TEMPPurchaseCompLine_GTT.Insert();
            until Next() = 0;
    end;

    var
        TEMPPurchaseCompLine_GTT: Record "Purchase Component Line" temporary;
        DocumentNoHideValue_G: Boolean;

    local procedure IsFirstDocLine(): Boolean
    var
        PurchaseComponentLine_LT: Record "Purchase Component Line";
    begin
        TEMPPurchaseCompLine_GTT.Reset();
        TEMPPurchaseCompLine_GTT.CopyFilters(Rec);
        TEMPPurchaseCompLine_GTT.SetRange("Document No.", "Document No.");
        if not TEMPPurchaseCompLine_GTT.FindFirst() then begin
            PurchaseComponentLine_LT.CopyFilters(Rec);
            PurchaseComponentLine_LT.SetRange("Document No.", "Document No.");
            if PurchaseComponentLine_LT.FindFirst() then begin
                TEMPPurchaseCompLine_GTT := PurchaseComponentLine_LT;
                if TEMPPurchaseCompLine_GTT.Insert() then;
            end;
        end;
        if ("Document Line No." = TEMPPurchaseCompLine_GTT."Document Line No.") and ("Line No." = TEMPPurchaseCompLine_GTT."Line No.") then
            exit(true);
    end;

    local procedure DocumentNoOnFormat()
    begin
        if not IsFirstDocLine() then
            DocumentNoHideValue_G := true;
    end;

    [Scope('OnPrem')]
    procedure GetTemporayTable(var TEMPPurchaseCompLine_PTT: Record "Purchase Component Line" temporary)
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

