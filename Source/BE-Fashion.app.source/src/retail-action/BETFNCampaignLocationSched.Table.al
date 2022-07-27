/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
table 5407732 "BET FN Campaign Location Sched"
{
    // beterna FD 05.09.18 Objekt erstellt - Übernahme aus JF

    Caption = 'Campaign Location Schedule';
    LookupPageID = "BET FN Campaign Location Sched";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Campaign No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign No.';
            Editable = false;
            NotBlank = true;
            TableRelation = Campaign;
        }
        field(2; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false),
                                            "BET FN Shop" = CONST(true));
        }
        field(3; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';
            NotBlank = true;

            trigger OnValidate()
            var
                Campaign_LT: Record Campaign;
                MustBeBeforeErr: Label '%1 must be before %2.', Comment = '%1, %2';
                EnteredDateIsBeforeStartingDateOfCampaignErr: Label 'Caution:The entered %1 is before %2 of the campaign.', Comment = '%1, %2';
            begin
                TestStatusOpen();
                if ("Starting Date" > "Ending Date") and ("Ending Date" > 0D) then
                    Error(MustBeBeforeErr, FieldCaption("Starting Date"), FieldCaption("Ending Date"));

                if "Starting Date" = 0D then
                    Error(YouHaveEnteredMsg, FieldCaption("Starting Date"));

                if "Starting Date" <> xRec."Starting Date" then begin
                    if Campaign_LT.Get("Campaign No.") then begin
                        if "Starting Date" < Campaign_LT."Starting Date" then
                            Message(EnteredDateIsBeforeStartingDateOfCampaignErr, FieldCaption("Starting Date"), Campaign_LT.FieldCaption("Starting Date"));
                    end;
                end;
            end;
        }
        field(4; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';
            NotBlank = true;

            trigger OnValidate()
            var
                Campaign_LT: Record Campaign;
                EnteredDateAfterEndDateOfCampaignMsg: Label 'Caution:The entered %1 is after %2 of the campaign.', Comment = '%1, %2';
                MustBeAfterErr: Label '%1 must be after %2.', Comment = '%1, %2';
            begin
                TestStatusOpen();
                if ("Ending Date" < "Starting Date") and ("Ending Date" > 0D) then
                    Error(MustBeAfterErr, FieldCaption("Ending Date"), FieldCaption("Starting Date"));

                if "Ending Date" = 0D then
                    Error(YouHaveEnteredMsg, FieldCaption("Ending Date"));

                if "Ending Date" <> xRec."Ending Date" then begin
                    if Campaign_LT.Get("Campaign No.") then begin
                        if "Ending Date" > Campaign_LT."Ending Date" then
                            Message(EnteredDateAfterEndDateOfCampaignMsg, FieldCaption("Ending Date"), Campaign_LT.FieldCaption("Ending Date"));
                    end;
                end;
            end;
        }
        field(5; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "Location Name"; Text[100])
        {

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Campaign Description"; Text[100])
        {

            CalcFormula = Lookup(Campaign.Description WHERE("No." = FIELD("Campaign No.")));
            Caption = 'Campaign Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(103; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
    }

    keys
    {
        key(Key1; "Campaign No.", "Location Code")
        {
            Clustered = true;
        }
        key(Key2; Status, "Location Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        Campaign_LT: Record Campaign;
    begin
        Campaign_LT.Get("Campaign No.");
        Campaign_LT.TestField("BET FN Status", Campaign_LT."BET FN Status"::Open);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        YouHaveEnteredMsg: Label 'You enter %1 .', Comment = '%1';

    procedure TestStatusOpen()
    var
        StatusMustBeOpenErr: Label 'Status must be Open.';
    begin
        if not (Status = Status::Open) then
            Error(StatusMustBeOpenErr);
    end;
}

