/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
codeunit 5407708 "Create Consign. Diff. Order"
{

    trigger OnRun()
    var
        EDIExportEntry_LT: Record "EDI Export Entry";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        ConsignmentMgt_LC.CreateAndPostShipReceivePurchHeader(EDIExportEntry_LT, '', '', '', '');
    end;
}

