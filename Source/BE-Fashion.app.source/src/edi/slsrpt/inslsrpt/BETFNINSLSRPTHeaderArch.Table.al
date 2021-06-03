#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407717 "BET FN IN SLSRPT Header Arch"
{
    // BEDAV OL CZ 21.10.14 Salesreport No. als key hinzugefügt
    // BEDAV BL 01.02.2017 : div. Felder archivieren
    // 
    // BEDAV FL 09.02.17 - Zeilen löschen im Delete Trigger
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete Trigger
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN SLSRPT Header Archive';
    DrillDownPageID = "BET FN IN SLSRPT Archive List";
    LookupPageID = "BET FN IN SLSRPT Archive List";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(5; "Error Text"; Text[250])
        {

            CalcFormula = Lookup("BET FN EDI Error Codes  Arch"."Error Description" WHERE("Source Type" = CONST(5079460),
                                                                                           "Source No." = FIELD("No."),
                                                                                           "Source Line No." = CONST(0),
                                                                                           "Version No." = FIELD("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 BEDAV OL CZ 08.09.14 FlowField, beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
        }
        field(7; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(8; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(9; "Document Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Date';
        }
        field(10; "Import Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Date';
        }
        field(13; "File Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(14; "Document Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Time';
        }
        field(15; "Import Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Time';
        }
        field(16; "Event No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(101; "Document Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date (internal)';
        }
        field(102; "Sales Period Beginning (int.)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period Beginning';
        }
        field(103; "Sales Period End (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period End (internal)';
        }
        field(104; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            NotBlank = true;
            TableRelation = Customer;
        }
        field(105; "Currency Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#Infozeile';
        }
        field(1002; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
        }
        field(1003; "Message Version"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Version';
        }
        field(1004; "Message Release"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Release';
        }
        field(1005; "ID Receiver"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Receiver';
        }
        field(1006; "ID Sender"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Sender';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key 2';
            Description = '#KOPSLS';
        }
        field(2002; "Salesreport No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Salesreport No.';
        }
        field(2003; "Document Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
        field(2004; "Sales Period Beginning"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period Beginning';
        }
        field(2005; "Sales Period End"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period End';
        }
        field(2006; "GLN Sender/Seller"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Sender/Seller';
        }
        field(2007; "GLN Receiver/Supplier"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Receiver/Supplier';
        }
        field(2008; "Currency Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
        }
        field(2009; "Purchasing Department"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Department';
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
        field(10003; "Archived By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(10004; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Archived';
        }
        field(5407701; "Bill-to Address Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Address Code';
            Description = 'BEDAV BL 02.01.2017';
        }
        field(5407702; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'BEDAV BL 02.01.2017';
            TableRelation = "BET FN EDI Partner";
        }
        field(5407703; "SLSRPT Proccesing Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'SLSRPT Proccesing Type';
            Description = 'BEDAV BL 02.01.2017';
            OptionCaption = ' ,Statistic only,Shipment,Shipment and Invoice,Item Posting only';
            OptionMembers = " ","Statistic only",Shipment,"Shipment and Invoice","Item Posting only";
        }
        field(5407704; "Create Inv. per Sell-to Cust."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Invoice per Sell-to Customer';
            Description = 'BEDAV BL 02.01.2017';
        }
        field(5407705; "SLSRPT Invoice Posting Date"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'SLSRPT Invoice Posting Date';
            Description = 'BEDAV BL 02.01.2017';
            OptionCaption = ' ,Document Date,Sales Period End (Header),Sales Period End (Line)';
            OptionMembers = " ","Document Date","Sales Period End (Header)","Sales Period End (Line)";
        }
        field(5407706; "Return Order Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Return Order Mandatory for Customer Returns';
            Description = 'BEDAV BL 02.01.2017';
        }
        field(5407707; "New Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'New Posting Date';
            Description = 'BEDAV BL 02.01.2017';
        }
    }

    keys
    {
        key(Key1; "No.", "Version No.")
        {
            Clustered = true;
        }
        key(Key2; "Salesreport No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        INSLSRPTLineArchive_LT: Record "BET FN IN SLSRPT Line Archive";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV FL 09.02.17...
        INSLSRPTLineArchive_LT.Reset();
        INSLSRPTLineArchive_LT.SetRange("Document No.", "No.");
        INSLSRPTLineArchive_LT.SetRange("Version No.", "Version No.");
        if not INSLSRPTLineArchive_LT.IsEmpty() then
            INSLSRPTLineArchive_LT.DeleteAll(true);
        // ...BEDAV FL 09.02.17

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN SLSRPT Header", "No.", 0); //beterna BL 16.03.2017
    end;
}
#endif