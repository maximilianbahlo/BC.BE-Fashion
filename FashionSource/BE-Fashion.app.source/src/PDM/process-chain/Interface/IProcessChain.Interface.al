namespace BeTerna.PDM.ProcessChain.Interface;
using BeTerna.PDM.ProcessChain.Document;

interface "I Process Chain"
{
    Access = Public;

    procedure CreateProcessChain(SourceRecord: Variant; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)

    procedure OpenProcessChainList(SourceRecord: Variant)

    procedure CopyProcessChain(SourceRecord: Variant; TargetRecord: Variant)

    procedure ProcessChainExist(SourceRecord: Variant): Boolean

    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")

    procedure SetItemNoForProcessChainLn(ProcessChainHdr: Record "Process Chain Hdr"; var ProcessChainLn: Record "Process Chain Ln")
}
