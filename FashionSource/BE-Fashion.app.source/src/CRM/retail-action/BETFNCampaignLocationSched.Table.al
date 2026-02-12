/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
table 5407732 "BET FN Campaign Location Sched"
{

    Caption = 'Campaign Location Schedule';
    LookupPageId = "BET FN Campaign Location Sched";
    DrillDownPageId = "BET FN Campaign Location Sched";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Campaign" = r;

    fields
    {
        field(1; "Campaign No."; Code[20])
        {
            Caption = 'Campaign No.';
            Editable = false;
            NotBlank = true;
            TableRelation = Campaign;
            ToolTip = 'Specifies the Campaign No.';
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location where("Use As In-Transit" = const(false),
                                            "BET FN Shop" = const(true));
            ToolTip = 'Specifies the Location Code.';
        }
        field(3; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            NotBlank = true;
            ToolTip = 'Specifies the Starting Date.';
            trigger OnValidate()
            var
                Campaign_LT: Record Campaign;
                EnteredDateIsBeforeStartingDateOfCampaignErr: Label 'Caution:The entered %1 is before %2 of the campaign.', Comment = '%1, %2';
                MustBeBeforeErr: Label '%1 must be before %2.', Comment = '%1, %2';
            begin
                TestStatusOpen();
                if ("Starting Date" > "Ending Date") and ("Ending Date" > 0D) then
                    Error(MustBeBeforeErr, FieldCaption("Starting Date"), FieldCaption("Ending Date"));

                if "Starting Date" = 0D then
                    Error(YouHaveEnteredMsg, FieldCaption("Starting Date"));

                if "Starting Date" <> xRec."Starting Date" then
                    if Campaign_LT.Get("Campaign No.") then
                        if "Starting Date" < Campaign_LT."Starting Date" then
                            Message(EnteredDateIsBeforeStartingDateOfCampaignErr, FieldCaption("Starting Date"), Campaign_LT.FieldCaption("Starting Date"));
            end;
        }
        field(4; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            NotBlank = true;
            ToolTip = 'Specifies the Ending Date.';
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

                if "Ending Date" <> xRec."Ending Date" then
                    if Campaign_LT.Get("Campaign No.") then
                        if "Ending Date" > Campaign_LT."Ending Date" then
                            Message(EnteredDateAfterEndDateOfCampaignMsg, FieldCaption("Ending Date"), Campaign_LT.FieldCaption("Ending Date"));
            end;
        }
        field(5; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(10; "Location Name"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Location Name.';
        }
        field(11; "Campaign Description"; Text[100])
        {

            CalcFormula = lookup(Campaign.Description where("No." = field("Campaign No.")));
            Caption = 'Campaign Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Campaign Description.';
        }
        field(102; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(103; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies if document is canceled.';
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

