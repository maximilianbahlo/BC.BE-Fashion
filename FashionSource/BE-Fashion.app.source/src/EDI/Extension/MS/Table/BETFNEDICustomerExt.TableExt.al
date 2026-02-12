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
                BETFNEDIPartner: Record "BET FN EDI Partner";
                BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
            begin
#pragma warning disable LC0068 // TODO: refactor Code in TableExtension                
                if "BET FN Type Of Send Cr Memo" <> '' then begin
                    BETFNTypeofSendDocument.Get("BET FN Type Of Send Cr Memo");
                    case BETFNTypeofSendDocument.Type of
                        BETFNTypeofSendDocument.Type::"Sales Cr.Memo":
                            if BETFNTypeofSendDocument.EDI then begin
                                TestField("BET FN EDI Partner Code");
                                BETFNEDIPartner.Get("BET FN EDI Partner Code");
                                // vll. Testfield auf Out Invoic?
                            end;
                    end;
                end;
#pragma warning restore LC0068 // TODO: refactor Code in TableExtension                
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
                BETFNEDIPartner: Record "BET FN EDI Partner";
                BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
            begin
#pragma warning disable LC0068 // TODO: refactor Code in TableExtension                
                if "BET FN Type Of Send Invoice" <> '' then begin
                    BETFNTypeofSendDocument.Get("BET FN Type Of Send Invoice");
                    case BETFNTypeofSendDocument.Type of
                        BETFNTypeofSendDocument.Type::"Sales Invoice":
                            if BETFNTypeofSendDocument.EDI then begin
                                TestField("BET FN EDI Partner Code");
                                BETFNEDIPartner.Get("BET FN EDI Partner Code");
                                // vll. Testfield auf Out Invoic?
                            end;
                    end;
                end;
#pragma warning restore LC0068 // TODO: refactor Code in TableExtension                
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