namespace BeTerna.Fashion.Demo;

using Microsoft.Foundation.Address;
codeunit 5241278 "ISO Code Change"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Table, Database::"Country/Region", OnBeforeValidateEvent, "ISO Code", false, false)] //TODO : change only temporarily until MS changes the standard behavior
    local procedure "Country/Region_OnBeforeValidateEvent_ISO Code"(var Rec: Record "Country/Region")
    begin
        // TODO issue on github: https://github.com/microsoft/ALAppExtensions/issues/29496
        //  Northern Ireland (NI) should use XI instead of GB to avoid duplicate ISO code validation
        if (Rec.Code = 'NI') and (Rec."ISO Code" = 'GB') then
            Rec."ISO Code" := 'XI';
    end;
}