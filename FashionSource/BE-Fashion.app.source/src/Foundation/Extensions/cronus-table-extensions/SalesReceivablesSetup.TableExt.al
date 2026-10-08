namespace BeTerna.Fashion.Foundation.Extensions.CronusTableExtensions;

using Microsoft.Sales.Setup;

tableextension 5079259 "Sales & Receivables Setup" extends "Sales & Receivables Setup"
{
    fields
    {
        field(5079200; "BET FN Get Shpt L. Only Header"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Get Shipment Lines (Show Only Shipment Headers)';
            ToolTip = 'Toggles whether to select complete shipments or only individual shipment lines.';
            AllowInCustomizations = AsReadOnly;
            InitValue = true;
        }
        field(5079201; "BET FN Keep Latest Archive"; Boolean)
        {
            DataClassification = SystemMetadata;
            Caption = 'Only Keep Latest Version in Archive';
            ToolTip = 'Specifies whether only the latest version of an archived sales document is retained.';
            AllowInCustomizations = AsReadOnly;
        }
    }
}
