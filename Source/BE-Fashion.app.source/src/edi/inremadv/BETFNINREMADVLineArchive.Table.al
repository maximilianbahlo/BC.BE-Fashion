/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5232535 "BET FN IN REMADV Line Archive"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut
    // beterna BL 16.03.2017 : OnDelete (#891)

    Caption = 'IN REMADV Line Archive';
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
        field(10001; "Time Archived"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived By';
        }
        field(10004; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Version No.")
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
    begin
        // beterna BL 16.03.2017 archiv wird nicht archiviert...
        // RecRef_LTR.GetTable(Rec);
        // EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN REMADV Line", "Document No.", "Line No."); //beterna BL 16.03.2017
        // ... beterna BL 16.03.2017
    end;
}