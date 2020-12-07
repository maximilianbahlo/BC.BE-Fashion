/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
page 5407666 "BET FN Sanction Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Sanction Line";

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                IndentationColumn = "Description (Engl.)Indent";
                IndentationControls = Description;
                ShowCaption = false;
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
                field(Fault; Fault)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fault.';

                    trigger OnValidate()
                    var
                        SanctionTask_LT: Record "BET FN Sanction Task";
                    begin
                        if SanctionTask_LT.Get("Task No.") then;
                        QuantityEditable_G := Fault and (SanctionTask_LT."Base Quantity" = 0);
                    end;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Editable = QuantityEditable_G;
                    HideValue = QuantityHideValue;
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price (LCY).';
                    HideValue = "Unit Price (LCY)HideValue";
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    HideValue = "Total (LCY)HideValue";
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        SanctionTask_LT: Record "BET FN Sanction Task";
    begin
        "Total (LCY)HideValue" := false;
        "Unit Price (LCY)HideValue" := false;
        QuantityHideValue := false;
        if SanctionTask_LT.Get("Task No.") then;
        QuantityEditable_G := Fault and (SanctionTask_LT."Base Quantity" = 0);
        DescriptionIndent := 0;
        DescriptionOnFormat();
        DescriptionEnglOnFormat();
        QuantityOnFormat();
        UnitPriceLCYOnFormat();
        TotalLCYOnFormat();
    end;

    var
        [InDataSet]
        DescriptionIndent: Integer;
        [InDataSet]
        "Description (Engl.)Indent": Integer;
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        "Description (Engl.)Emphasize": Boolean;
        [InDataSet]
        QuantityHideValue: Boolean;
        [InDataSet]
        "Unit Price (LCY)HideValue": Boolean;
        [InDataSet]
        "Total (LCY)HideValue": Boolean;
        [InDataSet]
        QuantityEditable_G: Boolean;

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

    local procedure QuantityOnFormat()
    begin
        QuantityHideValue := Type = Type::Headline;
    end;

    local procedure UnitPriceLCYOnFormat()
    begin
        "Unit Price (LCY)HideValue" := Type = Type::Headline;
    end;

    local procedure TotalLCYOnFormat()
    begin
        "Total (LCY)HideValue" := Type = Type::Headline;
    end;
}

