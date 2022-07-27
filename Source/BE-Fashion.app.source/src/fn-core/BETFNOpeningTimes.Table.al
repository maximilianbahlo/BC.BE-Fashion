/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079265 "BET FN Opening Times"
{
    Caption = 'Opening Times';
    DataCaptionFields = "Location Code";
    DrillDownPageID = "BET FN Opening Times";
    LookupPageID = "BET FN Opening Times";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(2; Weekday; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Weekday';
            OptionCaption = 'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday';
            OptionMembers = Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday;
        }
        field(3; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(4; "Open from"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Open from';

            trigger OnValidate()
            begin
                CalculateHours();
            end;
        }
        field(5; "Open till"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Open till';

            trigger OnValidate()
            begin
                CalculateHours();
            end;
        }
        field(6; "Open from (2)"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Open from (2)';

            trigger OnValidate()
            begin
                CalculateHours();
            end;
        }
        field(7; "Open till (2)"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Open till (2)';

            trigger OnValidate()
            begin
                CalculateHours();
            end;
        }
        field(10; Hours; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Hours';
        }
    }

    keys
    {
        key(Key1; "Location Code", "Start Date", Weekday)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;


    procedure CalculateHours()
    begin
        Hours := 0;
        if ("Open from" <> 0T) and ("Open till" <> 0T) then
            Hours := Round(("Open till" - "Open from") / 3600000);
    end;
}

