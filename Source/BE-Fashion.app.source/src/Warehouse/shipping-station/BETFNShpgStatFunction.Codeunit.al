codeunit 5079498 "BET FN Shpg Stat Function"
{
    Access = Internal;
    
    internal procedure CheckShippingStationFeature()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            Error('Shipping Station feature is not enabled.');
    end;
}