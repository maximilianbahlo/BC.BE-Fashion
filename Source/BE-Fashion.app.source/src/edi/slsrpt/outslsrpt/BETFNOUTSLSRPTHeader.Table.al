/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079462 "BET FN OUT SLSRPT Header"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'OUT SLSRPT Header';
    DrillDownPageId = "BET FN OUT SLSRPT List";
    LookupPageId = "BET FN OUT SLSRPT List";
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
        }
        field(5; "Error Text"; Text[80])
        {
            Caption = 'Error Text';
        }
        field(10; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(11; "File created"; Boolean)
        {
            Caption = 'File created';
            ToolTip = 'Specifies the File created.';
        }
        field(12; "File Creation Date"; Date)
        {
            Caption = 'File Creation Date';
            ToolTip = 'Specifies the File Creation Date.';
        }
        field(13; "File Name"; Text[2048])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the File Name.';
        }
        field(14; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(15; "File Creation Time"; Time)
        {
            Caption = 'File Creation Time';
            ToolTip = 'Specifies the File Creation Time.';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
            ToolTip = 'Specifies the Event No.';
        }
        field(100; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(101; "Source Type"; Integer)
        {
            Caption = 'Source Type OL';
        }
        field(102; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(103; "Export Entry No."; Integer)
        {
            Caption = 'Export Entry No.';
        }
        field(104; "Source No."; Code[20])
        {
        }
        field(105; "Vendor No."; Code[20])
        {
            Caption = 'Kreditorennr.';
            TableRelation = Vendor;
        }
        field(106; Brand; Code[10])
        {
            Caption = 'Marke';
            TableRelation = "BET FN Brand";
        }
        field(107; "Location Code"; Code[10])
        {
            Caption = 'Lagerort Code';
            TableRelation = Location;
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
        key(Key4; "Source No.", "Source Type")
        {
        }
        key(Key5; "Export Entry No.", "File created")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        OUTSLSRPTLine_LT: Record "BET FN OUT SLSRPT Line";
    begin
        OUTSLSRPTLine_LT.Reset();
        OUTSLSRPTLine_LT.SetRange("Document No.", "No.");
        OUTSLSRPTLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."OUT SLSRPT-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("OUT SLSRPT-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."OUT SLSRPT-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."OUT SLSRPT-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}