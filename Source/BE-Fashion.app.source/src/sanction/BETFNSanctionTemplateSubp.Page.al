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
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - page will be replaced by new table BET FN Deficiency Tmplt Subp';
    ObsoleteTag = '20.2';

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                IndentationColumn = "Description (Engl.)Indent";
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
                    StyleExpr = "Description (Engl.)Emphasize";
                }
                field("Base Quantity"; Rec."Base Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Quantity.';
                    HideValue = "Base QuantityHideValue";
                }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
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

    procedure UpdateIndentForForm(Direction_P: Option " ",Left,Right)
    begin
        Clear(SanctionMgt_GC);
        SanctionMgt_GC.UpdateIndentationOnTemplateLine(Rec, Direction_P);
        CurrPage.Update(false);
    end;

    local procedure DescriptionOnFormat()
    begin
        DescriptionEmphasize := Rec.Type = Rec.Type::Headline;
        DescriptionIndent := Rec.Indentation;
    end;

    local procedure DescriptionEnglOnFormat()
    begin
        "Description (Engl.)Emphasize" := Rec.Type = Rec.Type::Headline;
        "Description (Engl.)Indent" := Rec.Indentation;
    end;

    local procedure BaseQuantityOnFormat()
    begin
        "Base QuantityHideValue" := Rec.Type = Rec.Type::Headline;
    end;

    local procedure UnitPriceLCYOnFormat()
    begin
        "Unit Price (LCY)HideValue" := Rec.Type = Rec.Type::Headline;
    end;
}

