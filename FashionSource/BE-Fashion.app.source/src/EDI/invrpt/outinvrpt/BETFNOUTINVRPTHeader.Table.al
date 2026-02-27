/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079467 "BET FN OUT INVRPT Header"
{

    Caption = 'OUT INVRPT Header';
    DrillDownPageId = "BET FN OUT INVRPT List";
    LookupPageId = "BET FN OUT INVRPT List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT INVRPT Line" = rd;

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
        field(17; "OUT INVRPT without Entries"; Boolean)
        {
            Caption = 'Full OUT INVRPT without Entries';
            ToolTip = 'Specifies, that this is a full OUT INVRPT message that will be created without creating OUT INVRPT Entries and EDI Export Documents in the process.';
            Editable = false;
        }
        field(100; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(101; "Source Type"; Integer)
        {
            Caption = 'Source Type';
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
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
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
            ToolTip = 'Specifies the Record Key 2.';
        }
        field(2002; "Inventory Report No."; Text[35])
        {
            Caption = 'Inventory Report No.';
            ToolTip = 'Specifies the Inventory Report No.';
        }
        field(2003; "Document Date"; Text[8])
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the Document Date.';
        }
        field(2004; "Inventory Report Date"; Text[8])
        {
            Caption = 'Inventory Report Date';
            ToolTip = 'Specifies the Inventory Report Date.';
        }
        field(2005; "Start Date"; Text[8])
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
        }
        field(2006; "End Date"; Text[8])
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date.';
        }
        field(2007; "GLN Seller"; Text[13])
        {
            Caption = 'GLN Seller';
            ToolTip = 'Specifies the GLN Seller.';
        }
        field(2008; "GLN Supplier"; Text[13])
        {
            Caption = 'GLN Supplier';
            ToolTip = 'Specifies the GLN Supplier.';
        }
        field(2009; "GLN Reporter"; Text[13])
        {
            Caption = 'GLN Reporter';
            ToolTip = 'Specifies the GLN Reporter.';
        }
        field(2010; "Purchasing Department"; Text[17])
        {
            Caption = 'Purchasing Department';
            ToolTip = 'Specifies the Purchasing Department.';
        }
        field(2011; "GLN Location"; Text[13])
        {
            Caption = 'GLN Location';
            ToolTip = 'Specifies the GLN Location.';
        }
        field(2012; "Report Document Type"; Text[3])
        {
            Caption = 'Report Document Type';
            ToolTip = 'Specifies the Report Document Type.';
        }
        field(2013; "GLN Sender Location"; Text[13])
        {
            Caption = 'GLN Sender Location';
            ToolTip = 'Specifies the GLN Sender Location.';
        }
        field(2014; "GLN Receiver Location"; Text[13])
        {
            Caption = 'GLN Receiver Location';
            ToolTip = 'Specifies the GLN Receiver Location.';
        }
        field(2015; "Transfer Date"; Text[8])
        {
            Caption = 'Transfer Date';
            ToolTip = 'Specifies the Transfer Date.';
        }
        field(2016; "Department of Branch Inv. Rep."; Text[35])
        {
            Caption = 'Department of Branch Inv. Rep.';
            ToolTip = 'Specifies the Department of Branch Inv. Rep.';
        }
        field(2017; "Department of Receiving Branch"; Text[35])
        {
            Caption = 'Department of Receiving Branch';
            ToolTip = 'Specifies the Department of Receiving Branch.';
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
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."OUT INVRPT-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("OUT INVRPT-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."OUT INVRPT-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."OUT INVRPT-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}