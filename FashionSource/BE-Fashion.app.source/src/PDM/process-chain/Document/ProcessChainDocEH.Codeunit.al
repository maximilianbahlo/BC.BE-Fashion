namespace BeTerna.PDM.ProcessChain.Document;
using Microsoft.Foundation.Calendar;

/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
codeunit 5232603 "Process Chain Doc EH"
{
    Access = Public;
    Permissions = tabledata "Process Chain Hdr" = r;

    [EventSubscriber(ObjectType::Table, Database::"Customized Calendar Change", OnAfterCalcCalendarCode, '', false, false)]
    local procedure CustomizedCalendarChange_OnAfterCalcCalendarCode(var CustomizedCalendarChange: Record "Customized Calendar Change")
    var
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        case CustomizedCalendarChange."Source Type" of
            CustomizedCalendarChange."Source Type"::"BET FN Process Chain Hdr":
                if ProcessChainHdr.Get(CustomizedCalendarChange."Source Code") and (ProcessChainHdr."Base Calendar Code" <> '') then
                    CustomizedCalendarChange."Base Calendar Code" := ProcessChainHdr."Base Calendar Code"
        end;
    end;

}
