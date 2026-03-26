// <summary>
// [warehouse-shipment-batch]
// Modules: 
// </summary>

codeunit 5407639 "BET FN Whse. Ship Batch"
{
    Access = Public;

    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BatchReleaseErrorList: List of [Text];

    trigger OnRun()
    var
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        WhseShipmentRelease.SetSuppressCommit(true);
        WhseShipmentRelease.Release(WarehouseShipmentHeader);
    end;

    /// <summary>
    /// SetWarehouseShipmentHeader.
    /// </summary>
    /// <param name="WarehouseShipmentHeader2">VAR Record "Warehouse Shipment Header".</param>
    procedure SetWarehouseShipmentHeader(WarehouseShipmentHeader2: Record "Warehouse Shipment Header")
    begin
        WarehouseShipmentHeader := WarehouseShipmentHeader2;
    end;

    procedure BuildBatchReleaseErrorsMessage()
    var
        TypeHelper: Codeunit "Type Helper";
        BatchReleaseError: Text;
        BatchReleaseErrorsMessage: Text;
        BatchReleaseErrorsLbl: Label 'The following Warehouse shipments could not be released:';
    begin
        if (BatchReleaseErrorList.Count() > 0) and GuiAllowed() then begin
            foreach BatchReleaseError in BatchReleaseErrorList do
                BatchReleaseErrorsMessage += TypeHelper.CRLFSeparator() + BatchReleaseError;
            Message(BatchReleaseErrorsLbl + BatchReleaseErrorsMessage);
        end;
    end;

    /// <summary>
    /// CreateErrorList.
    /// </summary>
    /// <param name="WarehouseShipmentHeaderNo"> Code[20].</param>
    /// <param name="LastErrorText"> Text.</param>
    procedure CreateErrorList(WarehouseShipmentHeaderNo: Code[20]; LastErrorText: Text)
    var
        BatchReleaseErrorEntryLbl: Label '- %1: %2', Comment = '%1 = Whs. Shipment No., %2 = Error text';
    begin
        BatchReleaseErrorList.Add(StrSubstNo(BatchReleaseErrorEntryLbl, WarehouseShipmentHeaderNo, LastErrorText));
    end;
}