namespace BeTerna.Fashion.Foundation.Extensions.CronusTableExtensions;

using Microsoft.Finance.GeneralLedger.Account;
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
        field(5079202; "BET FN Doc. Total Check Scope"; Enum "BET FN Doc. Total Check Scope")
        {
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            Caption = 'Check Doc. Total Amounts For';
            ToolTip = 'Specifies for which purchase document types the total amounts are checked when posting.';
        }
        field(5079203; "BET FN Auto Diff. Thresh. Type"; Enum "BET FN Auto Diff. Thresh. Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Auto. Difference Threshold Type';
            ToolTip = 'Specifies whether the threshold for automatic difference lines is a value or a percentage of the document amount including VAT.';
            AllowInCustomizations = AsReadOnly;
        }
        field(5079204; "BET FN Auto Diff. Threshold"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Auto. Difference Threshold';
            ToolTip = 'Specifies the maximum difference that is entered automatically as a G/L account line on release. 0 means no automatic difference line.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            AllowInCustomizations = AsReadOnly;
        }
        field(5079205; "BET FN Auto Diff. GL Acc."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Auto. Difference G/L Account';
            ToolTip = 'Specifies the G/L account used for automatic purchase document difference lines.';
            TableRelation = "G/L Account"."No." where("Direct Posting" = const(true));
            AllowInCustomizations = AsReadOnly;

            trigger OnValidate()
            var
                GLAccount: Record "G/L Account";
            begin
                if "BET FN Auto Diff. GL Acc." = '' then
                    exit;

                GLAccount.Get("BET FN Auto Diff. GL Acc.");
                GLAccount.TestField("Direct Posting", true);
                GLAccount.TestField("Gen. Prod. Posting Group");
                GLAccount.TestField("VAT Prod. Posting Group");
                GLAccount.TestField("BET FN Create Credit Memo", false);
            end;
        }
        field(5079206; "BET FN Counter Diff. GL Acc."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Counter-Doc. Difference G/L Account';
            ToolTip = 'Specifies the G/L account used for purchase invoice differences handled by a counter-document credit memo.';
            TableRelation = "G/L Account"."No." where("Direct Posting" = const(true));
            AllowInCustomizations = AsReadOnly;

            trigger OnValidate()
            var
                GLAccount: Record "G/L Account";
            begin
                if "BET FN Counter Diff. GL Acc." = '' then
                    exit;

                GLAccount.Get("BET FN Counter Diff. GL Acc.");
                GLAccount.TestField("Direct Posting", true);
                GLAccount.TestField("Gen. Prod. Posting Group");
                GLAccount.TestField("VAT Prod. Posting Group");
                GLAccount.TestField("BET FN Create Credit Memo", true);
            end;
        }
        field(5079207; "BET FN Post Cntr. Cr. Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Counter-Document Credit Memo Immediately';
            ToolTip = 'Specifies whether the counter-document credit memo created from a purchase invoice is posted immediately.';
            AllowInCustomizations = AsReadOnly;
        }
    }
}
