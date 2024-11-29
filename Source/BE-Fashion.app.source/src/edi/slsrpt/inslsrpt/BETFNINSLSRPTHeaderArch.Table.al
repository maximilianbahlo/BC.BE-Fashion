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
    DrillDownPageId = "BET FN IN SLSRPT Archive List";
    LookupPageId = "BET FN IN SLSRPT Archive List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            ToolTip = 'Specifies the No.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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
            ToolTip = 'Specifies if the document has an error.';
        }
        field(5; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = const(5079460),
                                                                                           "Source No." = field("No."),
                                                                                           "Source Line No." = const(0),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 BEDAV OL CZ 08.09.14 FlowField, beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
            ToolTip = 'Specifies if the Document has been created.';
        }
        field(7; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the Document Type.';
        }
        field(8; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
        }
        field(9; "Document Creation Date"; Date)
        {
            Caption = 'Document Creation Date';
            ToolTip = 'Specifies the Document Creation Date.';
        }
        field(10; "Import Date"; Date)
        {
            Caption = 'Import Date';
            ToolTip = 'Specifies the Import Date.';
        }
        field(13; "File Name"; Text[2048])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the File Name.';
        }
        field(14; "Document Creation Time"; Time)
        {
            Caption = 'Document Creation Time';
            ToolTip = 'Specifies the Document Creation Time.';
        }
        field(15; "Import Time"; Time)
        {
            Caption = 'Import Time';
            ToolTip = 'Specifies the Import Time.';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
            ToolTip = 'Specifies the Event No.';
        }
        field(101; "Document Date (internal)"; Date)
        {
            Caption = 'Document Date (internal)';
            ToolTip = 'Specifies the Document Date (internal).';
        }
        field(102; "Sales Period Beginning (int.)"; Date)
        {
            Caption = 'Sales Period Beginning';
            ToolTip = 'Specifies the Sales Period Beginning (internal).';
        }
        field(103; "Sales Period End (internal)"; Date)
        {
            Caption = 'Sales Period End (internal)';
            ToolTip = 'Specifies the Sales Period End (internal).';
        }
        field(104; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            NotBlank = true;
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(105; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code (internal).';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#Infozeile';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            ToolTip = 'Specifies the Message Name.';
        }
        field(1003; "Message Version"; Text[3])
        {
            Caption = 'Message Version';
            ToolTip = 'Specifies the Message Version.';
        }
        field(1004; "Message Release"; Text[3])
        {
            Caption = 'Message Release';
            ToolTip = 'Specifies the Message Release.';
        }
        field(1005; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
            ToolTip = 'Specifies the Receiver ID.';
        }
        field(1006; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
            ToolTip = 'Specifies the Sender ID.';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            Caption = 'Record Key 2';
            Description = '#KOPSLS';
            ToolTip = 'Specifies the Record Key 2.';
        }
        field(2002; "Salesreport No."; Text[35])
        {
            Caption = 'Salesreport No.';
            ToolTip = 'Specifies the Salesreport No.';
        }
        field(2003; "Document Date"; Text[8])
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the Document Date.';
        }
        field(2004; "Sales Period Beginning"; Text[8])
        {
            Caption = 'Sales Period Beginning';
            ToolTip = 'Specifies the Sales Period Beginning.';
        }
        field(2005; "Sales Period End"; Text[8])
        {
            Caption = 'Sales Period End';
            ToolTip = 'Specifies the Sales Period End.';
        }
        field(2006; "GLN Sender/Seller"; Text[13])
        {
            Caption = 'GLN Sender/Seller';
            ToolTip = 'Specifies the GLN Sender/Seller.';
        }
        field(2007; "GLN Receiver/Supplier"; Text[13])
        {
            Caption = 'GLN Receiver/Supplier';
            ToolTip = 'Specifies the GLN Receiver/Supplier.';
        }
        field(2008; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the Currency Code.';
        }
        field(2009; "Purchasing Department"; Text[17])
        {
            Caption = 'Purchasing Department';
            ToolTip = 'Specifies the Purchasing Department.';
        }
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
            ToolTip = 'Specifies the Archive Time.';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
            ToolTip = 'Specifies the Archive Date.';
        }
        field(10003; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            ToolTip = 'Specifies the user that has archived the document.';
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
            ToolTip = 'Specifies the Version No.';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
            ToolTip = 'Specifies if the document was manually archived.';
        }
        field(5407701; "Bill-to Address Code"; Code[10])
        {
            Caption = 'Bill-to Address Code';
            Description = 'BEDAV BL 02.01.2017';
        }
        field(5407702; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            Description = 'BEDAV BL 02.01.2017';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(5407703; "SLSRPT Proccesing Type"; Option)
        {
            Caption = 'SLSRPT Proccesing Type';
            Description = 'BEDAV BL 02.01.2017';
            OptionCaption = ' ,Statistic only,Shipment,Shipment and Invoice,Item Posting only';
            OptionMembers = " ","Statistic only",Shipment,"Shipment and Invoice","Item Posting only";
            ToolTip = 'Specifies the SLSRPT Proccesing Type.';
        }
        field(5407704; "Create Inv. per Sell-to Cust."; Boolean)
        {
            Caption = 'Create Invoice per Sell-to Customer';
            Description = 'BEDAV BL 02.01.2017';
            ToolTip = 'Specifies if invoices are created per Sell-to Customer.';
        }
        field(5407705; "SLSRPT Invoice Posting Date"; Option)
        {
            Caption = 'SLSRPT Invoice Posting Date';
            Description = 'BEDAV BL 02.01.2017';
            OptionCaption = ' ,Document Date,Sales Period End (Header),Sales Period End (Line)';
            OptionMembers = " ","Document Date","Sales Period End (Header)","Sales Period End (Line)";
            ToolTip = 'Specifies the SLSRPT Invoice Posting Date.';
        }
        field(5407706; "Return Order Mandatory"; Boolean)
        {
            Caption = 'Return Order Mandatory for Customer Returns';
            Description = 'BEDAV BL 02.01.2017';
            ToolTip = 'Specifies if a return order is mandatory.';
        }
        field(5407707; "New Posting Date"; Date)
        {
            Caption = 'New Posting Date';
            Description = 'BEDAV BL 02.01.2017';
            ToolTip = 'Specifies the New Posting Date.';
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
            MaintainSiftIndex = false;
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