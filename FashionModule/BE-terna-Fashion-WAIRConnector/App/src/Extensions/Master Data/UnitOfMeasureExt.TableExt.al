namespace BeTerna.Fashion.WAIRConnector;
using Microsoft.Foundation.UOM;

tableextension 5241093 UnitOfMeasureExt extends "Unit of Measure"
{
    fields
    {
        field(5241082; "BET F2W Sync with WAIR"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Synchronized with WAIR';
            ToolTip = 'Specifies whether the unit of measure has been synchronized with WAIR system.';
            AllowInCustomizations = AsReadWrite;
            ObsoleteState = Pending;
            ObsoleteReason = 'Pending removal - Deprecated in WAIR Api (will be removed in [31.1])';
            ObsoleteTag = '29.1';
        }
    }

    keys
    {
#pragma warning disable AL0432
        key(BETF2Wkey01; "BET F2W Sync with WAIR")
#pragma warning restore AL0432
        {
            MaintainSiftIndex = false;
        }
    }
}