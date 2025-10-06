namespace BeTerna.PDM.ProcessChain.Interface;
using Microsoft.Purchases.Document;
using System.Utilities;
using BeTerna.PDM.ProcessChain.Document;
using Microsoft.Utilities;

codeunit 5407551 "Process Chain Purchase" implements "I_Process Chain"
{
    Access = Internal;
    Permissions =
        tabledata "Process Chain Hdr" = ri,
        tabledata "Purchase Header" = r;

    procedure CreateProcessChain(SourceRecord: Variant; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        PurchaseHeader: Record "Purchase Header";
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmLbl: Label 'Create Process Chain for Purch. Order %1. Continue?', Comment = '%1 = Document No.';
    begin
        SetPurchaseHeader(PurchaseHeader, SourceRecord);

        if OnlyIfNotExists then begin
            ProcessChainHdr.Reset();
            ProcessChainHdr.SetCurrentKey("Source No.", "Source Subtype", "Source Line No.", "Source Type");
            ProcessChainHdr.SetRange("Source Type", Database::"Purchase Header");
            ProcessChainHdr.SetRange("Source Subtype", PurchaseHeader."Document Type");
            ProcessChainHdr.SetRange("Source No.", PurchaseHeader."No.");
            ProcessChainHdr.SetRange("Source Line No.", 0);
            if ProcessChainHdr.IsEmpty() then begin
                if Confirm then
                    if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmLbl, PurchaseHeader."No."), true) then
                        exit;
                ProcessChainHdr.Init();
                ProcessChainHdr."Source Type" := Database::"Purchase Header";
#pragma warning disable AL0603
                ProcessChainHdr."Source Subtype" := PurchaseHeader."Document Type";
#pragma warning restore AL0603
                ProcessChainHdr."Source No." := PurchaseHeader."No.";
                ProcessChainHdr."Source Line No." := 0;
                ProcessChainHdr."Description" := CopyStr(PurchaseHeader."Buy-from Vendor Name", 1, MaxStrLen((ProcessChainHdr.Description)));
                ProcessChainHdr.Insert(true);
            end;

            if OpenPage then
                OpenProcessChainList(PurchaseHeader);
        end;

    end;

    procedure OpenProcessChainList(SourceRecord: Variant)
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        PurchaseHeader: Record "Purchase Header";
    begin
        SetPurchaseHeader(PurchaseHeader, SourceRecord);

        ProcessChainHdr.Reset();
        ProcessChainHdr.SetCurrentKey("Source No.", "Source Subtype", "Source Line No.", "Source Type");
        ProcessChainHdr.SetRange("Source Type", Database::"Purchase Header");
        ProcessChainHdr.SetRange("Source Subtype", PurchaseHeader."Document Type");
        ProcessChainHdr.SetRange("Source No.", PurchaseHeader."No.");
        ProcessChainHdr.SetRange("Source Line No.", 0);
        Page.Run(Page::"Process Chain Hdr List", ProcessChainHdr);
    end;

    procedure CopyProcessChain(SourceRecord: Variant; TargetRecord: Variant)
    begin
        ;
    end;

    procedure ProcessChainExist(SourceRecord: Variant): Boolean
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        PurchaseHeader: Record "Purchase Header";
    begin
        SetPurchaseHeader(PurchaseHeader, SourceRecord);

        ProcessChainHdr.Reset();
        ProcessChainHdr.SetCurrentKey("Source No.", "Source Subtype", "Source Line No.", "Source Type");
        ProcessChainHdr.SetRange("Source Type", Database::"Purchase Header");
        ProcessChainHdr.SetRange("Source Subtype", PurchaseHeader."Document Type");
        ProcessChainHdr.SetRange("Source No.", PurchaseHeader."No.");
        ProcessChainHdr.SetRange("Source Line No.", 0);
        exit(not ProcessChainHdr.IsEmpty());
    end;

    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")
    var
        PurchaseHeader: Record "Purchase Header";
        PageManagement: Codeunit "Page Management";
    begin
        if not PurchaseHeader.Get(ProcessChainHdr."Source Subtype", ProcessChainHdr."Source No.") then
            exit;
        PageManagement.PageRun(PurchaseHeader);
    end;


    #region Helpers
    local procedure SetPurchaseHeader(var PurchaseHeader: Record "Purchase Header"; SourceRecord: Variant)
    begin
        PurchaseHeader := SourceRecord
    end;
    #endregion
}