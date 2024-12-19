/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407722 "BET FN IN ORDERS Header Arch"
{
    // BEDAV BL 05.04.2016 : "Error Text" zu FlowField und Text 80 -> 250 , div. interne Felder eingefügt
    // BEDAV BL 07.04.2016 : div. interne Felder eingefügt
    // BEDAV BL 13.02.2017 : OnDelete - Löschen der Archivzeilen
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete
    // beterna CLI 15.11.18 Captions ergänzt
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN ORDERS Header Archive';
    DrillDownPageId = "BET FN IN ORDERS Archive List";
    LookupPageId = "BET FN IN ORDERS Archive List";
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

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = const(5079456),
                                                                                           "Source No." = field("No."),
                                                                                           "Source Line No." = const(0),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = 'beterna BL 16.03.2017 CalcFormula ang.';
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
        field(101; "Order Date (internal)"; Date)
        {
            Caption = 'Order Date (internal)';
            ToolTip = 'Specifies the Order Date (internal).';
        }
        field(102; "First Delivery Date (internal)"; Date)
        {
            Caption = 'First Delivery Date (internal)';
            ToolTip = 'Specifies the First Delivery Date (internal).';
        }
        field(103; "Last Delivery Date (internal)"; Date)
        {
            Caption = 'Last Delivery Date (internal)';
            ToolTip = 'Specifies the Last Delivery Date (internal).';
        }
        field(104; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(105; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            NotBlank = true;
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(106; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Sell-to Customer No."));
            ToolTip = 'Specifies the Ship-to Code.';
        }
        field(107; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code (internal).';
        }
        field(108; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            Description = 'BEDAV BL 05.04.2016';
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(109; "EDI Partner Description"; Text[50])
        {

            CalcFormula = lookup("BET FN EDI Partner".Description where(Code = field("EDI Partner Code")));
            Caption = 'EDI Partner Description';
            Description = 'BEDAV BL 05.04.2016';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the EDI Partner Description.';
        }
        field(110; "Transfer Customer"; Boolean)
        {
            Caption = 'Transfer Customer';
            Description = 'BEDAV BL 05.04.2016 (aus Huber)';
            ToolTip = 'Specifies if the customer is a transfer customer.';
        }
        field(111; "No Sales Order Relase"; Boolean)
        {
            Caption = 'No Sales Order Relase';
            Description = 'BEDAV BL 05.04.2016 (aus Huber)';
            ToolTip = 'Specifies the No Sales Order Relase.';
        }
        field(112; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            Description = 'BEDAV BL 07.04.2016';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Order Type (variable).';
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
            Description = '#KOPORD';
            ToolTip = 'Specifies the Record Key 2.';
        }
        field(2002; "Order Type Code"; Text[3])
        {
            Caption = 'Order Type Code';
            ToolTip = 'Specifies the Order Type Code.';
        }
        field(2003; "Order No."; Text[35])
        {
            Caption = 'Order No.';
            ToolTip = 'Specifies the Order No.';
        }
        field(2004; "Blanket Order No."; Text[35])
        {
            Caption = 'Blanket Order No.';
            ToolTip = 'Specifies the Blanket Order No.';
        }
        field(2005; "Message Function Code"; Text[2])
        {
            Caption = 'Message Function Code';
            ToolTip = 'Specifies the Message Function Code.';
        }
        field(2006; "Order Date"; Text[8])
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(2007; "First Delivery Date"; Text[8])
        {
            Caption = 'First Delivery Date';
            ToolTip = 'Specifies the First Delivery Date.';
        }
        field(2008; "Last Delivery Date"; Text[8])
        {
            Caption = 'Last Delivery Date';
            ToolTip = 'Specifies the Last Delivery Date.';
        }
        field(2009; "GLN Vendor"; Text[13])
        {
            Caption = 'GLN Vendor';
            ToolTip = 'Specifies the GLN of the vendor.';
        }
        field(2010; "GLN Invoicing Party"; Text[13])
        {
            Caption = 'GLN Invoicing Party';
            ToolTip = 'Specifies the GLN of the invoicing party.';
        }
        field(2011; "GLN Customer"; Text[13])
        {
            Caption = 'GLN Customer';
            ToolTip = 'Specifies the GLN of the customer.';
        }
        field(2012; "GLN Invoice Recipient"; Text[13])
        {
            Caption = 'GLN Invoice Recipient';
            ToolTip = 'Specifies the GLN of the invoice recipient.';
        }
        field(2013; "GLN Consignee"; Text[13])
        {
            Caption = 'GLN Consignee';
            ToolTip = 'Specifies the GLN of the consignee.';
        }
        field(2014; "Sales Campaign Code"; Text[35])
        {
            Caption = 'Sales Campaign Code';
            ToolTip = 'Specifies the Sales Campaign Code.';
        }
        field(2015; "Price Catalog Code"; Text[35])
        {
            Caption = 'Price Catalog Code';
            ToolTip = 'Specifies the Price Catalog Code.';
        }
        field(2016; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the Currency Code.';
        }
        field(2017; "GLN Distributive Channel"; Text[13])
        {
            Caption = 'GLN Distributive Channel';
            ToolTip = 'Specifies the GLN Distributive Channel.';
        }
        field(2018; "Purchasing Dept. Code"; Text[35])
        {
            Caption = 'Purchasing Dept. Code';
            ToolTip = 'Specifies the Purchasing Dept. Code.';
        }
        field(2019; "Contact Customer"; Text[35])
        {
            Caption = 'Contact Customer';
            ToolTip = 'Specifies the Contact Customer.';
        }
        field(2020; "Vendor Account No."; Text[35])
        {
            Caption = 'Vendor Account No.';
            ToolTip = 'Specifies the Vendor Account No.';
        }
        field(2021; "Valuta Date"; Text[8])
        {
            Caption = 'Valuta Date';
            ToolTip = 'Specifies the Valuta Date.';
        }
        field(2022; "Type Of Shipping"; Text[35])
        {
            Caption = 'Type Of Shipping';
            ToolTip = 'Specifies the Type Of Shipping.';
        }
        field(2023; "Carrier Name"; Text[35])
        {
            Caption = 'Carrier Name';
            ToolTip = 'Specifies the Carrier Name.';
        }
        field(2024; "Consignee Name"; Text[35])
        {
            Caption = 'Consignee Name';
            ToolTip = 'Specifies the Consignee Name.';
        }
        field(2025; "Consignee Address"; Text[35])
        {
            Caption = 'Consignee Address';
            ToolTip = 'Specifies the Consignee Address.';
        }
        field(2026; "Consignee City"; Text[35])
        {
            Caption = 'Consignee City';
            ToolTip = 'Specifies the Consignee City.';
        }
        field(2027; "Consignee Post Code"; Text[35])
        {
            Caption = 'Consignee Post Code';
            ToolTip = 'Specifies the Consignee Post Code.';
        }
        field(2028; "Remain Correction Indicator"; Text[1])
        {
            Caption = 'Remain Correction Indicator';
            ToolTip = 'Specifies the Remain Correction Indicator.';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            Caption = 'Record Key 3';
            Description = '#ENDORD';
            ToolTip = 'Specifies the Record Key 3.';
        }
        field(3002; "Number of Lines"; Text[6])
        {
            Caption = 'Number of Lines';
            ToolTip = 'Specifies the Number of Lines.';
        }
        field(3003; "Total Order Quantity"; Text[18])
        {
            Caption = 'Total Order Quantity';
            ToolTip = 'Specifies the Total Order Quantity.';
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
        INORDERSLineArchive2_LT: Record "BET FN IN ORDERS Line Archive2";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // beterna BL 16.03.2017 ...
        INORDERSLineArchive2_LT.Reset();
        INORDERSLineArchive2_LT.SetRange("Document No.", "No.");
        INORDERSLineArchive2_LT.SetRange("Version No.", "Version No.");
        if not INORDERSLineArchive2_LT.IsEmpty() then
            INORDERSLineArchive2_LT.DeleteAll(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN ORDERS Header", "No.", 0);

        /*statt:
        // BEDAV BL 13.02.2017 ...
        INORDERSLineArchive_LT.Reset();
        INORDERSLineArchive_LT.SetRange("Document No.","Document No.");
        INORDERSLineArchive_LT.SetRange("Version No.","Version No.");
        INORDERSLineArchive_LT.DeleteAll();
        {statt:
         INORDERSLine_LT.Reset();
         INORDERSLine_LT.SetRange("Document No.","No.");
         INORDERSLine_LT.DeleteAll();
        }
        // ... BEDAV BL 13.02.2017
        */
        // ... beterna BL 16.03.2017

    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."IN ORDERS-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("IN ORDERS-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."IN ORDERS-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."IN ORDERS-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}