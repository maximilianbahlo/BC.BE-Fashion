namespace BeTerna.PDM.ProcessChain.Interface;
using BeTerna.pdm.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Setup;
using Microsoft.Inventory.Item;
using System.Utilities;

codeunit 5407542 "Process Chain Item" implements "I Process Chain"
{
    Access = Internal;
    Permissions =
        tabledata Item = r,
        tabledata "Process Chain Hdr" = rim,
        tabledata "Process Chain Hdr Tp As" = ri,
        tabledata "Process Chain Ln" = ri;

    procedure CreateProcessChain(SourceRecord: Variant; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        Item: Record Item;
        ProcessChainFacade: Codeunit "Process Chain Facade";
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmLbl: Label 'Create Process Chain for Item %1. Continue?', Comment = '%1 = Item No. 2';
    begin
        SetItem(Item, SourceRecord);

        if Confirm then
            if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmLbl, Item."No. 2"), true) then
                exit;

        if OnlyIfNotExists then begin
            ProcessChainHdr.Reset();
            ProcessChainHdr.SetCurrentKey("Source No.", "Source Subtype", "Source Line No.", "Source Type");
            ProcessChainHdr.SetRange("Source Type", Database::Item);
            ProcessChainHdr.SetRange("Source No.", Item."No.");
            ProcessChainHdr.SetRange("Source Subtype", 0);
            ProcessChainHdr.SetRange("Source Line No.", 0);
            if not ProcessChainHdr.IsEmpty() then begin
                if OpenPage then
                    OpenProcessChainList(Item);
                exit;
            end;
        end;

        ProcessChainHdr.Init();
        ProcessChainHdr."Source Type" := Database::Item;
        ProcessChainHdr."Source No." := Item."No.";
        ProcessChainHdr."Source Subtype" := 0;
        ProcessChainHdr."Source Line No." := 0;
        ProcessChainHdr."Description" := CopyStr(Item.Description, 1, MaxStrLen((ProcessChainHdr.Description)));

        if ProcessChainFacade.IsSameProcessChainForItemAndPO() then
            ProcessChainHdr."Item No." := Item."No.";

        ProcessChainHdr.Insert(true);
        if OpenPage then
            OpenProcessChainList(Item);
    end;

    procedure OpenProcessChainList(SourceRecord: Variant)
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        Item: Record Item;
        ProcessChainFacade: Codeunit "Process Chain Facade";
    begin
        SetItem(Item, SourceRecord);

        ProcessChainHdr.Reset();
        ProcessChainHdr.SetCurrentKey("Source No.", "Source Subtype", "Source Line No.", "Source Type");

        if ProcessChainFacade.IsSameProcessChainForItemAndPO() then
            // Filter by Item No. to include Process Chains from Purchase Orders
            ProcessChainHdr.SetRange("Item No.", Item."No.")
        else begin
            // Filter by Source Type and Source No. (Item only)
            ProcessChainHdr.SetRange("Source Type", Database::Item);
            ProcessChainHdr.SetRange("Source No.", Item."No.");
            ProcessChainHdr.SetRange("Source Subtype", 0);
            ProcessChainHdr.SetRange("Source Line No.", 0);
        end;

        Page.Run(Page::"Process Chain Hdr List", ProcessChainHdr);
    end;

    procedure CopyProcessChain(SourceRecord: Variant; TargetRecord: Variant)
    var
        SourceItem: Record Item;
        TargetItem: Record Item;
        ProcessChainHdrSource: Record "Process Chain Hdr";
        ProcessChainHdrTarget: Record "Process Chain Hdr";
        ProcessChainLnSource: Record "Process Chain Ln";
        ProcessChainLnTarget: Record "Process Chain Ln";
        ProcessChainHdrTpAsSource: Record "Process Chain Hdr Tp As";
        ProcessChainHdrTpAsTarget: Record "Process Chain Hdr Tp As";
    begin
        SetItem(SourceItem, SourceRecord);
        SetItem(TargetItem, TargetRecord);

        ProcessChainHdrSource.Reset();
        ProcessChainHdrSource.SetCurrentKey("Source Type", "Source No.");
        ProcessChainHdrSource.SetRange("Source Type", Database::Item);
        ProcessChainHdrSource.SetRange("Source No.", SourceItem."No.");
        if ProcessChainHdrSource.FindSet() then
            repeat
                ProcessChainHdrTarget.Init();
                ProcessChainHdrTarget."No." := '';
                ProcessChainHdrTarget.Insert(true);

                ProcessChainHdrTarget."Source Type" := Database::Item;
                ProcessChainHdrTarget.Validate("Source No.", TargetItem."No.");
                ProcessChainHdrTarget."Base Calendar Code" := ProcessChainHdrSource."Base Calendar Code";
                ProcessChainHdrTarget."Date Calculation Direction" := ProcessChainHdrSource."Date Calculation Direction";
                ProcessChainHdrTarget."Task Sequence" := ProcessChainHdrSource."Task Sequence";
                ProcessChainHdrTarget.Modify();

                ProcessChainHdrTpAsSource.Reset();
                ProcessChainHdrTpAsSource.SetRange("Document No.", ProcessChainHdrSource."No.");
                if ProcessChainHdrTpAsSource.FindSet(true) then
                    repeat
                        ProcessChainHdrTpAsTarget.Init();
                        ProcessChainHdrTpAsTarget := ProcessChainHdrTpAsSource;
                        ProcessChainHdrTpAsTarget."Document No." := ProcessChainHdrTarget."No.";
                        ProcessChainHdrTpAsTarget.Insert(true);
                    until ProcessChainHdrTpAsSource.Next() = 0;

                ProcessChainLnSource.Reset();
                ProcessChainLnSource.SetRange("Document No.", ProcessChainHdrSource."No.");
                if ProcessChainLnSource.FindSet(true) then
                    repeat
                        ProcessChainLnTarget.Init();
                        ProcessChainLnTarget := ProcessChainLnSource;
                        ProcessChainLnTarget."Document No." := ProcessChainHdrTarget."No.";
                        ProcessChainLnTarget."Confirmed Date" := 0D;
                        ProcessChainLnTarget."Due Date" := 0D;
                        ProcessChainLnTarget."Start Date" := 0D;
                        ProcessChainLnTarget.Status := ProcessChainLnTarget.Status::Open;
                        ProcessChainLnTarget.Insert(true);
                    until ProcessChainLnSource.Next() = 0;
            until ProcessChainHdrSource.Next() = 0;
    end;

    procedure ProcessChainExist(SourceRecord: Variant): Boolean
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        Item: Record Item;
        ProcessChainFacade: Codeunit "Process Chain Facade";
    begin
        SetItem(Item, SourceRecord);

        ProcessChainHdr.Reset();
        ProcessChainHdr.SetCurrentKey("Source No.", "Source Subtype", "Source Line No.", "Source Type");

        if ProcessChainFacade.IsSameProcessChainForItemAndPO() then
            // Filter by Item No. to include Process Chains from Purchase Orders
            ProcessChainHdr.SetRange("Item No.", Item."No.")
        else begin
            // Filter by Source Type and Source No. (Item only)
            ProcessChainHdr.SetRange("Source Type", Database::Item);
            ProcessChainHdr.SetRange("Source No.", Item."No.");
            ProcessChainHdr.SetRange("Source Subtype", 0);
            ProcessChainHdr.SetRange("Source Line No.", 0);
        end;
        exit(not ProcessChainHdr.IsEmpty());
    end;

    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")
    var
        Item: Record Item;
    begin
        if not Item.Get(ProcessChainHdr."Source No.") then
            exit;

        Page.Run(Page::"BET FN Model Card", Item);
    end;

    procedure SetItemNoForProcessChainLn(ProcessChainHdr: Record "Process Chain Hdr"; var ProcessChainLn: Record "Process Chain Ln")
    var
        Item: Record Item;
    begin
        if ProcessChainLn."Receiver Type" = ProcessChainLn."Receiver Type"::" " then
            exit;

        // For Item source, return the Item No. from Source No.
        ProcessChainLn."Item No." := ProcessChainHdr."Source No.";

        if ProcessChainLn."Receiver Type" = ProcessChainLn."Receiver Type"::"Vendor Purchase Order" then
            if Item.Get(ProcessChainHdr."Source No.") then
                ProcessChainLn.Validate("Receiver", Item."Vendor No.");
    end;

    #region helpers
    local procedure SetItem(var Item: Record Item; SourceRecord: Variant)
    begin
        Item := SourceRecord;
    end;
    #endregion
}
