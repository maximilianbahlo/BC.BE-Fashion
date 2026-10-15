namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Foundation.NoSeries;

codeunit 5241188 "Create Merchandise No Series"
{
    Access = Internal;

    var
        NoSeries: Record "No. Series";
        CreateCoreNoSeries: Codeunit "Create Core No Series";
        MerchandiseLabels: Codeunit "Merchandise Labels";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateProcessChainDocumentNoSeries();
        CreateItemRequestNoSeries();
    end;

    procedure CreateItemRequestNoSeries(): Code[20]

    begin
        Clear(NoSeries);

        if NoSeries.Get(MerchandiseLabels.GetItemRequestsLbl()) then
            exit(NoSeries.Code);

        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, MerchandiseLabels.GetItemRequestsLbl(), MerchandiseLabels.GetItemRequestsLbl(), true, false, 'IR0001', 'IR9999');
        exit(NoSeries.Code);
    end;

    procedure CreateProcessChainDocumentNoSeries(): Code[20]
    begin
        Clear(NoSeries);

        if NoSeries.Get(ProcessChainLabels.GetProcessChainHdrNoTok()) then
            exit(NoSeries.Code);

        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, ProcessChainLabels.GetProcessChainHdrNoTok(), 'Process Chain Document ', true, false, 'PROC0001', 'PROC9999');
        exit(NoSeries.Code);
    end;
}