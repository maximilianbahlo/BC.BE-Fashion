/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407705 "BET FN EDI Error Codes Assgd"
{
    Caption = 'EDI Error Codes Assigned';
    DrillDownPageId = "BET FN EDI Error Codes Assgd";
    LookupPageId = "BET FN EDI Error Codes Assgd";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(2; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(4; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(5; "Error Code"; Code[10])
        {
            Caption = 'Error Code';
            ToolTip = 'Specifies the Error Code.';
        }
        field(6; "Error Description"; Text[250])
        {
            Caption = 'Error Description';
            Editable = false;
            ToolTip = 'Specifies the Error Description.';
        }
        field(8; "Field Caption"; Text[250])
        {
            Caption = 'Field Caption';
            ToolTip = 'Specifies the Field Caption.';
        }
    }

    keys
    {
        key(Key1; "Source Type", "Source No.", "Source Line No.", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source No.", "Source Line No.", "Error Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);
    end;

    trigger OnRename()
    begin
#pragma warning disable LC0048
        Error('Verboten.');
#pragma warning restore LC0048
    end;
}