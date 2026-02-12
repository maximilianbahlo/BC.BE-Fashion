codeunit 5079318 "BET FN INSLSRPT Line Helper"
{
    /// <summary>
    /// Write Error on INSLSRPT Line
    /// </summary>
    /// <param name="BETFNINSLSRPTLine"></param>
    /// <param name="ErrorText"></param>

    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r;

    procedure WriteError(var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; ErrorText: Text)
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
    begin
        BETFNEDIErrorCodesSetup.Get();
        BETFNINSLSRPTLine."Has Error" := true;

        BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", BETFNINSLSRPTLine."Document No.", BETFNINSLSRPTLine."Line No.", BETFNEDIErrorCodesSetup."Default Error Code", ErrorText, '');

    end;
}