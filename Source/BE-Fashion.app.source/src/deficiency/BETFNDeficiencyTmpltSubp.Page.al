/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594094 "BET FN Deficiency Tmplt Subp"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Deficiency Tmplt Line";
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
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Task No."; Rec."Task No.")
                {
                    ToolTip = 'Specifies the Task No.';
                }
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
                field("Base Quantity"; Rec."Base Quantity")
                {
                    ToolTip = 'Specifies the Base Quantity.';
                    HideValue = BaseQuantityHideValue;
                }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
                {
                    ToolTip = 'Specifies the Unit Price (LCY).';
                    HideValue = UnitPriceLCYHideValue;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Indent left")
            {
                Caption = 'Indent left';
                ToolTip = 'Indent left';
                Image = Indent;

                trigger OnAction()
                begin
                    UpdateIndentForForm(1);
                end;
            }
            action("Indent right")
            {
                Caption = 'Indent right';
                ToolTip = 'Indent right';
                Image = Indent;

                trigger OnAction()
                begin
                    UpdateIndentForForm(2);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UnitPriceLCYHideValue := false;
        BaseQuantityHideValue := false;
        DescriptionIndent := 0;
        DescriptionOnFormat();
        DescriptionEnglOnFormat();
        BaseQuantityOnFormat();
        UnitPriceLCYOnFormat();
    end;

    var
        BETFNDeficiencyMgt: Codeunit "BET FN Deficiency Mgt";
        BaseQuantityHideValue: Boolean;
        DescriptionEmphasize: Boolean;
        DescriptionEnglEmphasize: Boolean;
        UnitPriceLCYHideValue: Boolean;
        DescriptionEnglIndent: Integer;
        DescriptionIndent: Integer;

    procedure UpdateIndentForForm(Direction: Option " ",Left,Right)
    begin
        Clear(BETFNDeficiencyMgt);
        BETFNDeficiencyMgt.UpdateIndentationOnTemplateLine(Rec, Direction);
        CurrPage.Update(false);
    end;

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

    local procedure BaseQuantityOnFormat()
    begin
        BaseQuantityHideValue := Rec.Type = Rec.Type::Headline;
    end;

    local procedure UnitPriceLCYOnFormat()
    begin
        UnitPriceLCYHideValue := Rec.Type = Rec.Type::Headline;
    end;
}

