/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232560 "BET FN Service Item Line Funcs"
{


    procedure SetVendorItemNoToUppercase(var ServiceItemLine_PT: Record "Service Item Line")
    begin
        ServiceItemLine_PT."Vendor Item No." := UpperCase(ServiceItemLine_PT."Vendor Item No.");
    end;
}

