namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;

codeunit 5407572 "BET FN Feature Key Mig"
{
    Access = Internal;

    var
        ItemCorrectionFunctionTok: Label 'Item Correction (Fashion).', Locked = true;

    procedure IsCronusWhseShipmentPostingEnabled() FeatureEnabled: Boolean
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Cronus Warehouse Posting");
    end;

    procedure IsCronusEDIFieldLengthEnabled() FeatureEnabled: Boolean
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN EDI ItemConversion FieldLength");
    end;

    procedure IsIngredientContentFibreEnabled() FeatureEnabled: Boolean
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Ingredient Content Fibre");
    end;

    procedure IsPurchasingBlockedEnabled() FeatureEnabled: Boolean
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Purchasing Blocked");
    end;

    procedure IsShippingStationEnabled() FeatureEnabled: Boolean
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Shipping Station");
    end;

    procedure IsEDIPtnrAllocTypeEnumEnabled() FeatureEnabled: Boolean
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN EDI Partner Allocation Type");
    end;

    procedure IsCancelEntryEnabled() FeatureEnabled: Boolean
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Cancel Entries");
    end;

    procedure IsItemCorrectionEnabled() FeatureEnabled: Boolean
    var
        FeatureKey: Record "Feature Key";
    begin
        FeatureKey.SetRange(Function, ItemCorrectionFunctionTok);
        FeatureKey.SetRange(Status, FeatureKey.Status::Enabled);
        FeatureEnabled := not FeatureKey.IsEmpty();
    end;

}