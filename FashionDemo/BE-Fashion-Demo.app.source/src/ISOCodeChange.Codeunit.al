namespace BeTerna.Fashion.Demo;

using Microsoft.Foundation.Address;

codeunit 5240961 "ISO Code Change"
{
    Access = Internal;
    Permissions =
        tabledata "Country/Region" = RIMD;

    [EventSubscriber(ObjectType::Table, Database::"Country/Region", OnBeforeValidateEvent, "ISO Code", false, false)] //TODO : change only temporarily until MS changes the standard behavior
    local procedure OnBeforeValidateISOCode(var Rec: Record "Country/Region"; var xRec: Record "Country/Region"; CurrFieldNo: Integer)
    begin
        // TODO issue on github: https://github.com/microsoft/ALAppExtensions/issues/29496
        //  Northern Ireland (NI) should use XI instead of GB to avoid duplicate ISO code validation
        if (Rec.Code = 'NI') and (Rec."ISO Code" = 'GB') then
            Rec."ISO Code" := 'XI';
    end;
}