/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079467 "BET FN OUT INVRPT Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT INVRPT Header';
    DrillDownPageID = "BET FN OUT INVRPT List";
    LookupPageID = "BET FN OUT INVRPT List";
    DataClassification = CustomerContent;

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
        field(5; "Error Text"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
        }
        field(10; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(11; "File created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'File created';
        }
        field(12; "File Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'File Creation Date';
        }
        field(13; "File Name"; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(14; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
        }
        field(15; "File Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'File Creation Time';
        }
        field(16; "Event No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(100; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(101; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(102; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(103; "Export Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Export Entry No.';
        }
        field(104; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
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
            Description = '#KOPINR';
        }
        field(2002; "Inventory Report No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Report No.';
        }
        field(2003; "Document Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
        field(2004; "Inventory Report Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Report Date';
        }
        field(2005; "Start Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(2006; "End Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(2007; "GLN Seller"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Seller';
        }
        field(2008; "GLN Supplier"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Supplier';
        }
        field(2009; "GLN Reporter"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Reporter';
        }
        field(2010; "Purchasing Department"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Department';
        }
        field(2011; "GLN Location"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Location';
        }
        field(2012; "Report Document Type"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Report Document Type';
        }
        field(2013; "GLN Sender Location"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Sender Location';
        }
        field(2014; "GLN Receiver Location"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Receiver Location';
        }
        field(2015; "Transfer Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Date';
        }
        field(2016; "Department of Branch Inv. Rep."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Department of Branch Inv. Rep.';
        }
        field(2017; "Department of Receiving Branch"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Department of Receiving Branch';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "ID Receiver")
        {
        }
        key(Key3; "File created")
        {
        }
        key(Key4; "Export Entry No.", "File created")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        OUTINVRPTLine_LT: Record "BET FN OUT INVRPT Line";
    begin
        OUTINVRPTLine_LT.Reset();
        OUTINVRPTLine_LT.SetRange("Document No.", "No.");
        OUTINVRPTLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("OUT INVRPT-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."OUT INVRPT-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;
    end;
}