/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138709 "BET FN Sales Cr Memo Ln Funcs"
{
    Access = Public;
#pragma warning disable AL0432
    Permissions = tabledata "BET FN Posted Document Comm Ln" = rd;
#pragma warning restore AL0432

    /// <summary>
    /// DeletePstdDocCommissionLines_FN.
    /// </summary>
    /// <param name="SalesCrMemoLine_PT">Record "Sales Cr.Memo Line".</param>
    [Obsolete('Moved to the Commission module (will be removed in 31.0)', '29.0')]
    procedure DeletePstdDocCommissionLines_FN(SalesCrMemoLine_PT: Record "Sales Cr.Memo Line")
    var
#pragma warning disable AL0432
        PostedDocCommissionLine_LT: Record "BET FN Posted Document Comm Ln";
#pragma warning restore AL0432
    begin
        // Übernommen aus TAB115
        // [commission]
        PostedDocCommissionLine_LT.Reset();
        PostedDocCommissionLine_LT.SetRange("Posted Document No.", SalesCrMemoLine_PT."Document No.");
        PostedDocCommissionLine_LT.SetRange("Posted Document Line No.", SalesCrMemoLine_PT."Line No.");
        if not PostedDocCommissionLine_LT.IsEmpty() then
            PostedDocCommissionLine_LT.DeleteAll();
    end;
}

