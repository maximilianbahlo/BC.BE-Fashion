pageextension 5079298 "BET FN Process Chain Create Do" extends "Process Chain Creat Doc"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run Selection"; Rec."BET FN Size Run Selection")
            {
                ApplicationArea = All;
                Editable = SizeSelectionEditable;
                ToolTip = 'Specifies the Size Run for filtering by size when Quantity Type is One Variant per Colour.';
            }
            field("BET FN Size Selection"; Rec."BET FN Size Selection")
            {
                ApplicationArea = All;
                Editable = SizeSelectionEditable;
                ToolTip = 'Specifies the Size for filtering when Quantity Type is One Variant per Colour.';
            }
        }

        addafter("Target No.")
        {
            field("BET FN Sample Type"; Rec."BET FN Sample Type")
            {
                ApplicationArea = All;
            }
        }

        modify("Quantity Type")
        {
            trigger OnAfterValidate()
            var
                ProcessChainQtyType: Enum "Process Chain Qty Type";
            begin
                // Leere alle Felder beim Ändern des Quantity Type
                Rec."Variant Code" := '';
                Rec."BET FN Size Run Selection" := '';
                Rec."BET FN Size Selection" := '';

                // Bei "One Variant per Colour": Size Run Selection Felder editierbar
                SizeSelectionEditable := Rec."Quantity Type" = ProcessChainQtyType::"One Variant per Colour";

                // Variant Code bei "One Variant" und "One Variant per Colour" editierbar
                VariantCodeEditable := (Rec."Quantity Type" = ProcessChainQtyType::"One Variant") or (Rec."Quantity Type" = ProcessChainQtyType::"One Variant per Colour");

                CurrPage.Update(true);
            end;
        }

        modify("Variant Code")
        {
            Editable = VariantCodeEditable;
            trigger OnAfterValidate()
            begin
                CurrPage.Update(false);
            end;
        }
    }

    trigger OnAfterGetRecord()
    var
        ProcessChainQtyType: Enum "Process Chain Qty Type";
    begin
        // Bei "One Variant per Colour": Size Run Selection Felder editierbar
        SizeSelectionEditable := Rec."Quantity Type" = ProcessChainQtyType::"One Variant per Colour";

        // Variant Code bei "One Variant" und "One Variant per Colour" editierbar
        VariantCodeEditable := (Rec."Quantity Type" = ProcessChainQtyType::"One Variant");

        // Calculate FlowFields for variant information when Variant Code is filled
        if (Rec."Variant Code" <> '') then
            Rec.CalcFields("BET FN Colour", "BET FN Colour Description", "BET FN Size Run", "BET FN Size");
    end;

    var
        SizeSelectionEditable: Boolean;
        VariantCodeEditable: Boolean;
}
