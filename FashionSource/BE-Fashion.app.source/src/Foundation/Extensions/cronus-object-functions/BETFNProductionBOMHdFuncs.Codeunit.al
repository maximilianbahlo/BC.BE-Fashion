/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079474 "BET FN Production BOM Hd Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Purchase Component Line" = r;

    /// <summary>
    /// OnAfterValidateStatus_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Production BOM Header".</param>
    /// <param name="XRec">VAR Record "Production BOM Header".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateStatus_FN(var Rec: Record "Production BOM Header"; var XRec: Record "Production BOM Header"; CurrFieldNo: Integer)
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LinesExistsMsg: Label 'This BOM exists in purchase lines as purchase component line.';
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

        //Change Status from Certified then Check
        if not ((Rec.Status <> Rec.Status::Certified) and (XRec.Status = XRec.Status::Certified)) then
            exit;

        BETFNPurchaseComponentLine.Reset();
        //isempty doesnt need a key
        BETFNPurchaseComponentLine.SetRange("Production BOM No.", Rec."No.");
        //BETFNPurchaseComponentLine.SetRange("Production BOM Line No.");
        BETFNPurchaseComponentLine.SetRange("Production BOM Version Code", Rec."Version Nos.");
        if not BETFNPurchaseComponentLine.IsEmpty() then
            Message(LinesExistsMsg);
    end;
}
