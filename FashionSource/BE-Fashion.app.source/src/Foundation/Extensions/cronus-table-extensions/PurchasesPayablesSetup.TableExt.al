namespace BeTerna.Fashion.Foundation.Extensions.CronusTableExtensions;

using Microsoft.Purchases.Setup;

tableextension 5079258 "Purchases & Payables Setup" extends "Purchases & Payables Setup"
{
    fields
    {
        field(5079200; "BET FN Get Rcpt L. Only Header"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Get Receipt Lines (Show Only Receipt Headers)';
            ToolTip = 'Toggles whether to select complete receipts or only individual receipt lines.';
            AllowInCustomizations = AsReadOnly;
            InitValue = true;
        }
        field(5079201; "BET FN Keep Latest Archive"; Boolean)
        {
            DataClassification = SystemMetadata;
            Caption = 'Only Keep Latest Version in Archive';
            ToolTip = 'Specifies whether only the latest version of an archived purchase document is retained.';
            AllowInCustomizations = AsReadOnly;
        }
    }
}
