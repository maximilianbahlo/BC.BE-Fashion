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
    DrillDownPageID = "BET FN IN REMADV Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN IN REMADV Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(4; "Error Text"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#REMPOS';
        }
        field(1002; "REMADV Document Type"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'REMADV Document Type';
        }
        field(1003; "REMADV Document No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'REMADV Document No.';
        }
        field(1004; "Amount Due/Amount payable"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Due/Amount payable';
        }
        field(1005; "Position Amount"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Position Amount';
        }
        field(1006; Discount; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount';
        }
        field(1007; Commission; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission';
        }
        field(1008; "REMADV Document Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'REMADV Document Date';
        }
        field(1009; "REMADV Valuta Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'REMADV Valuta Date';
        }
        field(1010; "Payment Reference"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Reference';
        }
        field(1011; "ILN Customer"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Customer';
        }
        field(1012; "ILN Invoice Recipient"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Invoice Recipient';
        }
        field(1013; "Customer No. Vendor"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No. Vendor';
        }
        field(1014; "Customer No. Association"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No. Association';
        }
        field(1015; "REMADV Valuta Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'REMADV Valuta Date (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(1016; "Document No. (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No. (internal)';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(1017; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            Description = 'BEDAV TSC 04.04.12';
        }
        field(1018; "Amount Due/Am. pay. (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount Due/Amount payable (internal)';
        }
        field(1019; "Position Amount (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Position Amount (internal)';
        }
        field(1020; "Discount (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount (internal)';
        }
        field(1021; "Commission (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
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