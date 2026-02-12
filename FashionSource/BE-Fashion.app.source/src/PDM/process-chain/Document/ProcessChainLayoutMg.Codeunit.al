namespace BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5138655 "Process Chain Layout Mg"
{
    Access = Public;

    /// <summary>
    /// [ProcessChain] Emphasize Task Code, Description, Start Date and Due Date in Process Chain Task List
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="TaskCodeEmphasize"></param>
    procedure ProcessChainTaskCodeOnFormat(ProcessChainLn: Record "Process Chain Ln"; var TaskCodeEmphasize: Boolean)
    begin
        TaskCodeEmphasize := ProcessChainLn."Manual Start Date" or ProcessChainLn."Manual Due Date";
    end;

    /// <summary>
    /// [ProcessChain] Emphasize Task Code, Description, Start Date and Due Date in Process Chain Task List
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="DescriptionEmphasize"></param>
    procedure ProcessChainDescriptionOnFormat(ProcessChainLn: Record "Process Chain Ln"; var DescriptionEmphasize: Boolean)
    begin
        DescriptionEmphasize := ProcessChainLn."Manual Start Date" or ProcessChainLn."Manual Due Date"
    end;
    /// <summary>
    /// [ProcessChain] Emphasize Task Code, Description, Start Date and Due Date in Process Chain Task List
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="StartDateEmphasize"></param>
    procedure ProcessChainStartDateOnFormat(ProcessChainLn: Record "Process Chain Ln"; var StartDateEmphasize: Boolean)
    begin
        StartDateEmphasize := ProcessChainLn."Manual Start Date";
    end;

    /// <summary>
    /// [ProcessChain] Emphasize Task Code, Description, Start Date and Due Date in Process Chain Task List
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="DueDateEmphasize"></param>
    procedure ProcessChainDueDateOnFormat(ProcessChainLn: Record "Process Chain Ln"; var DueDateEmphasize: Boolean)
    begin
        //"Due DateAttention" := ("Due Date" < WorkDate()) and (Status = Status::Open)
        DueDateEmphasize := ProcessChainLn."Manual Due Date";
    end;
}
