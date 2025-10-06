namespace BeTerna.PDM.ProcessChain;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.Activitie;
using BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Setup;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
permissionset 5079355 "Process Chain Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'Process Chain Setup', MaxLength = 30;
    Permissions =
                tabledata "Process Chain Task" = RIDM,
                tabledata "Process Chain Templ Hdr" = RIDM,
                tabledata "Process Chain Templ Ln" = RIDM,
                tabledata "Process Chain Hdr" = RIDM,
                tabledata "Process Chain Ln" = RIDM,
                tabledata "Process Chain Hdr Tp As" = RIDM,
                tabledata "Process Chain Cue" = RIDM,
                tabledata "Process Chain Setup" = RIDM;
}
