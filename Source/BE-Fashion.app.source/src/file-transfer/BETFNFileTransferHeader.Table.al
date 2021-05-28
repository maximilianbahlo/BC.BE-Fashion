#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
table 5407798 "BET FN File Transfer Header"
{
    // beterna StK 13.10.17 - Erstellt
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 4 No. Series

    Caption = 'File Transfer';

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "Transfer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Type';
            OptionCaption = ' ,Local,FTP,FTPS,SFTP';
            OptionMembers = " ","Local Transfer","FTP Transfer","FTPS Transfer","SFTP Transfer";
        }
        field(3; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'On Hold,Ready,In Process,Error,Finished';
            OptionMembers = "On Hold",Ready,"In Process",Error,Finished;
        }
        field(4; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(5; Server; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Remote Server';
        }
        field(6; Port; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Port';
            MaxValue = 65535;
            MinValue = 0;
        }
        field(7; Username; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Username';
        }
        field(8; Password; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Password';
            ExtendedDatatype = Masked;
        }
        field(9; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "Sleep Time Between Files"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sleep time between filetransfers (ms)';
        }
        field(11; "Max. No. of Filetransfers"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Max. No. of Filetransfers';
        }
        field(12; "Deactivate MD5 Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deactivate MD5 check';
        }
        field(13; "Target Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Type';
        }
        field(14; "Target Subtype"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Target Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9";
        }
        field(15; "Target No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Target No.';
        }
        field(16; "Last Modification User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Editable = false;
        }
        field(17; "Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Editable = false;
        }
        field(18; "Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Editable = false;
        }
        field(19; "Source Table No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = false;
            Caption = 'Table No.';
            NotBlank = true;
            TableRelation = Object.ID WHERE(Type = CONST(Table),
                                             "Company Name" = CONST(''));
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = true;

            trigger OnLookup()
            var
                Object_LT: Record AllObjWithCaption;
            begin
                Object_LT.Reset();
                Object_LT.FilterGroup(2);
                Object_LT.SetRange("Object Type", Object_LT."Object Type"::Table);
                Object_LT.FindSet();
                if Page.RunModal(Page::Objects, Object_LT, Object_LT."Object ID") = Action::LookupOK then begin
                    Validate("Source Table No.", Object_LT."Object ID");
                end;
            end;

            trigger OnValidate()
            var
                AllObjWithCaption_LT: Record AllObjWithCaption;
            begin
                if AllObjWithCaption_LT.Get(AllObjWithCaption_LT."Object Type"::Table, "Source Table No.") then begin
                    "Source Table Name" := AllObjWithCaption_LT."Object Caption";
                end;
            end;
        }
        field(20; "Source Table Name"; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Source Table No.")));
            Caption = 'Table Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "COMMIT Before Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'COMMIT before transfer';
        }
        field(22; "COMMIT After Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'COMMIT before transfer';
        }
        field(23; "Last DateTime Modified"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last DateTime Modified';
        }
        field(24; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Target Type", "Target Subtype", "Target No.")
        {
        }
        key(Key3; Sequence, "Source Table No.", Status)
        {
        }
    }

    fieldgroups
    {
    }
}
#endif