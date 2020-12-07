/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407669 "BET FN Sanction Template Subp"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Sanction Template Line";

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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Task No."; "Task No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Style = Strong;
                    StyleExpr = "Description (Engl.)Emphasize";
                }
                field("Base Quantity"; "Base Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Quantity.';
                    HideValue = "Base QuantityHideValue";
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price (LCY).';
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
        "Unit Price (LCY)HideValue" := false;
        "Base QuantityHideValue" := false;
        DescriptionIndent := 0;
        DescriptionOnFormat();
        DescriptionEnglOnFormat();
        BaseQuantityOnFormat();
        UnitPriceLCYOnFormat();
    end;

    var
        SanctionMgt_GC: Codeunit "BET FN Sanction Mgt";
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

