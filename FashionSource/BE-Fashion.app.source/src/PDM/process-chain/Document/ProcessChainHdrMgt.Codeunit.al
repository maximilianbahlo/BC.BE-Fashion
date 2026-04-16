namespace BeTerna.PDM.ProcessChain.Document;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using Microsoft.Utilities;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5138646 "Process Chain Hdr Mgt"
{
    Access = Public;
    Permissions =
        tabledata Item = r,
        tabledata "Purchase Header" = r;

    /// <summary>
    /// [ProcessChain] Open Source Document for Process Chain Header
    /// </summary>
    /// <param name="ProcessChainHdr"></param>
    procedure OpenSourceDocumentForProcessChainHdr(ProcessChainHdr: Record "Process Chain Hdr")
    var
        Item: Record Item;
        PurchaseHeader: Record "Purchase Header";
        PageManagement: Codeunit "Page Management";

    begin
        case ProcessChainHdr."Source Type" of
            Database::Item:
                begin
                    if not Item.Get(ProcessChainHdr."Source No.") then
                        exit;
                    Page.Run(Page::"BET FN Model Card", Item);
                end;
            Database::"Purchase Header":

                begin
                    if not PurchaseHeader.Get(ProcessChainHdr."Source Subtype", ProcessChainHdr."Source No.") then
                        exit;
                    PageManagement.PageRun(PurchaseHeader);
                end;
        end;
    end;
}



