/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594091 "BET FN Deficiency Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Deficiency Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control5079206)
            {
                IndentationColumn = DescriptionEnglIndent;
                IndentationControls = Description;
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Style = Strong;
                    StyleExpr = DescriptionEnglEmphasize;
                }
                field(Fault; Rec.Fault)
                {
                    ToolTip = 'Specifies the Fault.';

                    trigger OnValidate()
                    var
                        BETFNDeficiencyTask: Record "BET FN Deficiency Task";
                    begin
                        if BETFNDeficiencyTask.Get(Rec."Task No.") then;
                        QuantityEditable := Rec.Fault and (BETFNDeficiencyTask."Base Quantity" = 0);
                    end;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    Editable = QuantityEditable;
                    HideValue = QuantityHideValue;
                }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
                {
                    ToolTip = 'Specifies the Unit Price (LCY).';
                    HideValue = UnitPriceLCYHideValue;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ToolTip = 'Specifies the Amount (LCY).';
                    HideValue = TotalLCYHideValue;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        BETFNDeficiencyTask: Record "BET FN Deficiency Task";
    begin
        TotalLCYHideValue := false;
        UnitPriceLCYHideValue := false;
        QuantityHideValue := false;
        if BETFNDeficiencyTask.Get(Rec."Task No.") then;
        QuantityEditable := Rec.Fault and (BETFNDeficiencyTask."Base Quantity" = 0);
        DescriptionIndent := 0;
        DescriptionOnFormat();
        DescriptionEnglOnFormat();
        QuantityOnFormat();
        UnitPriceLCYOnFormat();
        TotalLCYOnFormat();
    end;

    var
        DescriptionEmphasize: Boolean;
        DescriptionEnglEmphasize: Boolean;
        QuantityEditable: Boolean;
        QuantityHideValue: Boolean;
        TotalLCYHideValue: Boolean;
        UnitPriceLCYHideValue: Boolean;
        DescriptionEnglIndent: Integer;
        DescriptionIndent: Integer;

    local procedure DescriptionOnFormat()
    begin
        DescriptionEmphasize := Rec.Type = Rec.Type::Headline;
        DescriptionIndent := Rec.Indentation;
    end;

    local procedure DescriptionEnglOnFormat()
    begin
        DescriptionEnglEmphasize := Rec.Type = Rec.Type::Headline;
        DescriptionEnglIndent := Rec.Indentation;
    end;

    local procedure QuantityOnFormat()
    begin
        QuantityHideValue := Rec.Type = Rec.Type::Headline;
    end;

    local procedure UnitPriceLCYOnFormat()
    begin
        UnitPriceLCYHideValue := Rec.Type = Rec.Type::Headline;
    end;

    local procedure TotalLCYOnFormat()
    begin
        TotalLCYHideValue := Rec.Type = Rec.Type::Headline;
    end;
}

