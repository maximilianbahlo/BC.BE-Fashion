namespace BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
interface "IProc Chain Handle Trg Doc"
{
    Access = Public;
    /// <summary>
    /// This interface is used to create a target document for the process chain.
    /// </summary>
    /// <param name="ProcessChainLn">The process chain line for which the target document should be created.</param>
    /// <param name="CreateTrgDoc">Specifies whether the target document should be created.</param>
    /// <param name="OpenTrgDoc">Specifies whether the target document should be opened after creation.</param>
    procedure HandleTargetDocument(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean);
}
