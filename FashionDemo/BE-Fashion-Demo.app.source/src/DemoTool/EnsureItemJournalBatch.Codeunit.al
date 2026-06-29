namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.DemoData.Foundation;
using Microsoft.DemoData.Inventory;
using Microsoft.DemoTool.Helpers;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Reports;
using Microsoft.Warehouse.Reports;

codeunit 5399174 "Ensure Item Journal Batch"
{
    Access = Internal;
    InherentEntitlements = X;
    InherentPermissions = X;
    Permissions =
        tabledata "Item Journal Batch" = ri,
        tabledata "Source Code Setup" = r;

    var
        FashionDefaultBatchDescriptionLbl: Label 'Default', MaxLength = 100;
        FashionDefaultBatchTok: Label 'DEFAULT', Locked = true, MaxLength = 10;
        FashionItemJournalDescriptionLbl: Label 'Item', MaxLength = 80;
        FashionItemJournalTemplateTok: Label 'ITEM', Locked = true, MaxLength = 10;

    procedure EnsureDefaultItemJournalBatch()
    var
        ContosoItem: Codeunit "Contoso Item";
        ContosoUtilities: Codeunit "Contoso Utilities";
        CreateItemJournalTemplate: Codeunit "Create Item Journal Template";
    begin
        CreateItemJournalTemplate.Run();
        ContosoItem.InsertItemJournalBatch(CreateItemJournalTemplate.ItemJournalTemplate(), ContosoUtilities.GetDefaultBatchNameLbl(), '');
        EnsureFashionDefaultItemJournalBatch();
    end;

    local procedure EnsureFashionDefaultItemJournalBatch()
    var
        ItemJournalBatch: Record "Item Journal Batch";
        SourceCodeSetup: Record "Source Code Setup";
        ContosoItem: Codeunit "Contoso Item";
        CreateNoSeries: Codeunit "Create No. Series";
        RecordNotFoundTok: Label 'Record not found: %1', Locked = true, MaxLength = 250;
    begin
        if not SourceCodeSetup.Get() then
            Error(RecordNotFoundTok, 'Source Code Setup');

        ContosoItem.InsertItemJournalTemplate(
            FashionItemJournalTemplateTok,
            FashionItemJournalDescriptionLbl,
            Enum::"Item Journal Template Type"::Item,
            false,
            SourceCodeSetup."Item Journal",
            Report::"Inventory Posting - Test",
            Page::"Item Journal",
            Report::"Item Register - Quantity",
            CreateNoSeries.ItemJournal(),
            Report::"Warehouse Register - Quantity"
        );

        if ItemJournalBatch.Get(FashionItemJournalTemplateTok, FashionDefaultBatchTok) then
            exit;

        ItemJournalBatch.Init();
        ItemJournalBatch.Validate("Journal Template Name", FashionItemJournalTemplateTok);
        ItemJournalBatch.SetupNewBatch();
        ItemJournalBatch.Validate(Name, FashionDefaultBatchTok);
        ItemJournalBatch.Validate(Description, FashionDefaultBatchDescriptionLbl);
        ItemJournalBatch.Insert(true);
    end;
}