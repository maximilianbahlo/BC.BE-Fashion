/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407710 "BET FN EDI Export Handler"
{
    // BEDAV SCH BL 26.01.2017 : Ergänzung OnInsert (#830)

    Caption = 'EDI Export Handler';
    DrillDownPageID = "BET FN EDI Export Handler List";
    LookupPageID = "BET FN EDI Export Handler List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = ' ,Create,Export,Processed,Canceled';
            OptionMembers = " ",Create,Export,Processed,Canceled;
        }
        field(3; "EDI Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Document Type';
            OptionCaption = ' ,OUT PRICAT,OUT ORDERS,OUT SLSRPT,OUT INVRPT,OUT ORDRSP,OUT DESADV,OUT INVOIC';
            OptionMembers = " ","OUT PRICAT","OUT ORDERS","OUT SLSRPT","OUT INVRPT","OUT ORDRSP","OUT DESADV","OUT INVOIC";
        }
        field(4; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(5; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(6; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            TableRelation = if ("Source Type" = const(38)) "Purchase Header"."No." where("Document Type" = field("Source Subtype"),
                                                                                        "No." = field("Source No."))
            else
            if ("Source Type" = const(36)) "Sales Header"."No." where("Document Type" = field("EDI Source Subtype"));
        }
        field(7; "EDI Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Source Type';
        }
        field(8; "EDI Source Subtype"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(9; "EDI Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Source No.';
        }
        field(1000; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(1001; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5407710),
                                                                                       "Source Line No." = field("Entry No.")));
            Caption = 'Error Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1002; "Cancel User"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel User';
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
            MaintainSIFTIndex = false;
        }
        key(Key3; "EDI Source No.", "EDI Source Type", "EDI Source Subtype")
        {
            MaintainSIFTIndex = false;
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
        EDIExportHandler_LT.Reset(); //BEDAV BL 26.01.2017
        EDIExportHandler_LT.LockTable(); //BEDAV BL 26.01.2017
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