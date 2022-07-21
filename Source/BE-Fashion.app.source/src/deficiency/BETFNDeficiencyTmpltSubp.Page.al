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

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                IndentationColumn = DescriptionEnglIndent;
                IndentationControls = Description;
                ShowCaption = false;
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Task No."; Rec."Task No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Style = Strong;
                    StyleExpr = DescriptionEnglEmphasize;
                }
                field("Base Quantity"; Rec."Base Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Quantity.';
                    HideValue = BaseQuantityHideValue;
                }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price (LCY).';
                    HideValue = UnitPriceLCYHideValue;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Indent left")
            {
                ApplicationArea = All;
                Caption = 'Indent left';
                Tooltip = 'Indent left';
                Image = Indent;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    UpdateIndentForForm(1);
                end;
            }
            action("Indent right")
            {
                ApplicationArea = All;
                Caption = 'Indent right';
                Tooltip = 'Indent right';
                Image = Indent;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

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
        [InDataSet]
        DescriptionIndent: Integer;
        [InDataSet]
        DescriptionEnglIndent: Integer;
        [InDataSet]
        DescriptionEnglEmphasize: Boolean;
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        BaseQuantityHideValue: Boolean;
        [InDataSet]
        UnitPriceLCYHideValue: Boolean;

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

