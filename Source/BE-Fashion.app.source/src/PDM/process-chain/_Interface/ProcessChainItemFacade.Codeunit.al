namespace BeTerna.PDM.ProcessChain.Interface;
using Microsoft.Inventory.Item;
using BeTerna.PDM.ProcessChain.Document;
codeunit 5232628 "Process Chain Item Facade"
{
    Access = Internal;

    var
        ProcessChainItem: Codeunit "Process Chain Item";
        IProcessChain: Interface "I_Process Chain";


    procedure CreateProcessChain(SourceItem: Record Item; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)
    begin
        IProcessChain := ProcessChainItem;
        IProcessChain.CreateProcessChain(SourceItem, Confirm, OnlyIfNotExists, OpenPage);
    end;

    procedure OpenProcessChainList(SourceItem: Record Item)
    begin
        IProcessChain := ProcessChainItem;
        IProcessChain.OpenProcessChainList(SourceItem);
    end;

    procedure CopyProcessChain(CopyItemBuffer: Record "Copy Item Buffer"; SourceItem: Record Item; TargetItem: Record Item)
    begin
        if not CopyItemBuffer."BET FN Copy Process Chain" then
            exit;

        IProcessChain := ProcessChainItem;
        IProcessChain.CopyProcessChain(SourceItem, TargetItem);
    end;

    procedure ProcessChainExist(Item: Record Item): Boolean
    begin
        IProcessChain := ProcessChainItem;
        IProcessChain.ProcessChainExist(Item);
    end;

    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")
    begin
        IProcessChain := ProcessChainItem;
        IProcessChain.OpenSourceDocument(ProcessChainHdr);

    end;
}