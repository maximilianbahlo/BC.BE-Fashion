namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;
enumextension 5079220 "BET FN Feature Keys" extends "Feature Key"
{
    value(5079200; "BET FN Cancel Entries")
    {
        Caption = 'Cancel Entries';
        Implementation = "I Register Feature Key" = "Use Cancel Entries",
            "I Feature Key Data Upgrade" = "Use Cancel Entries";
    }
    value(5079201; "BET FN EDI ItemConversion FieldLength")
    {
        Caption = 'EDI ItemConversion FieldLength';
        Implementation = "I Register Feature Key" = "EDI ItemConversion FieldLength",
            "I Feature Key Data Upgrade" = "EDI ItemConversion FieldLength";
    }
    value(5079202; "BET FN Ingredient Content Fibre")
    {
        Caption = 'Ingredient Content Fibre';
        Implementation = "I Register Feature Key" = "Ingredient Content Fibre",
            "I Feature Key Data Upgrade" = "No Data Upgrade";
    }
    value(5079203; "BET FN Purchasing Blocked")
    {
        Caption = 'Purchasing Blocked';
        Implementation = "I Register Feature Key" = "Purchasing Blocked",
            "I Feature Key Data Upgrade" = "Purchasing Blocked";
    }
    value(5079299; "BET FN Shipping Station")
    {
        Caption = 'Shipping Station';
        Implementation = "I Register Feature Key" = "Shipping Station",
            "I Feature Key Data Upgrade" = "No Data Upgrade";
    }
    value(5079300; "BET FN EDI Partner Allocation Type")
    {
        Caption = 'EDI Partner Allocation Type';
        Implementation = "I Register Feature Key" = "EDI Partner Allocation Type",
            "I Feature Key Data Upgrade" = "EDI Partner Allocation Type";
    }
    value(5079301; "BET FN Cronus Warehouse Posting")
    {
        Caption = 'Cronus Warehouse Posting';
        Implementation = "I Register Feature Key" = "Cronus Warehouse Posting",
            "I Feature Key Data Upgrade" = "No Data Upgrade";
    }
    value(5079302; "BET FN Use Primary Key Values As Name")
    {
        Caption = 'Use Primary Key Values As Name';
        Implementation = "I Register Feature Key" = "UsePrimaryKeyValuesAsName",
            "I Feature Key Data Upgrade" = "No Data Upgrade";
    }
    value(5079303; "BET FN Use Active For Replenishment")
    {
        Caption = 'Use Active For Replenishment';
        Implementation = "I Register Feature Key" = "Use Active For Replenishment",
            "I Feature Key Data Upgrade" = "Use Active For Replenishment";
    }
}