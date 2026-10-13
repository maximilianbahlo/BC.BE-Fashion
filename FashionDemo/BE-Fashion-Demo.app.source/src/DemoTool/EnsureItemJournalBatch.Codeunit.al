namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.DemoData.Inventory;
using Microsoft.DemoTool.Helpers;

codeunit 5399174 "Ensure Item Journal Batch"
{
    Access = Internal;
    InherentEntitlements = X;
    InherentPermissions = X;

    procedure EnsureDefaultItemJournalBatch()
    var
        ContosoItem: Codeunit "Contoso Item";
        ContosoUtilities: Codeunit "Contoso Utilities";
        CreateItemJournalTemplate: Codeunit "Create Item Journal Template";
    begin
        CreateItemJournalTemplate.Run();
        ContosoItem.InsertItemJournalBatch(CreateItemJournalTemplate.ItemJournalTemplate(), ContosoUtilities.GetDefaultBatchNameLbl(), '');
    end;
}