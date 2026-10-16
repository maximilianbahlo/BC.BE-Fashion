namespace BeTerna.Fashion.Foundation.Extensions.CronusEventHandler;

using Microsoft.Pricing.PriceList;

/// <summary>
/// [cronus-table-extensions]
/// Modules: [price-calculation]
/// </summary>
codeunit 5581079 T7001PriceListLineEH
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Price List Line", OnBeforeCopyFilteredLinesToTemporaryBuffer, '', false, false)]
    local procedure PriceListLine_OnBeforeCopyFilteredLinesToTemporaryBuffer(var Sender: Record "Price List Line"; var PriceListLine: Record "Price List Line"; var TempPriceListLine: Record "Price List Line" temporary; var Copied: Boolean; var IsHandled: Boolean)
    begin
        if IsHandled then
            exit;

        PriceListLine.SetCurrentKey("Asset No.", "Source No.", "Asset Type", "Source Type", "Variant Code", Status, "Price Type", "Amount Type", "Source Group", "Currency Code", "Starting Date", "Ending Date", "Unit of Measure Code");
    end;

}
