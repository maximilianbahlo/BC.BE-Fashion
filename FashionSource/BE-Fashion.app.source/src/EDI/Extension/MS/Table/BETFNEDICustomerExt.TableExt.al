tableextension 5079228 "BET FN EDI Customer Ext" extends "Customer"
{
    fields
    {

        field(5407700; "BET FN EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        #region [document-sending]
        field(5079259; "BET FN Type Of Send Cr Memo"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Cr. Memo Sending Type';
            TableRelation = "BET FN Type Of Send Document" where(Type = const("Sales Cr.Memo"));
            ToolTip = 'Specifies how the Cr. Memo is issued.';
            trigger OnValidate()
            var
                BETFNEDICustomerFunctions: Codeunit "BET FN EDI Customer Functions";
            begin
                BETFNEDICustomerFunctions.ValidateTypeOfSendCrMemo(Rec);
            end;
        }
        field(5079260; "BET FN Type Of Send Invoice"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Invoice Sending Type';
            TableRelation = "BET FN Type Of Send Document" where(Type = const("Sales Invoice"));
            ToolTip = 'Specifies how the invoice is issued.';
            trigger OnValidate()
            var
                BETFNEDICustomerFunctions: Codeunit "BET FN EDI Customer Functions";
            begin
                BETFNEDICustomerFunctions.ValidateTypeOfSendInvoice(Rec);
            end;
        }
        #endregion [document-sending]
        field(5079459; "BET FN No Of Customer GLN"; Integer)
        {

            CalcFormula = count("BET FN GLN Participants" where("SourceType" = filter(Customer),
                                                          "Source No." = field("No.")));
            Caption = 'No. of Customer GLN';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of GLN Participants for this customer.';
        }
    }
}