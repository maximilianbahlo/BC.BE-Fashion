namespace BeTerna.Fashion.Inventory.ItemCorrection;

using BeTerna.Core.FeatureKey;

enumextension 5594262 "Item Corr. Feature Keys" extends "Feature Key"
{
    value(5594262; "BET FN Item Correction")
    {
        Caption = 'Item Correction';
        Implementation = "I Register Feature Key" = "Use Item Correction",
            "I Feature Key Data Upgrade" = "Use Item Correction";
    }
}

