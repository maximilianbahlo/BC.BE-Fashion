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
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[20])
        {
            Caption = 'Archived By';
        }
        field(10004; "Version No."; Integer)
        {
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