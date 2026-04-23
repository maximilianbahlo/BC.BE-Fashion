namespace BeTerna.PDM.ProcessChain.Interface;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;

codeunit 5232629 "Process Chain Facade"
{
    Access = Public;
    InherentPermissions = X;
    Permissions =
        tabledata "Process Chain Hdr" = r,
        tabledata "Process Chain Setup" = r;

    var
        ProcessChainItem: Codeunit "Process Chain Item";
        ProcessChainPurchase: Codeunit "Process Chain Purchase";
        IProcessChains: Interface "I Process Chain";

    procedure CreateProcessChain(SourceRecord: Variant; Confirm: Boolean; OnlyIfNotExists: Boolean; OpenPage: Boolean)
    begin
        IProcessChains := GetImplementation(SourceRecord);
        IProcessChains.CreateProcessChain(SourceRecord, Confirm, OnlyIfNotExists, OpenPage);
    end;

    procedure OpenProcessChainList(SourceRecord: Variant)
    begin
        IProcessChains := GetImplementation(SourceRecord);
        IProcessChains.OpenProcessChainList(SourceRecord);
    end;

    procedure CopyProcessChain(CopyItemBuffer: Record "Copy Item Buffer"; SourceRecord: Variant; TargetRecord: Variant)
    begin
        if not CopyItemBuffer."BET FN Copy Process Chain" then
            exit;

        IProcessChains := GetImplementation(SourceRecord);
        IProcessChains.CopyProcessChain(SourceRecord, TargetRecord);
    end;

    procedure ProcessChainExist(SourceRecord: Variant): Boolean
    begin
        IProcessChains := GetImplementation(SourceRecord);
        exit(IProcessChains.ProcessChainExist(SourceRecord));
    end;

    procedure OpenSourceDocument(ProcessChainHdr: Record "Process Chain Hdr")
    begin
        case ProcessChainHdr."Source Type" of
            Database::Item:
                begin
                    IProcessChains := ProcessChainItem;
                    IProcessChains.OpenSourceDocument(ProcessChainHdr);
                end;
            Database::"Purchase Header":
                begin
                    IProcessChains := ProcessChainPurchase;
                    IProcessChains.OpenSourceDocument(ProcessChainHdr);
                end;
        end;
    end;

    procedure SetItemNoForProcessChainLn(ProcessChainHdr: Record "Process Chain Hdr"; var ProcessChainLn: Record "Process Chain Ln")
    begin
        IProcessChains := GetImplementationBySourceType(ProcessChainHdr."Source Type");
        IProcessChains.SetItemNoForProcessChainLn(ProcessChainHdr, ProcessChainLn);
    end;

    procedure IsSameProcessChainForItemAndPO(): Boolean
    var
        ProcessChainSetup: Record "Process Chain Setup";
    begin
        if not ProcessChainSetup.Get() then
            exit(false);
        exit(ProcessChainSetup."Show PO Proc. Chain on Item");
    end;

    local procedure GetImplementation(SourceRecord: Variant): Interface "I Process Chain"
    var
        RecRef: RecordRef;
        ProcessChainImpl: Interface "I Process Chain";
        IsHandled: Boolean;
        UnsupportedRecordTypeErr: Label 'No Process Chain implementation found for record type %1. Use OnBeforeGetImplementation event to add support for custom record types.', Comment = '%1 = Table No.';
    begin
        RecRef.GetTable(SourceRecord);
        case RecRef.Number() of
            Database::Item:
                exit(ProcessChainItem);
            Database::"Purchase Header":
                exit(ProcessChainPurchase);
            else begin
                OnBeforeGetImplementation(SourceRecord, RecRef.Number(), ProcessChainImpl, IsHandled);
                if IsHandled then
                    exit(ProcessChainImpl);
                Error(UnsupportedRecordTypeErr, RecRef.Number());
            end;
        end;
    end;

    local procedure GetImplementationBySourceType(SourceType: Integer): Interface "I Process Chain"
    var
        ProcessChainImpl: Interface "I Process Chain";
        IsHandled: Boolean;
        UnsupportedRecordTypeErr: Label 'No Process Chain implementation found for source type %1. Use OnBeforeGetImplementationBySourceType event to add support for custom source types.', Comment = '%1 = Table No.';
    begin
        case SourceType of
            Database::Item:
                exit(ProcessChainItem);
            Database::"Purchase Header":
                exit(ProcessChainPurchase);
            else begin
                OnBeforeGetImplementationBySourceType(SourceType, ProcessChainImpl, IsHandled);
                if IsHandled then
                    exit(ProcessChainImpl);
                Error(UnsupportedRecordTypeErr, SourceType);
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetImplementation(SourceRecord: Variant; SourceTableNo: Integer; var ProcessChainImpl: Interface "I Process Chain"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetImplementationBySourceType(SourceType: Integer; var ProcessChainImpl: Interface "I Process Chain"; var IsHandled: Boolean)
    begin
    end;
}
