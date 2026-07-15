/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232687 "BET FN Unit Of Measure Fnd Ext" extends "Unit of Measure"
{
    fields
    {
        field(5079441; "BET FN No. of Translations"; Integer)
        {
            Caption = 'No. of Translations';
            ToolTip = 'Specifies the number of translations that exist for this unit of measure.';
            FieldClass = FlowField;
            CalcFormula = count("Unit of Measure Translation" where(Code = field(Code)));
            Editable = false;
            BlankZero = true;
        }
    }
}
