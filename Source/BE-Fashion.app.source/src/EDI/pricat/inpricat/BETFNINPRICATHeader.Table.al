/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079450 "BET FN IN PRICAT Header"
{

    Caption = 'IN PRICAT Header';
    DrillDownPageId = "BET FN IN PRICAT List";
    LookupPageId = "BET FN IN PRICAT List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN IN PRICAT Line" = rd;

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
            ToolTip = 'Specifies if the document has an error.';
        }
        field(5; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5079450),
                                                                                       "Source No." = field("No."),
                                                                                       "Source Line No." = const(0)));
            Caption = 'Error Text';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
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

        field(17; "File Name (Archive)"; Text[2048])
        {
            Caption = 'File Name (Archive)';
            ToolTip = 'Specifies the archived File Name.';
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
        field(1003; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
            ToolTip = 'Specifies the Receiver ID.';
        }
        field(1004; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
            ToolTip = 'Specifies the Sender ID.';
        }
        field(1005; "Document created"; Boolean)
        {
            Caption = 'Document created';
        }
        field(5407700; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
        }
        field(5407701; "GLN Participant Name"; Text[100])
        {

            CalcFormula = lookup("BET FN GLN Participants"."Source Name" where(GLN = field("ID Sender"),
                                                                         "SourceType" = const(Vendor)));
            Caption = 'GLN Participant Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the GLN Participant Name.';
        }
        field(5407702; "Receiver Name"; Text[100])
        {

            CalcFormula = lookup("BET FN GLN Participants"."Source Name" where(GLN = field("ID Receiver")));
            Caption = 'Receiver Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Receiver Name.';
        }
        field(5407703; "Vendor No."; Code[20])
        {

            CalcFormula = lookup("BET FN IN PRICAT Line"."Vendor No." where("Document No." = field("No.")));
            Caption = 'Vendor No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor No.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        INPRICATLine_LT.Reset();
        INPRICATLine_LT.SetRange("Document No.", "No.");
        INPRICATLine_LT.DeleteAll(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN PRICAT Header", "No.", 0);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."IN PRICAT-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("IN PRICAT-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."IN PRICAT-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."IN PRICAT-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;
}