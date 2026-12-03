tableextension 5079235 "BET FN EDI PurchHeader Ext" extends "Purchase Header"
{
    fields
    {
        field(5079445; "BET FN EDI Order No Vendor"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Order No. Vendor';
            ToolTip = 'Specifies the "EDI Order No. Vendor".';
        }
        field(5079446; "BET FN EDI Number Order Vfyn"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Number Order Verification';
            ToolTip = 'Specifies the "EDI Number Order Verification".';
        }
        field(5407701; "BET FN EDI Currency Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Currency Factor';
            MinValue = 0;
        }
        field(5407702; "BET FN Check Total Document"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Check Total (Document)';
            ToolTip = 'Specifies the total amount of the invoice including VAT.';
            ObsoleteState = Pending;
            ObsoleteReason = '#42493 Pending removal - Use Check Doc. Total Amounts in Purch. Payables Setup. Will be removed in version 30.0.';
            ObsoleteTag = '28.0';
            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(5407703; "BET FN Invoice Amount Diff"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Amount Difference';
            ToolTip = 'Specifies the difference of the invoice amount.';
            ObsoleteState = Pending;
            ObsoleteReason = '#42493 Pending removal - Use Check Doc. Total Amounts in Purch. Payables Setup. Will be removed in version 30.0.';
            ObsoleteTag = '28.0';
        }
        field(5407721; "BET FN Doc. Amount Incl. VAT D"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Doc. Amount Incl. VAT Diff.';
            ToolTip = 'Specifies the difference between the document amount including VAT and the amount including VAT of the purchase lines.';
            AllowInCustomizations = AsReadOnly;
        }
        field(5407722; "BET FN Doc. Amount VAT D"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Doc. Amount VAT Diff.';
            ToolTip = 'Specifies the difference between the document amount VAT and the VAT amount of the purchase lines.';
            AllowInCustomizations = AsReadOnly;
        }
        field(5407704; "BET FN Released User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Released User';
            ToolTip = 'Specifies the user that has released the document.';
        }
        field(5407705; "BET FN Released Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Released Date';
            ToolTip = 'Specifies the Release Date.';
        }
        field(5407706; "BET FN Released Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Released Time';
            ToolTip = 'Specifies the Release Time.';
        }
        field(5407707; "BET FN Freight Charge"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Freight Charge (Document Currency)';
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the freight charge amount in the document currency. The freight charge line is automatically added when the document is released.';
            trigger OnValidate()
            begin
                TestStatusOpen();

                if "BET FN Freight Charge" <> 0 then
                    TestField("Document Type", "Document Type"::Invoice);
            end;
        }
        field(5407708; "BET FN Freight Charge Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Charge Code';
            TableRelation = "Item Charge";
            ToolTip = 'Specifies the item charge code to use for the freight charge line. The freight charge line is automatically added when the document is released.';
        }
        field(5407709; "BET FN OUT SLSRPT No Consgt"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT No. Consignment';
        }
        field(5407833; "BET FN Send As EDI"; Boolean)
        {

            Caption = 'Send as EDI';
            DataClassification = CustomerContent;
            InitValue = true;
            ToolTip = 'Specifies if the document is exported as an EDI-document.';
        }
    }
}