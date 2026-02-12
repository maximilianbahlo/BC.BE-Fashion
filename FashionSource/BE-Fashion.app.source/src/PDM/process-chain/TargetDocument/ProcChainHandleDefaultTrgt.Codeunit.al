namespace BeTerna.PDM.ProcessChain.TargetDocument;
using BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5232609 "Proc Chain Handle Default Trgt" implements "IProc Chain Handle Trg Doc"
{
    Access = Internal;
    trigger OnRun()
    begin

    end;

    /// <summary>
    /// This interface is used to create a target document for the process chain.
    /// </summary>
    /// <param name="ProcessChainLn"></param>
    /// <param name="CreateTrgDoc"></param>
    /// <param name="OpenTrgDoc"></param>
    procedure HandleTargetDocument(var ProcessChainLn: Record "Process Chain Ln"; CreateTrgDoc: Boolean; OpenTrgDoc: Boolean)
    var
        DefaultTargetDocumentNotImplementedErr: Label 'Default Target Document is not implemented.';
    begin
        Error(DefaultTargetDocumentNotImplementedErr);
    end;

}
