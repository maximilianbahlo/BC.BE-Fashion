/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
table 5594071 "BET FN Value Added Serv. Ass."
{
    // version FN,VAS

    // beterna FD 02.11.2021  - #16223 Value Added Services

    Caption = 'Value Added Services Assigned';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
        }
        field(7; "Origin Master Table No."; Integer)
        {
            Caption = 'Origin Master Table No.';
            DataClassification = CustomerContent;
        }
        field(10; "Value Added Service Code"; Code[20])
        {
            Caption = 'Value Added Service Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Value Added Service";

            trigger OnValidate()
            var
                ValueAddedService_LT: Record "BET FN Value Added Service";
                SourceTableId_L: Integer;
            begin
                if ValueAddedService_LT.Get("Value Added Service Code") then begin
                    "VAS Applies-To" := ValueAddedService_LT."Applies-To";
                    Sequence := ValueAddedService_LT.Sequence;
                    if Evaluate(SourceTableId_L, GetFilter("Source Table")) then begin
                        "Source Table" := SourceTableId_L;
                        "Source SystemId" := GetFilter("Source SystemId");
                    end;
                end;
            end;
        }
        field(11; "VAS Description"; Text[100])
        {
            CalcFormula = lookup("BET FN Value Added Service".Description where(Code = field("Value Added Service Code")));
            Caption = 'VAS Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "VAS Applies-To"; Option)
        {
            Caption = 'VAS Applies-to';
            DataClassification = CustomerContent;
            OptionCaption = 'Document,Position';
            OptionMembers = Document,Position;
        }
        field(13; Disabled; Boolean)
        {
            Caption = 'Disabled';
            DataClassification = CustomerContent;
        }
        field(14; Sequence; Integer)
        {
            Caption = 'Sequence';
            DataClassification = CustomerContent;
        }
        field(15; "VAS Group Code"; Code[20])
        {
            Caption = 'VAS Group Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Value Added Serv. Group";
        }
        field(16; "Master Data"; Boolean)
        {
            Caption = 'Master Data';
            DataClassification = CustomerContent;
        }
        field(200; "Source Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Table';
            Editable = false;
            TableRelation = AllObj."Object ID" WHERE("Object Type" = const(Table));
        }
        field(201; "Source SystemId"; Guid)
        {
            Caption = 'Source SystemId';
            DataClassification = CustomerContent;
        }
        field(202; "Origin Source SystemId"; Guid)
        {
            Caption = 'Origin Source SystemId';
            DataClassification = CustomerContent;
        }

        field(203; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
        }

        field(204; "Source No. 1"; Code[20])
        {
            Caption = 'Source No. 1';
            DataClassification = CustomerContent;
        }

        field(205; "Source No. 2"; Code[20])
        {
            Caption = 'Source No. 2';
            DataClassification = CustomerContent;
        }


    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Table", "Source SystemId")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Origin Source SystemId", "Origin Master Table No.")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; Sequence)
        {
            MaintainSIFTIndex = false;
        }
        key(Key5; "Source Table", "Source Subtype", "Source No. 1", "Source No. 2")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        ValueAddedServicesAssigned_LT: Record "BET FN Value Added Serv. Ass.";
    begin
        if "Entry No." = 0 then begin
            ValueAddedServicesAssigned_LT.Reset();
            if ValueAddedServicesAssigned_LT.FindLast() then
                "Entry No." := ValueAddedServicesAssigned_LT."Entry No." + 1
            else
                "Entry No." := 1;
        end else
            "Entry No." := "Entry No." + 1;
    end;

    procedure SetSource(RecRef_PRR: RecordRef; MasterData_P: Boolean)
    begin
        "Source Table" := RecRef_PRR.Number;
        "Source SystemId" := RecRef_PRR.Field(RecRef_PRR.SystemIdNo()).Value();
        "Master Data" := MasterData_P;
        SetSourceNoFields(RecRef_PRR);
    end;

    procedure SetSourceNoFields(RecRef_PRR: RecordRef)
    var
        PK: Array[8] of Variant;
    begin
        GetPKFieldsFromRecordRec(RecRef_PRR, PK);
        case RecRef_PRR.Number of
            DATABASE::Customer:
                "Source No. 1" := PK[1];
            Database::"Sales Header":
                begin
                    "Source Subtype" := PK[1];
                    "Source No. 1" := PK[2];
                end;
            Database::"Sales Line":
                begin
                    "Source Subtype" := PK[1];
                    "Source No. 1" := PK[2];
                    "Source No. 2" := Format(PK[3]);
                end;

        end;

    end;

    procedure GetPKFieldsFromRecordRec(var ParamRecordRef: RecordRef; var PK: Array[8] of Variant)
    var
        LocalFieldRef: FieldRef;
        i: Integer;
        OptionBuffer: Integer;
        LocalKeyRef: KeyRef;
    begin
        LocalKeyRef := ParamRecordRef.KeyIndex(1);

        For i := 1 to LocalKeyRef.FieldCount Do begin
            LocalFieldRef := LocalKeyRef.FieldIndex(i);
            if LocalFieldRef.Type = LocalFieldRef.Type::Option then begin
                OptionBuffer := LocalFieldRef.Value;
                Pk[i] := Format(OptionBuffer);
            end else
                PK[i] := Format(LocalFieldRef.Value());
        end;

    end;
}

