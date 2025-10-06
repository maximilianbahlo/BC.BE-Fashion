namespace BeTerna.PDM.ProcessChain.Interface;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Item;
using BeTerna.PDM.ProcessChain.Document;
codeunit 5079274 "Process Chain Purch Facade"
{
    Access = Internal;

    var
        ProcessChainPurchase: Codeunit "Process Chain Purchase";
        IProcessChain: Interface "I_Process Chain";

    procedure CreateProcessChain(SourcePurchaseHeader: Record "Purchase Header"; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)
    begin
        IProcessChain := ProcessChainPurchase;
        IProcessChain.CreateProcessChain(SourcePurchaseHeader, Confirm, OnlyIfNotExists, OpenPage);
    end;

    procedure OpenProcessChainList(SourcePurchaseHeader: Record "Purchase Header")
    begin
        IProcessChain := ProcessChainPurchase;
        IProcessChain.OpenProcessChainList(SourcePurchaseHeader);
    end;

    procedure CopyProcessChain(CopyItemBuffer: Record "Copy Item Buffer"; SourcePurchaseHeader: Record "Purchase Header"; TargetItem: Record Item)
    begin
        exit;
    end;

    procedure ProcessChainExist(SourcePurchaseHeader: Record "Purchase Header"): Boolean
    begin
        IProcessChain := ProcessChainPurchase;
        IProcessChain.ProcessChainExist(SourcePurchaseHeader);
    end;

    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")
    begin
        IProcessChain := ProcessChainPurchase;
        IProcessChain.OpenSourceDocument(ProcessChainHdr);

    end;
}
