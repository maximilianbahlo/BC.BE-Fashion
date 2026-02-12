/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5407729 "BET FN Admeas Prod Rcdg Hdr"
{

    Caption = 'Admeas. Prod. Recording Header';
    DrillDownPageId = "BET FN Admeas Prod Rcdg Lt";
    LookupPageId = "BET FN Admeas Prod Rcdg Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Admeas Prod Rcdg Ln" = rid,
                      tabledata "BET FN Admeas Prod Rcdg Hdr" = rim,
                      tabledata "BET FN Admeas Prod Rec Txt" = rd,
                      tabledata "BET FN Admeasurement Scale" = r,
                      tabledata "BET FN Admeasurement Scale Ln" = r,
                      tabledata "BET FN Sample Type" = r;

    fields
    {
        field(1; "Admeas. Prod. Dev. Doc. No."; Code[20])
        {
            Caption = 'Admeas. Prod. Dev. Doc. No.';
            ToolTip = 'Specifies the Admeas. Prod. Dev. Doc. No.';
        }
        field(2; "Recording No."; Integer)
        {
            Caption = 'Recording No.';
            ToolTip = 'Specifies the Recording No.';
        }
        field(3; "Sample Type"; Code[10])
        {
            Caption = 'Sample Type';
            TableRelation = "BET FN Sample Type";
            ToolTip = 'Specifies the Sample Type.';
            trigger OnValidate()
            var
                BETFNSampleType: Record "BET FN Sample Type";
            begin
                if BETFNSampleType.Get("Sample Type") then
                    Description := BETFNSampleType.Description;
            end;
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(5; "Admeasurement Scale No."; Code[20])
        {
            Caption = 'Admeasurement Scale No.';
            Editable = false;
            ToolTip = 'Specifies the Admeasurement Scale No.';
        }
        field(6; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Finished';
            OptionMembers = Open,Finished;
            ToolTip = 'Specifies the Status.';
        }
        field(7; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(8; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(10; "Last Date/Time Modified"; DateTime)
        {
            Caption = 'Last Date/Time Modified';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the timestamp of the last modification.';
        }
        field(11; "Last Modified by User"; Code[50])
        {
            Caption = 'Last Modified by User';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the modifying user.';
        }
        field(12; "Creation Date/Time"; DateTime)
        {
            Caption = 'Creation Date/Time';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creation date and the creation time.';
        }
        field(13; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating user.';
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
        BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln";
        BETFNAdmeasProdRecTxt: Record "BET FN Admeas Prod Rec Txt";
    begin
        BETFNAdmeasProdRcdgLn.Reset();
        BETFNAdmeasProdRcdgLn.SetRange("Admeas. Prod. Dev. Doc. No.", "Admeas. Prod. Dev. Doc. No.");
        BETFNAdmeasProdRcdgLn.SetRange("Recording No.", "Recording No.");
        if not BETFNAdmeasProdRcdgLn.IsEmpty() then
            BETFNAdmeasProdRcdgLn.DeleteAll();

        BETFNAdmeasProdRecTxt.Reset();
        BETFNAdmeasProdRecTxt.SetRange("Admeas. Prod. Dev. Doc. No.", "Admeas. Prod. Dev. Doc. No.");
        BETFNAdmeasProdRecTxt.SetRange("Recording No.", "Recording No.");
        if not BETFNAdmeasProdRecTxt.IsEmpty() then
            BETFNAdmeasProdRecTxt.DeleteAll();
    end;


    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;


    /// <summary>
    /// Create new recording.
    /// </summary>
    /// <param name="BETFNAdmeasProdDvlpmt">Record "BET FN Admeas Prod Dvlpmt".</param>
    /// <param name="BETFNAdmeasProdRcdgHdr">VAR Record "BET FN Admeas Prod Rcdg Hdr".</param>
    /// <param name="Confirm">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CreateNewRecording(BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt"; var BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr"; Confirm: Boolean): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        NextRecordingNo: Integer;
        CreateNewRecordingQst: Label 'Do you really want to create a new recording for %1 %2?', Comment = '%1: AdmeasProdDevelopment.TableCaption(), %2: AdmeasProdDevelopment."No."';
    begin
        if Confirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateNewRecordingQst, BETFNAdmeasProdDvlpmt.TableCaption(), BETFNAdmeasProdDvlpmt."No."), false) then
                exit(false);

        BETFNAdmeasProdDvlpmt.TestField("Item No.");
        BETFNAdmeasProdDvlpmt.TestField("Size Run");
        BETFNAdmeasProdDvlpmt.TestField("Admeasurement Scale No.");

        BETFNAdmeasProdRcdgHdr.Reset();
        BETFNAdmeasProdRcdgHdr.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdDvlpmt."No.");
        if BETFNAdmeasProdRcdgHdr.FindLast() then
            NextRecordingNo := BETFNAdmeasProdRcdgHdr."Recording No." + 1
        else
            NextRecordingNo := 1;

        BETFNAdmeasProdRcdgHdr.Init();
        BETFNAdmeasProdRcdgHdr."Admeas. Prod. Dev. Doc. No." := BETFNAdmeasProdDvlpmt."No.";
        BETFNAdmeasProdRcdgHdr."Recording No." := NextRecordingNo;
        BETFNAdmeasProdRcdgHdr."Item No." := BETFNAdmeasProdDvlpmt."Item No.";
        BETFNAdmeasProdRcdgHdr."Size Run" := BETFNAdmeasProdDvlpmt."Size Run";
        BETFNAdmeasProdRcdgHdr."Admeasurement Scale No." := BETFNAdmeasProdDvlpmt."Admeasurement Scale No.";
        BETFNAdmeasProdRcdgHdr.Insert(true);

        TransferAdmeasScale(BETFNAdmeasProdRcdgHdr);


        exit(true);
    end;

    local procedure TransferAdmeasScale(var BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr")
    var
        BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln";
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNAdmeasurementScaleLn: Record "BET FN Admeasurement Scale Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        RecordRefDest: RecordRef;
        RecordRefSource: RecordRef;
        FieldRefDest: FieldRef;
        FieldRefSource: FieldRef;
        CodeBuffer: Code[20];
        i: Integer;
        NextLineNo: Integer;
        LinesAlreadyExistErr: Label 'Admeasurement Scale Lines already exist. Do you want to delete and replace them by the template?';
    begin
        BETFNAdmeasProdRcdgHdr.TestField("Admeasurement Scale No.");
        BETFNAdmeasurementScale.Get(BETFNAdmeasProdRcdgHdr."Admeasurement Scale No.");

        BETFNAdmeasurementScaleLn.Reset();
        BETFNAdmeasurementScaleLn.SetRange("Document No.", BETFNAdmeasurementScale."No.");
        if BETFNAdmeasurementScaleLn.Find('-') then begin
            BETFNAdmeasProdRcdgLn.Reset();
            BETFNAdmeasProdRcdgLn.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdRcdgHdr."Admeas. Prod. Dev. Doc. No.");
            BETFNAdmeasProdRcdgLn.SetRange("Recording No.", BETFNAdmeasProdRcdgHdr."Recording No.");
            BETFNAdmeasProdRcdgLn.SetRange("Line Type", BETFNAdmeasProdRcdgLn."Line Type"::Admeasurement);
            if not BETFNAdmeasProdRcdgLn.IsEmpty() then
                if ConfirmManagement.GetResponse(LinesAlreadyExistErr, false) then
                    BETFNAdmeasProdRcdgLn.DeleteAll()
                else
                    exit;

            NextLineNo := 10000;

            repeat
                BETFNAdmeasProdRcdgLn.Init();
                BETFNAdmeasProdRcdgLn."Admeas. Prod. Dev. Doc. No." := BETFNAdmeasProdRcdgHdr."Admeas. Prod. Dev. Doc. No.";
                BETFNAdmeasProdRcdgLn."Recording No." := BETFNAdmeasProdRcdgHdr."Recording No.";
                BETFNAdmeasProdRcdgLn.Validate("Item No.", BETFNAdmeasurementScaleLn."Item No.");
                BETFNAdmeasProdRcdgLn.Validate("Size Run", BETFNAdmeasurementScaleLn."Size Run");
                BETFNAdmeasProdRcdgLn.Validate("Line Type", BETFNAdmeasurementScaleLn."Line Type");
                BETFNAdmeasProdRcdgLn."Line No." := NextLineNo;
                NextLineNo += 10000;
                BETFNAdmeasProdRcdgLn."Admeasurement Code" := BETFNAdmeasurementScaleLn."Admeasurement Code";
                BETFNAdmeasProdRcdgLn.Description := CopyStr(BETFNAdmeasurementScaleLn.Description, 1, MaxStrLen(BETFNAdmeasProdRcdgLn.Description));

                Clear(RecordRefSource);
                Clear(RecordRefDest);
                RecordRefSource.GetTable(BETFNAdmeasurementScaleLn);
                RecordRefDest.GetTable(BETFNAdmeasProdRcdgLn);

                for i := BETFNAdmeasurementScaleLn.FieldNo("1") to BETFNAdmeasurementScaleLn.FieldNo("20") do begin
                    FieldRefSource := RecordRefSource.Field(i);
                    CodeBuffer := FieldRefSource.Value();
                    case BETFNAdmeasurementScaleLn."Line Type" of
                        BETFNAdmeasurementScaleLn."Line Type"::Admeasurement:
                            begin
                                FieldRefDest := RecordRefDest.Field(i + 200);
                                FieldRefDest.Value := CodeBuffer;
                            end;
                        BETFNAdmeasurementScaleLn."Line Type"::Size:
                            begin
                                FieldRefDest := RecordRefDest.Field(i);
                                FieldRefDest.Value := CodeBuffer;
                                FieldRefDest := RecordRefDest.Field(i + 200);
                                FieldRefDest.Value := CodeBuffer;
                            end;
                    end;
                end;

                RecordRefDest.SetTable(BETFNAdmeasProdRcdgLn);
                BETFNAdmeasProdRcdgLn."Admeas. Scale No." := BETFNAdmeasurementScaleLn."Document No.";
                BETFNAdmeasProdRcdgLn."Admeas. Scale Line No." := BETFNAdmeasurementScaleLn."Line No.";
                BETFNAdmeasProdRcdgLn.Tolerance := BETFNAdmeasurementScaleLn.Tolerance;
                BETFNAdmeasProdRcdgLn.Insert();
            until BETFNAdmeasurementScaleLn.Next() = 0;
        end;
    end;

    /// <summary>
    /// Set Status.
    /// </summary>
    /// <param name="BETFNAdmeasProdRcdgHdr">VAR Record "BET FN Admeas Prod Rcdg Hdr".</param>
    /// <param name="StatusParam">Option Open,Finished.</param>
    procedure SetStatus(var BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr"; StatusParam: Option Open,Finished)
    begin
        BETFNAdmeasProdRcdgHdr.Validate(Status, StatusParam);
        BETFNAdmeasProdRcdgHdr.Modify();
    end;
}
