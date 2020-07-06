codeunit 5407827 T_14_Location_EH
{
    // beterna OST 12.01.18 Objekt angelegt
    // beterna KWE 16.08.2019 - "OnAfterModifyEvent_FN" LocationFunctions_LC verwendet
    //                        - "OnAfterDelete" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::Location, 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record Location; var xRec: Record Location; RunTrigger: Boolean)
    var
        LocationFunctions_LC: Codeunit "Location Functions";
    begin
        // beterna OST 12.01.18
        If RunTrigger then
            // Be-Commerce: Ping changes to Webshop
            LocationFunctions_LC.WebshopCallUpdateLocationFromLocation(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Location, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record Location; RunTrigger: Boolean)
    var
        LocationFunctions_LC: Codeunit "Location Functions";
    begin
        // beterna KWE 16.08.2019
        If RunTrigger then begin
            // NOS: Delete NOS Correction Factors
            LocationFunctions_LC.DeleteNOSCorrectionFactors(Rec);

            // NOS: Delete Replenishment Locations
            LocationFunctions_LC.DeleteReplenishmentLocations(Rec);
        end;
    end;
}

