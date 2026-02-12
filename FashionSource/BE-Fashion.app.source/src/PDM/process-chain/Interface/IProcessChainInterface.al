namespace BeTerna.PDM.ProcessChain.Interface;
using BeTerna.PDM.ProcessChain.Document;

#pragma warning disable AA0215

interface "I_Process Chain"
{
    Access = Public;
    ObsoleteReason = 'Use I_Process Chains instead';
    ObsoleteState = Pending;
    ObsoleteTag = '28.0';

    // TODO Define if functions can have return values (f.e. booleans)
    procedure CreateProcessChain(SourceRecord: Variant; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)

    procedure OpenProcessChainList(SourceRecord: Variant)

    procedure CopyProcessChain(SourceRecord: Variant; TargetRecord: Variant)

    procedure ProcessChainExist(SourceRecord: Variant): Boolean

    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")
}