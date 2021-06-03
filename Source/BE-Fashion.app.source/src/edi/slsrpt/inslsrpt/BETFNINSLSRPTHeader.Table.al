#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079460 "BET FN IN SLSRPT Header"
{
    // BEDAV BL 10.01.2017 : Feld ID von "Manual Archived" von ID 5407700 zu ID 10005 geändert
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN SLSRPT Header';
    DrillDownPageID = "BET FN IN SLSRPT List";
    LookupPageID = "BET FN IN SLSRPT List";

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

            CalcFormula = Lookup("BET FN EDI Error Codes Assgd"."Error Description" WHERE("Source Type" = CONST(5079460),
                                                                                       "Source No." = FIELD("No.")));
            Caption = 'Error Text';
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
        field(10005; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Archived';
        }
        field(5407701; "Bill-to Address Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Address Code';
        }
        field(5407702; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(5407703; "SLSRPT Proccesing Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'SLSRPT Proccesing Type';
            OptionCaption = ' ,Statistic only,Shipment,Shipment and Invoice,Item Posting only';
            OptionMembers = " ","Statistic only",Shipment,"Shipment and Invoice","Item Posting only";
        }
        field(5407704; "Create Inv. per Sell-to Cust."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Invoice per Sell-to Customer';
        }
        field(5407705; "SLSRPT Invoice Posting Date"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'SLSRPT Invoice Posting Date';
            OptionCaption = ' ,Document Date,Sales Period End (Header),Sales Period End (Line)';
            OptionMembers = " ","Document Date","Sales Period End (Header)","Sales Period End (Line)";
        }
        field(5407706; "Return Order Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Return Order Mandatory for Customer Returns';
        }
        field(5407707; "New Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'New Posting Date';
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
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        INSLSRPTLine_LT.Reset();
        INSLSRPTLine_LT.SetRange("Document No.", "No.");
        INSLSRPTLine_LT.DeleteAll(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN SLSRPT Header", "No.", 0);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("IN SLSRPT-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."IN SLSRPT-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}
#endif