/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079265 "BET FN Opening Times"
{
    Caption = 'Opening Times';
    DataCaptionFields = "Location Code";
    DrillDownPageId = "BET FN Opening Times";
    LookupPageId = "BET FN Opening Times";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(2; Weekday; Option)
        {
            Caption = 'Weekday';
            OptionCaption = 'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday';
            OptionMembers = Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday;
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(4; "Open from"; Time)
        {
            Caption = 'Open from';

            trigger OnValidate()
            begin
                CalculateHours();
            end;
        }
        field(5; "Open till"; Time)
        {
            Caption = 'Open till';

            trigger OnValidate()
            begin
                CalculateHours();
            end;
        }
        field(6; "Open from (2)"; Time)
        {
            Caption = 'Open from (2)';

            trigger OnValidate()
            begin
                CalculateHours();
            end;
        }
        field(7; "Open till (2)"; Time)
        {
            Caption = 'Open till (2)';

            trigger OnValidate()
            begin
                CalculateHours();
            end;
        }
        field(10; Hours; Decimal)
        {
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


    /// <summary>
    /// CalculateHours.
    /// </summary>
    procedure CalculateHours()
    begin
        Hours := 0;
        if ("Open from" <> 0T) and ("Open till" <> 0T) then
            Hours := Round(("Open till" - "Open from") / 3600000);
    end;
}

