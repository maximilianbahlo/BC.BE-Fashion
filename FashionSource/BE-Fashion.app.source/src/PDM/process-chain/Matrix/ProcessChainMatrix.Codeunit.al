namespace BeTerna.PDM.ProcessChain.Matrix;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Template;
using Microsoft.Utilities;

codeunit 5232580 "Process Chain Matrix"
{
    Access = Public;
    Permissions = tabledata "Process Chain Ln" = r;

    /// <summary>
    /// [ProcessChain] Get No of Task for Responsibility and Date Filter
    /// </summary>
    /// <param name="ResponsibilityFilter"></param>
    /// <param name="DueDateFilter"></param>
    /// <returns></returns>
    procedure GetNoOfTaskForResponsibilityAndDateFilter(ResponsibilityFilter: Text; DueDateFilter: Text): Integer
    var
        ProcessChainLn: Record "Process Chain Ln";
    begin
        ProcessChainLn.Reset();
        case true of
            ResponsibilityFilter <> '':
                ProcessChainLn.SetCurrentKey(Responsibility, Status, "Due Date");
            DueDateFilter <> '':
                ProcessChainLn.SetCurrentKey("Due Date", Status, Responsibility);
        end;
        ProcessChainLn.SetRange(Status, ProcessChainLn.Status::Open);
        ProcessChainLn.SetFilter(Responsibility, ResponsibilityFilter);
        ProcessChainLn.SetFilter("Due Date", DueDateFilter);
        exit(ProcessChainLn.Count());
    end;

    /// <summary>
    /// [ProcessChain] Show Task for Responsibility and Date Filter
    /// </summary>
    /// <param name="ResponsibilityFilter"></param>
    /// <param name="DueDateFilter"></param>
    procedure ShowTaskForResponsibilityAndDateFilter(ResponsibilityFilter: Text; DueDateFilter: Text)
    var
        ProcessChainLn: Record "Process Chain Ln";
        PageManagement: Codeunit "Page Management";
    begin
        ProcessChainLn.Reset();
        ProcessChainLn.SetCurrentKey(Responsibility, Status, "Due Date");
        ProcessChainLn.SetRange(Status, ProcessChainLn.Status::Open);
        ProcessChainLn.SetFilter(Responsibility, ResponsibilityFilter);
        ProcessChainLn.SetFilter("Due Date", DueDateFilter);
        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(ProcessChainLn), ProcessChainLn);
    end;

    /// <summary>
    /// [ProcessChain] Show Process Chain Tasks by Sales Person Purchaser
    /// </summary>
    /// <param name="SalesPersonPurchaserFilter"></param>
    procedure ShowProcessChainTasksbyResponsiblePerson(SalesPersonPurchaserFilter: Text)
    var
        PrChTsksbySlsPrCrd: Page "Proc Chain Tsks by SlsPr Crd";
    begin
        Clear(PrChTsksbySlsPrCrd);
        PrChTsksbySlsPrCrd.SetSalesPersonPurchaserFilter(SalesPersonPurchaserFilter);
        PrChTsksbySlsPrCrd.Run();
    end;


    /// <summary>
    /// [ProcessChain] Show Process Chain Tasks by Sales Person Purchaser and Date Filter
    /// </summary>
    /// <param name="ProcessChainHdr"></param>
    /// <param name="ProcessChainTemplLn"></param>
    /// <returns></returns>
    procedure GetStatusForProcessChainTaskAndProcessChainDocument(ProcessChainHdr: Record "Process Chain Hdr"; ProcessChainTemplLn: Record "Process Chain Templ Ln"): Option " ",Open,Finished,Canceled,Delayed
    var
        ProcessChainLn: Record "Process Chain Ln";
    begin
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        ProcessChainLn.SetRange("Process Chain Tmpl Code", ProcessChainTemplLn.Code);
        ProcessChainLn.SetRange("Task Code", ProcessChainTemplLn."Task Code");
        if ProcessChainLn.FindFirst() then
            case ProcessChainLn.Status of
                ProcessChainLn.Status::Open:
                    if ProcessChainLn."Due Date" < Today() then
                        exit(1)
                    else
                        exit(4);
                ProcessChainLn.Status::Finished:
                    exit(2);
                ProcessChainLn.Status::Canceled:
                    exit(3);
            end
        else
            exit(0);
    end;

    /// <summary>
    /// [ProcessChain] Show Process Chain Tasks by Sales Person Purchaser and Date Filter
    /// </summary>
    /// <param name="ProcessChainHdr"></param>
    /// <param name="ProcessChainTemplLn"></param>
    procedure ShowStatusLnForProcessChainTaskAndProcessChainDocument(ProcessChainHdr: Record "Process Chain Hdr"; ProcessChainTemplLn: Record "Process Chain Templ Ln")
    var
        ProcessChainLn: Record "Process Chain Ln";
        PageManagement: Codeunit "Page Management";
    begin
        ProcessChainLn.Reset();
        ProcessChainLn.SetRange("Document No.", ProcessChainHdr."No.");
        ProcessChainLn.SetRange("Process Chain Tmpl Code", ProcessChainTemplLn.Code);
        ProcessChainLn.SetRange("Task Code", ProcessChainTemplLn."Task Code");
        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(ProcessChainLn), ProcessChainLn);
    end;

}
