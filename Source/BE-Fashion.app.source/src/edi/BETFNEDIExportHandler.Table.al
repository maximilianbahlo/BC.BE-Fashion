/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407710 "BET FN EDI Export Handler"
{

    Caption = 'EDI Export Handler';
    DrillDownPageId = "BET FN EDI Export Handler List";
    LookupPageId = "BET FN EDI Export Handler List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = ' ,Create,Export,Processed,Canceled';
            OptionMembers = " ",Create,Export,Processed,Canceled;
            ToolTip = 'Specifies the Status.';
        }
        field(3; "EDI Document Type"; Option)
        {
            Caption = 'EDI Document Type';
            OptionCaption = ' ,OUT PRICAT,OUT ORDERS,OUT SLSRPT,OUT INVRPT,OUT ORDRSP,OUT DESADV,OUT INVOIC';
            OptionMembers = " ","OUT PRICAT","OUT ORDERS","OUT SLSRPT","OUT INVRPT","OUT ORDRSP","OUT DESADV","OUT INVOIC";
            ToolTip = 'Specifies the EDI Document Type.';
        }
        field(4; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
        }
        field(5; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            ToolTip = 'Specifies the Source Subtype.';
        }
        field(6; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = if ("Source Type" = const(Database::"Purchase Header")) "Purchase Header"."No."
            else
            if ("Source Type" = const(36)) "Sales Header"."No.";
            ToolTip = 'Specifies the Source No.';
        }
        field(7; "EDI Source Type"; Integer)
        {
            Caption = 'EDI Source Type';
            ObsoleteState = Pending;
            ObsoleteReason = '#37397 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(8; "EDI Source Subtype"; Option)
        {
            Caption = 'EDI Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
            ObsoleteState = Pending;
            ObsoleteReason = '#37397 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(9; "EDI Source No."; Code[20])
        {
            Caption = 'EDI Source No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37397 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(1000; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
        }
        field(1001; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5407710),
                                                                                       "Source Line No." = field("Entry No.")));
            Caption = 'Error Text';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
        }
        field(1002; "Cancel User"; Text[50])
        {
            Caption = 'Cancel User';
            ToolTip = 'Specifies the cancelling User.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source No.", "Source Type", "Source Subtype")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "EDI Source No.", "EDI Source Type", "EDI Source Subtype")
        {
            MaintainSiftIndex = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#37397 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        key(Key4; Status, "Has Error")
        {

        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', "Entry No.");

        // if "EDI Document Type" in ["EDI Document Type"::"OUT SLSRPT", "EDI Document Type"::"OUT INVRPT"] then begin
        //  EDIExportHeader_LT.Get("Source No.");
        //  EDIExportHeader_LT."EDI Export Entry Created" := false;
        //  EDIExportHeader_LT."EDI Export Entry No." := 0;
        //  EDIExportHeader_LT.Modify();
        // end;
    end;

    trigger OnInsert()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        NextEntryNo_L: Integer;
    begin
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.ReadIsolation := EDIExportHandler_LT.ReadIsolation::UpdLock;

        if EDIExportHandler_LT.FindLast() then
            NextEntryNo_L := EDIExportHandler_LT."Entry No." + 1
        else
            NextEntryNo_L := 1;

        "Entry No." := NextEntryNo_L;
    end;

    trigger OnRename()
    begin
        Error('Verboten.');
    end;
}