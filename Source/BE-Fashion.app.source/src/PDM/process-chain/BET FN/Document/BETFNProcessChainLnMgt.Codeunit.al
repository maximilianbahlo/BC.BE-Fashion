namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Template;
using BeTerna.PDM.ProcessChain.Document;

codeunit 5232687 "BET FN Process Chain Ln Mgt"
{
    Access = Internal;

    procedure GetProcessChainTemplateLinesForProcessChain(var ProcessChainLn: Record "Process Chain Ln"; ProcessChainTemplLn: Record "Process Chain Templ Ln")
    begin
        ProcessChainLn."BET FN Sample Type" := ProcessChainTemplLn."BET FN Sample Type";
    end;
}
