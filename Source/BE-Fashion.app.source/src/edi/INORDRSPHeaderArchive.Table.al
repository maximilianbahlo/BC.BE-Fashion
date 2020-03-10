table 5079471 "IN ORDRSP Header Archive"
{
    // BEDAV FL 09.02.17 - Zeilen löschen im Delete Trigger
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete Trigger (#891)
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN ORDRSP Header Archive';
    LookupPageID = "IN ORDRSP Archive List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(5; "Error Text"; Text[250])
        {
            CalcFormula = Lookup ("EDI Error Codes Ass. Archive"."Error Description" WHERE("Source Type" = CONST(5079469),
                                                                                           "Source No." = FIELD("No."),
                                                                                           "Source Line No." = CONST(0),
                                                                                           "Version No." = FIELD("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 FlowField, beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
        }
        field(7; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(8; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(9; "Document Creation Date"; Date)
        {
            Caption = 'Document Creation Date';
        }
        field(10; "Import Date"; Date)
        {
            Caption = 'Import Date';
        }
        field(13; "File Name"; Text[250])
        {
            Caption = 'File Name';
        }
        field(14; "Document Creation Time"; Time)
        {
            Caption = 'Document Creation Time';
        }
        field(15; "Import Time"; Time)
        {
            Caption = 'Import Time';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "EDI Event Journal"."Event No.";
        }
        field(101; "GLN Vendor (internal)"; Code[13])
        {
            Caption = 'GLN Vendor (internal)';
        }
        field(102; "Order Response No. (internal)"; Code[35])
        {
            Caption = 'Order Response No. (internal)';
        }
        field(103; "Order Response Date (internal)"; Date)
        {
            Caption = 'Order Response Date (internal)';
        }
        field(104; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(105; "Pay-to Vendor No."; Code[20])
        {
            Caption = 'Pay-to Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(106; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
        }
        field(107; "Vendor Order No. (internal)"; Code[35])
        {
            Caption = 'Order No. Vendor (internal)';
        }
        field(108; "Customer Order No. (internal)"; Code[35])
        {
            Caption = 'Customer Order No. (internal)';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#BTERSP';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            Description = 'ORDRSP';
        }
        field(1003; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
        }
        field(1004; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
        }
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407701; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            Description = 'BEDAV CZ 12.02.16';
            TableRelation = "EDI Partner";
        }
        field(5407702; "EDI Partner Description"; Text[80])
        {
            CalcFormula = Lookup ("EDI Partner".Description WHERE(Code = FIELD("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407703; "Receiver Name"; Text[80])
        {
            CalcFormula = Lookup ("GLN Participants"."Source Name" WHERE(GLN = FIELD("ID Receiver")));
            Caption = 'Receiver Name';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407704; "Currency Factor (internal)"; Decimal)
        {
            Caption = 'Currency Factor (internal)';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407705; "Create Purch. Order"; Boolean)
        {
            Caption = 'Create Purch. Order';
            Description = 'BEDAV CZ 12.02.16';
        }
        field(5407706; "GLN Participant Name"; Text[80])
        {
            CalcFormula = Lookup ("GLN Participants"."Source Name" WHERE(GLN = FIELD("GLN Vendor (internal)"),
                                                                         "Source Type" = CONST(Vendor)));
            Caption = 'GLN Participant Name';
            Description = 'BEDAV CZ 12.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.", "Version No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        INORDRSPLineArchive_LT: Record "IN ORDRSP Line Archive";
        EDIMgt_LC: Codeunit "EDI Mgt.";
    begin
        // BEDAV FL 09.02.17...
        INORDRSPLineArchive_LT.Reset();
        INORDRSPLineArchive_LT.SetRange("Document No.", "No.");
        INORDRSPLineArchive_LT.SetRange("Version No.", "Version No.");
        if not INORDRSPLineArchive_LT.IsEmpty() then
            INORDRSPLineArchive_LT.DeleteAll(true); //beterna BL 16.03.2017 +TRUE
        // ...BEDAV FL 09.02.17

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"IN ORDRSP Header", "No.", 0); //beterna BL 16.03.2017
    end;
}

