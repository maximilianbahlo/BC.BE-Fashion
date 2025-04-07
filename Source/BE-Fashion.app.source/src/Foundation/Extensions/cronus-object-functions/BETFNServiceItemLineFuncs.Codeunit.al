/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232560 "BET FN Service Item Line Funcs"
{
    Access = Public;

    /// <summary>
    /// SetVendorItemNoToUppercase.
    /// </summary>
    /// <param name="ServiceItemLine_PT">VAR Record "Service Item Line".</param>
    [Obsolete('#30470', '23.4')]
    procedure SetVendorItemNoToUppercase(var ServiceItemLine_PT: Record "Service Item Line")
    begin
        ServiceItemLine_PT."Vendor Item No." := UpperCase(ServiceItemLine_PT."Vendor Item No.");
    end;
}

