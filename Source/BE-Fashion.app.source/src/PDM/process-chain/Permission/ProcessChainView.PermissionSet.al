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
permissionset 5079205 "Process Chain View"
{
    Assignable = true;
    Access = Public;
    Caption = 'Process Chain View', MaxLength = 30;
    Permissions =
                tabledata "Process Chain Task" = R,
                tabledata "Process Chain Templ Hdr" = R,
                tabledata "Process Chain Templ Ln" = R,
                tabledata "Process Chain Hdr" = R,
                tabledata "Process Chain Ln" = R,
                tabledata "Process Chain Hdr Tp As" = R,
                tabledata "Process Chain Cue" = R,
                tabledata "Process Chain Setup" = R;
}
