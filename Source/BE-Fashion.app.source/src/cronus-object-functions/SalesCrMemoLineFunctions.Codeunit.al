/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138709 "Sales Cr.Memo Line Functions"
{
    // beterna KWE 05.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure DeletePstdDocCommissionLines_FN(SalesCrMemoLine_PT: Record "Sales Cr.Memo Line")
    var
        PostedDocCommissionLine_LT: Record "Posted Doc. Commission Line";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB115
        // Fashion PROV
        PostedDocCommissionLine_LT.Reset();
        PostedDocCommissionLine_LT.SetRange("Posted Document No.", SalesCrMemoLine_PT."Document No.");
        PostedDocCommissionLine_LT.SetRange("Posted Document Line No.", SalesCrMemoLine_PT."Line No.");
        if not PostedDocCommissionLine_LT.IsEmpty() then
            PostedDocCommissionLine_LT.DeleteAll();
    end;
}

