/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232533 "BET FN IN REMADV Line"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV TSC 04.04.12 neue Felder 1015..1021
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut

    Caption = 'IN REMADV Line';
    DrillDownPageId = "BET FN IN REMADV Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN IN REMADV Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
        }
        field(4; "Error Text"; Text[80])
        {
            Caption = 'Error Text';
            ToolTip = 'Specifies the Error Text.';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#REMPOS';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "REMADV Document Type"; Text[3])
        {
            Caption = 'REMADV Document Type';
            ToolTip = 'Specifies the REMADV Document Type.';
        }
        field(1003; "REMADV Document No."; Text[35])
        {
            Caption = 'REMADV Document No.';
            ToolTip = 'Specifies the REMADV Document No.';
        }
        field(1004; "Amount Due/Amount payable"; Text[18])
        {
            Caption = 'Amount Due/Amount payable';
            ToolTip = 'Specifies the Amount Due/Amount payable.';
        }
        field(1005; "Position Amount"; Text[18])
        {
            Caption = 'Position Amount';
            ToolTip = 'Specifies the Position Amount.';
        }
        field(1006; Discount; Text[18])
        {
            Caption = 'Discount';
            ToolTip = 'Specifies the Discount.';
        }
        field(1007; Commission; Text[18])
        {
            Caption = 'Commission';
            ToolTip = 'Specifies the Commission.';
        }
        field(1008; "REMADV Document Date"; Text[8])
        {
            Caption = 'REMADV Document Date';
            ToolTip = 'Specifies the REMADV Document Date.';
        }
        field(1009; "REMADV Valuta Date"; Text[8])
        {
            Caption = 'REMADV Valuta Date';
            ToolTip = 'Specifies the REMADV Valuta Date.';
        }
        field(1010; "Payment Reference"; Text[35])
        {
            Caption = 'Payment Reference';
            ToolTip = 'Specifies the Payment Reference.';
        }
        field(1011; "ILN Customer"; Text[13])
        {
            Caption = 'ILN Customer';
            ToolTip = 'Specifies the ILN Customer.';
        }
        field(1012; "ILN Invoice Recipient"; Text[13])
        {
            Caption = 'ILN Invoice Recipient';
            ToolTip = 'Specifies the ILN Invoice Recipient.';
        }
        field(1013; "Customer No. Vendor"; Text[35])
        {
            Caption = 'Customer No. Vendor';
            ToolTip = 'Specifies the Customer No. Vendor.';
        }
        field(1014; "Customer No. Association"; Text[35])
        {
            Caption = 'Customer No. Association';
            ToolTip = 'Specifies the Customer No. Association.';
        }
        field(1015; "REMADV Valuta Date (internal)"; Date)
        {
            Caption = 'REMADV Valuta Date (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(1016; "Document No. (internal)"; Code[20])
        {
            Caption = 'Document No. (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(1017; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(1018; "Amount Due/Am. pay. (internal)"; Decimal)
        {
            Caption = 'Amount Due/Amount payable (internal)';
        }
        field(1019; "Position Amount (internal)"; Decimal)
        {
            Caption = 'Position Amount (internal)';
        }
        field(1020; "Discount (internal)"; Decimal)
        {
            Caption = 'Discount (internal)';
        }
        field(1021; "Commission (internal)"; Decimal)
        {
            Caption = 'Commission (internal)';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);
    end;
}