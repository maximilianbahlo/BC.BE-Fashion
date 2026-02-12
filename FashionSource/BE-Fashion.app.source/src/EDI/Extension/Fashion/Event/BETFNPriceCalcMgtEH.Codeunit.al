codeunit 5232659 "BET FN Price Calc. Mgt EH"
{
    Access = Internal;
    Permissions = tabledata "BET FN IN PRICAT Header" = r,
                      tabledata "BET FN IN PRICAT Line" = r;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Price Calculation Mgt", OnLookupBETFNPriceListSourceType, '', false, false)]
    local procedure "BET FN Price Calculation Mgt_OnLookupBETFNPriceListSourceType"(SourceType: Enum "BET FN Price List Source Type"; SourceID: Guid)
    var
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        PageManagement: Codeunit "Page Management";
    begin
        // [edi]
        case SourceType of
            SourceType::"IN PRICAT":
                if BETFNINPRICATLine.GetBySystemId(SourceID) then begin
                    BETFNINPRICATHeader.Get(BETFNINPRICATLine."Document No.");
                    PageManagement.PageRun(BETFNINPRICATHeader);
                    exit;
                end;
        end;
    end;
}