namespace BeTerna.PDM.ProcessChain.Interface;
using BeTerna.PDM.ProcessChain.Document;
interface "I_Process Chain"
{
    Access = Public;

    // TODO Define if functions can have return values (f.e. booleans)
    procedure CreateProcessChain(SourceRecord: Variant; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)

    procedure OpenProcessChainList(SourceRecord: Variant)

    procedure CopyProcessChain(SourceRecord: Variant; TargetRecord: Variant)

    procedure ProcessChainExist(SourceRecord: Variant): Boolean

    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")
}