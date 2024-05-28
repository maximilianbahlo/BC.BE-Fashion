/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079456 "BET FN IN ORDERS Header"
{
    // BEDAV BL 05.04.2016 : "Error Text" zu FlowField und Text 80 -> 250 , div. interne Felder eingefügt
    // BEDAV BL 07.04.2016 : div. interne Felder eingefügt
    // BEDAV BL 08.04.2016 : OnDelete -> Archivieren des ORDERS Belegs bei Löschung
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN ORDERS Header';
    DrillDownPageId = "BET FN IN ORDERS List";
    LookupPageId = "BET FN IN ORDERS List";
    DataClassification = CustomerContent;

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

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5079456),
                                                                                       "Source No." = field("No."),
                                                                                       "Source Line No." = const(0)));
            Caption = 'Error Text';
            Description = 'BEDAV BL 05.04.2016 80 -> 250 Flowfield';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
        }
        field(7; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
        }
        field(8; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Sales Header"."No." where("Document Type" = field("Document Type"));
        }
        field(9; "Document Creation Date"; Date)
        {
            Caption = 'Document Creation Date';
        }
        field(10; "Import Date"; Date)
        {
            Caption = 'Import Date';
        }
        field(13; "File Name"; Text[2048])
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
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(101; "Order Date (internal)"; Date)
        {
            Caption = 'Order Date (internal)';
        }
        field(102; "First Delivery Date (internal)"; Date)
        {
            Caption = 'First Delivery Date (internal)';
        }
        field(103; "Last Delivery Date (internal)"; Date)
        {
            Caption = 'Last Delivery Date (internal)';
        }
        field(104; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(105; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            NotBlank = true;
            TableRelation = Customer;
        }
        field(106; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Sell-to Customer No."));
        }
        field(107; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
        }
        field(108; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            Description = 'BEDAV BL 05.04.2016';
            TableRelation = "BET FN EDI Partner".Code;
        }
        field(109; "EDI Partner Description"; Text[50])
        {

            CalcFormula = lookup("BET FN EDI Partner".Description where(Code = field("EDI Partner Code")));
            Description = 'BEDAV BL 05.04.2016';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Transfer Customer"; Boolean)
        {
            Caption = 'Transfer Customer';
            Description = 'BEDAV BL 05.04.2016 (aus Huber)';
        }
        field(111; "No Sales Order Relase"; Boolean)
        {
            Caption = 'No Sales Order Relase';
            Description = 'BEDAV BL 05.04.2016 (aus Huber)';
        }
        field(112; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            Description = 'BEDAV BL 07.04.2016';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#Infozeile';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
        }
        field(1003; "Message Version"; Text[3])
        {
            Caption = 'Message Version';
        }
        field(1004; "Message Release"; Text[3])
        {
            Caption = 'Message Release';
        }
        field(1005; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
        }
        field(1006; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            Caption = 'Record Key 2';
            Description = '#KOPORD';
        }
        field(2002; "Order Type Code"; Text[3])
        {
            Caption = 'Order Type Code';
        }
        field(2003; "Order No."; Text[35])
        {
            Caption = 'Order No.';
        }
        field(2004; "Blanket Order No."; Text[35])
        {
            Caption = 'Blanket Order No.';
        }
        field(2005; "Message Function Code"; Text[2])
        {
            Caption = 'Message Function Code';
        }
        field(2006; "Order Date"; Text[8])
        {
            Caption = 'Order Date';
        }
        field(2007; "First Delivery Date"; Text[8])
        {
            Caption = 'First Delivery Date';
        }
        field(2008; "Last Delivery Date"; Text[8])
        {
            Caption = 'Last Delivery Date';
        }
        field(2009; "GLN Vendor"; Text[13])
        {
            Caption = 'GLN Vendor';
        }
        field(2010; "GLN Invoicing Party"; Text[13])
        {
            Caption = 'GLN Invoicing Party';
        }
        field(2011; "GLN Customer"; Text[13])
        {
            Caption = 'GLN Customer';
        }
        field(2012; "GLN Invoice Recipient"; Text[13])
        {
            Caption = 'GLN Invoice Recipient';
        }
        field(2013; "GLN Consignee"; Text[13])
        {
            Caption = 'GLN Consignee';
        }
        field(2014; "Sales Campaign Code"; Text[35])
        {
            Caption = 'Sales Campaign Code';
        }
        field(2015; "Price Catalog Code"; Text[35])
        {
            Caption = 'Price Catalog Code';
        }
        field(2016; "Currency Code"; Text[3])
        {
            Caption = 'Currency Code';
        }
        field(2017; "GLN Distributive Channel"; Text[13])
        {
            Caption = 'GLN Distributive Channel';
        }
        field(2018; "Purchasing Dept. Code"; Text[35])
        {
            Caption = 'Purchasing Dept. Code';
        }
        field(2019; "Contact Customer"; Text[35])
        {
            Caption = 'Contact Customer';
        }
        field(2020; "Vendor Account No."; Text[35])
        {
            Caption = 'Vendor Account No.';
        }
        field(2021; "Valuta Date"; Text[8])
        {
            Caption = 'Valuta Date';
        }
        field(2022; "Type Of Shipping"; Text[35])
        {
            Caption = 'Type Of Shipping';
        }
        field(2023; "Carrier Name"; Text[35])
        {
            Caption = 'Carrier Name';
        }
        field(2024; "Consignee Name"; Text[35])
        {
            Caption = 'Consignee Name';
        }
        field(2025; "Consignee Address"; Text[35])
        {
            Caption = 'Consignee Address';
        }
        field(2026; "Consignee City"; Text[35])
        {
            Caption = 'Consignee City';
        }
        field(2027; "Consignee Post Code"; Text[35])
        {
            Caption = 'Consignee Post Code';
        }
        field(2028; "Remain Correction Indicator"; Text[1])
        {
            Caption = 'Remain Correction Indicator';
        }
        field(3001; "Record Key 3"; Text[6])
        {
            Caption = 'Record Key 3';
            Description = '#ENDORD';
        }
        field(3002; "Number of Lines"; Text[6])
        {
            Caption = 'Number of Lines';
        }
        field(3003; "Total Order Quantity"; Text[18])
        {
            Caption = 'Total Order Quantity';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        INORDERSLine_LT.Reset();
        INORDERSLine_LT.SetRange("Document No.", "No.");
        INORDERSLine_LT.DeleteAll(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN ORDERS Header", "No.", 0);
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