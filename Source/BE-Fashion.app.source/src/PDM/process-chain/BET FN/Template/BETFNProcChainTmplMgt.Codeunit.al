namespace BEFashion.app.source.BEFashion.app.source;
using BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Task;

codeunit 5232683 "BET FN Proc Chain Tmpl Mgt"
{
    Access = Internal;

    procedure GetTaskValuesForProcessChainTmplLine(var ProcessChainTemplLn: Record "Process Chain Templ Ln"; ProcessChainTask: Record "Process Chain Task")
    var
    begin
        ProcessChainTemplLn.Validate("BET FN Sample Type", ProcessChainTask."BET FN Sample Type");
    end;
}
