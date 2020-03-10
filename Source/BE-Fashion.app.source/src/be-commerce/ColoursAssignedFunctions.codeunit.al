codeunit 5232578 "Colours Assigned Functions"
{
    procedure WebshopCallUpdateItemFromColour_FN(var Rec: Record "Colours Assigned"; var xRec: Record "Colours Assigned");
    var
        WebshopMgt: Codeunit "Webshop Mgt.";
    begin
        // beterna CLI 06.03.20...
        // beterna OST 12.01.18
        If Rec.IsTemporary() then
            exit;

        WebshopMgt.CallUpdateItemFromColour(Rec,xRec,'');  // BE-Commerce
        // ...beterna CLI 06.03.20
    end;
}