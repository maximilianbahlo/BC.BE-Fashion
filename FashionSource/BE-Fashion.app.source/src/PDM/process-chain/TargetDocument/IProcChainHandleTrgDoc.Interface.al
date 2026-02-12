namespace BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
interface "IProc Chain Handle Trg Doc"
{
    /// <summary>
    /// This interface is used to create a target document for the process chain.
    /// </summary>
    procedure HandleTargetDocument(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean);
}
