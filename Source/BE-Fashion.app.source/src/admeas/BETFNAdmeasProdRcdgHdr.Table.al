/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
table 5407729 "BET FN Admeas Prod Rcdg Hdr"
{
    // beterna FD 25.07.17  - Übertragung Toleranz

    Caption = 'Admeas. Prod. Recording Header';
    DrillDownPageID = "BET FN Admeas Prod Rcdg Lt";
    LookupPageID = "BET FN Admeas Prod Rcdg Lt";

    fields
    {
        field(1; "Admeas. Prod. Dev. Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Prod. Dev. Doc. No.';
        }
        field(2; "Recording No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Recording No.';
        }
        field(3; "Sample Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sample Type';
            TableRelation = "BET FN Sample Type";

            trigger OnValidate()
            var
                SampleType_LT: Record "BET FN Sample Type";
            begin
                if SampleType_LT.Get("Sample Type") then
                    Description := SampleType_LT.Description;
            end;
        }
        field(4; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; "Admeasurement Scale No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeasurement Scale No.';
            Editable = false;
        }
        field(6; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Finished';
            OptionMembers = Open,Finished;
        }
        field(7; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(8; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(10; "Last Date/Time Modified"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Date/Time Modified';
        }
        field(11; "Last Modified by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modified by User';
        }
        field(12; "Creation Date/Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date/Time';
        }
        field(13; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by User';
        }
    }

    keys
    {
        key(Key1; "Admeas. Prod. Dev. Doc. No.", "Recording No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        AdmeasProdRecordingLine_LT: Record "BET FN Admeas Prod Rcdg Ln";
        AdmeasProdRecText_LT: Record "BET FN Admeas Prod Rec Txt";
    begin
        AdmeasProdRecordingLine_LT.Reset();
        AdmeasProdRecordingLine_LT.SetRange("Admeas. Prod. Dev. Doc. No.", "Admeas. Prod. Dev. Doc. No.");
        AdmeasProdRecordingLine_LT.SetRange("Recording No.", "Recording No.");
        if not AdmeasProdRecordingLine_LT.IsEmpty() then
            AdmeasProdRecordingLine_LT.DeleteAll();

        AdmeasProdRecText_LT.Reset();
        AdmeasProdRecText_LT.SetRange("Admeas. Prod. Dev. Doc. No.", "Admeas. Prod. Dev. Doc. No.");
        AdmeasProdRecText_LT.SetRange("Recording No.", "Recording No.");
        if not AdmeasProdRecText_LT.IsEmpty() then
            AdmeasProdRecText_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        "Creation Date/Time" := CurrentDateTime();
        "Created by User" := CopyStr(UserId(), 1, 50);
    end;

    trigger OnModify()
    begin
        "Last Date/Time Modified" := CurrentDateTime();
        "Last Modified by User" := CopyStr(UserId(), 1, 50);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;


    [Scope('OnPrem')]
    procedure CreateNewRecording(AdmeasProdDevelopment_PT: Record "BET FN Admeas Prod Dvlpmt"; var AdmeasProdRecordingHeader_PT: Record "BET FN Admeas Prod Rcdg Hdr"; Confirm_P: Boolean): Boolean
    var
        NextRecordingNo_L: Integer;
        CreateNewRecordingQst: Label 'Do you really want to create a new recording for %1 %2?', Comment = '%1: AdmeasProdDevelopment_PT.TableCaption(), %2: AdmeasProdDevelopment_PT."No."';
    begin
        if Confirm_P then
            if not Confirm(CreateNewRecordingQst, false, AdmeasProdDevelopment_PT.TableCaption(), AdmeasProdDevelopment_PT."No.") then
                exit(false);

        AdmeasProdDevelopment_PT.TestField("Item No.");
        AdmeasProdDevelopment_PT.TestField("Size Run");
        AdmeasProdDevelopment_PT.TestField("Admeasurement Scale No.");

        AdmeasProdRecordingHeader_PT.Reset();
        AdmeasProdRecordingHeader_PT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdDevelopment_PT."No.");
        if AdmeasProdRecordingHeader_PT.FindLast() then
            NextRecordingNo_L := AdmeasProdRecordingHeader_PT."Recording No." + 1
        else
            NextRecordingNo_L := 1;

        AdmeasProdRecordingHeader_PT.Init();
        AdmeasProdRecordingHeader_PT."Admeas. Prod. Dev. Doc. No." := AdmeasProdDevelopment_PT."No.";
        AdmeasProdRecordingHeader_PT."Recording No." := NextRecordingNo_L;
        AdmeasProdRecordingHeader_PT."Item No." := AdmeasProdDevelopment_PT."Item No.";
        AdmeasProdRecordingHeader_PT."Size Run" := AdmeasProdDevelopment_PT."Size Run";
        AdmeasProdRecordingHeader_PT."Admeasurement Scale No." := AdmeasProdDevelopment_PT."Admeasurement Scale No.";
        AdmeasProdRecordingHeader_PT.Insert(true);

        TransferAdmeasScale(AdmeasProdRecordingHeader_PT);


        exit(true);
    end;

    local procedure TransferAdmeasScale(var AdmeasProdRecordingHeader_PT: Record "BET FN Admeas Prod Rcdg Hdr")
    var
        AdmeasProdRecordingLine_LT: Record "BET FN Admeas Prod Rcdg Ln";
        AdmeasScale_LT: Record "BET FN Admeasurement Scale";
        AdmeasScaleLine_LT: Record "BET FN Admeasurement Scale Ln";
        RecordRefSource_LRR: RecordRef;
        RecordRefDest_LRR: RecordRef;
        FieldRefSource_LFR: FieldRef;
        FieldRefDest_LFR: FieldRef;
        CodeBuffer_L: Code[20];
        i: Integer;
        NextLineNo_L: Integer;
        LinesAlreadyExistErr: Label 'Admeasurement Scale Lines already exist. Do you want to delete and replace them by the template?';
    begin
        AdmeasProdRecordingHeader_PT.TestField("Admeasurement Scale No.");
        AdmeasScale_LT.Get(AdmeasProdRecordingHeader_PT."Admeasurement Scale No.");

        AdmeasScaleLine_LT.Reset();
        AdmeasScaleLine_LT.SetRange("Document No.", AdmeasScale_LT."No.");
        if AdmeasScaleLine_LT.Find('-') then begin
            AdmeasProdRecordingLine_LT.Reset();
            AdmeasProdRecordingLine_LT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdRecordingHeader_PT."Admeas. Prod. Dev. Doc. No.");
            AdmeasProdRecordingLine_LT.SetRange("Recording No.", AdmeasProdRecordingHeader_PT."Recording No.");
            AdmeasProdRecordingLine_LT.SetRange("Line Type", AdmeasProdRecordingLine_LT."Line Type"::Admeasurement);
            if not AdmeasProdRecordingLine_LT.IsEmpty() then
                if Confirm(LinesAlreadyExistErr) then
                    AdmeasProdRecordingLine_LT.DeleteAll()
                else
                    exit;

            NextLineNo_L := 10000;

            repeat
                AdmeasProdRecordingLine_LT.Init();
                AdmeasProdRecordingLine_LT."Admeas. Prod. Dev. Doc. No." := AdmeasProdRecordingHeader_PT."Admeas. Prod. Dev. Doc. No.";
                AdmeasProdRecordingLine_LT."Recording No." := AdmeasProdRecordingHeader_PT."Recording No.";
                AdmeasProdRecordingLine_LT.Validate("Item No.", AdmeasScaleLine_LT."Item No.");
                AdmeasProdRecordingLine_LT.Validate("Size Run", AdmeasScaleLine_LT."Size Run");
                AdmeasProdRecordingLine_LT.Validate("Line Type", AdmeasScaleLine_LT."Line Type");
                AdmeasProdRecordingLine_LT."Line No." := NextLineNo_L;
                NextLineNo_L += 10000;
                AdmeasProdRecordingLine_LT."Admeasurement Code" := AdmeasScaleLine_LT."Admeasurement Code";
                AdmeasProdRecordingLine_LT.Description := CopyStr(AdmeasScaleLine_LT.Description, 1, MaxStrLen(AdmeasProdRecordingLine_LT.Description));

                Clear(RecordRefSource_LRR);
                Clear(RecordRefDest_LRR);
                RecordRefSource_LRR.GetTable(AdmeasScaleLine_LT);
                RecordRefDest_LRR.GetTable(AdmeasProdRecordingLine_LT);

                for i := AdmeasScaleLine_LT.FieldNo("1") to AdmeasScaleLine_LT.FieldNo("20") do begin
                    FieldRefSource_LFR := RecordRefSource_LRR.Field(i);
                    CodeBuffer_L := FieldRefSource_LFR.Value();
                    case AdmeasScaleLine_LT."Line Type" of
                        AdmeasScaleLine_LT."Line Type"::Admeasurement:
                            begin
                                FieldRefDest_LFR := RecordRefDest_LRR.Field(i + 200);
                                FieldRefDest_LFR.Value := CodeBuffer_L;
                            end;
                        AdmeasScaleLine_LT."Line Type"::Size:
                            begin
                                FieldRefDest_LFR := RecordRefDest_LRR.Field(i);
                                FieldRefDest_LFR.Value := CodeBuffer_L;
                                FieldRefDest_LFR := RecordRefDest_LRR.Field(i + 200);
                                FieldRefDest_LFR.Value := CodeBuffer_L;
                            end;
                    end;
                end;

                RecordRefDest_LRR.SetTable(AdmeasProdRecordingLine_LT);
                AdmeasProdRecordingLine_LT."Admeas. Scale No." := AdmeasScaleLine_LT."Document No.";
                AdmeasProdRecordingLine_LT."Admeas. Scale Line No." := AdmeasScaleLine_LT."Line No.";
                AdmeasProdRecordingLine_LT.Tolerance := AdmeasScaleLine_LT.Tolerance;  // beterna FD 25.07.17
                AdmeasProdRecordingLine_LT.Insert();
            until AdmeasScaleLine_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetStatus(var AdmeasProdRecordingHeader_PT: Record "BET FN Admeas Prod Rcdg Hdr"; Status_P: Option Open,Finished)
    begin
        AdmeasProdRecordingHeader_PT.Validate(Status, Status_P);
        AdmeasProdRecordingHeader_PT.Modify();
    end;
}

//#pragma implicitwith restore

