namespace BeTerna.Fashion.WAIRConnector;

#pragma warning disable AL0432
tableextension 5241097 CollectionThemesExt extends "BET FN Collection Themes"
#pragma warning restore AL0432
{
    fields
    {
        field(5241082; "BET F2W Sync with WAIR"; Boolean)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#49369 Pending removal - Deprecated functionality in Fashion (will be removed in [31.0])';
            ObsoleteTag = '28.2';
            DataClassification = CustomerContent;
            Caption = 'Synchronized with WAIR';
            ToolTip = 'Specifies whether the collection theme has been synchronized with WAIR system.';
            AllowInCustomizations = AsReadWrite;
        }
    }

    keys
    {
        key(BETF2Wkey01; "BET F2W Sync with WAIR")
        {
            MaintainSiftIndex = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#49369 Pending removal - Deprecated functionality in Fashion (will be removed in [31.0])';
            ObsoleteTag = '28.2';
        }
    }
}