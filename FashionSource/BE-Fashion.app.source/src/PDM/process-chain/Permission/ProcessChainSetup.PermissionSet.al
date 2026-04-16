namespace BeTerna.PDM.ProcessChain;
using BeTerna.PDM.ProcessChain.Activitie;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Setup;
using BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.Template;

permissionset 5079355 "Process Chain Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'Process Chain Setup', MaxLength = 30;
    Permissions =
                tabledata "Process Chain Task" = RIMD,
                tabledata "Process Chain Templ Hdr" = RIMD,
                tabledata "Process Chain Templ Ln" = RIMD,
                tabledata "Process Chain Hdr" = RIMD,
                tabledata "Process Chain Ln" = RIMD,
                tabledata "Process Chain Hdr Tp As" = RIMD,
                tabledata "Process Chain Cue" = RIMD,
                tabledata "Process Chain Setup" = RIMD;
}
