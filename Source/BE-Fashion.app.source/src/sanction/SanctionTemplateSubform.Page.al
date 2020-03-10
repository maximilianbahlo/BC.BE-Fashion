page 5407669 "Sanction Template Subform"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Sanction Template Line";

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                IndentationColumn = "Description (Engl.)Indent";
                IndentationControls = Description;
                ShowCaption = false;
                field(Type; Type)
                {
                }
                field("Task No."; "Task No.")
                {
                }
                field(Description; Description)
                {
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Description 2"; "Description 2")
                {
                    Style = Strong;
                    StyleExpr = "Description (Engl.)Emphasize";
                }
                field("Base Quantity"; "Base Quantity")
                {
                    HideValue = "Base QuantityHideValue";
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    HideValue = "Unit Price (LCY)HideValue";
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
                Caption = 'Indent left';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    UpdateIndentForForm(1);
                end;
            }
            action("Indent right")
            {
                Caption = 'Indent right';
                Promoted = true;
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
        "Unit Price (LCY)HideValue" := false;
        "Base QuantityHideValue" := false;
        DescriptionIndent := 0;
        DescriptionOnFormat();
        DescriptionEnglOnFormat();
        BaseQuantityOnFormat();
        UnitPriceLCYOnFormat();
    end;

    var
        SanctionMgt_GC: Codeunit "Sanction Mgt.";
        [InDataSet]
        DescriptionIndent: Integer;
        [InDataSet]
        "Description (Engl.)Indent": Integer;
        [InDataSet]
        "Description (Engl.)Emphasize": Boolean;
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        "Base QuantityHideValue": Boolean;
        [InDataSet]
        "Unit Price (LCY)HideValue": Boolean;

    [Scope('OnPrem')]
    procedure UpdateIndentForForm(Direction_P: Option " ",Left,Right)
    begin
        Clear(SanctionMgt_GC);
        SanctionMgt_GC.UpdateIndentationOnTemplateLine(Rec, Direction_P);
        CurrPage.Update(false);
    end;

    local procedure DescriptionOnFormat()
    begin
        DescriptionEmphasize := Type = Type::Headline;
        DescriptionIndent := Indentation;
    end;

    local procedure DescriptionEnglOnFormat()
    begin
        "Description (Engl.)Emphasize" := Type = Type::Headline;
        "Description (Engl.)Indent" := Indentation;
    end;

    local procedure BaseQuantityOnFormat()
    begin
        "Base QuantityHideValue" := Type = Type::Headline;
    end;

    local procedure UnitPriceLCYOnFormat()
    begin
        "Unit Price (LCY)HideValue" := Type = Type::Headline;
    end;
}

