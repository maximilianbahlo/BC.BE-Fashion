/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079230 "BET FN Value Entry Functions"
{
    Access = Public;

    /// <summary>
    /// Calculate "Cost Amount (LCY)".
    /// </summary>
    /// <param name="ValueEntry_PT">Target Value Entry</param>
    procedure CalcCostAmountLCY(var ValueEntry_PT: Record "Value Entry")
    begin
        ValueEntry_PT."BET FN Cost Amount LCY" := ValueEntry_PT."Cost Amount (Expected)" + ValueEntry_PT."Cost Amount (Actual)";
    end;
}
