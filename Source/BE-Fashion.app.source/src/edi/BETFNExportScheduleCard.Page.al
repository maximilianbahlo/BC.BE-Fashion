/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407765 "BET FN Export Schedule Card"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Export Schedule Card';
    DelayedInsert = true;
    PageType = Card;
    SourceTable = "BET FN Export Schedule";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Use for OUT SLSRPT"; "Use for OUT SLSRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if used for OUT SLSRPT.';
                }
                field("Use for OUT INVRPT"; "Use for OUT INVRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if used for OUT INVRPT.';
                }
            }
            group(Zeitplan)
            {
                field(Recurrence; Recurrence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recurrence.';

                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Recurrence = Recurrence::Week);
                    end;
                }
                field("Export on Mondays"; "Export on Mondays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Mondays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Tuesdays"; "Export on Tuesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Tuesdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Wednesdays"; "Export on Wednesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Wednesdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Thursdays"; "Export on Thursdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Thursdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Fridays"; "Export on Fridays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Fridays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Saturdays"; "Export on Saturdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Saturdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Sundays"; "Export on Sundays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Sundays.';
                    Editable = DaysEditable_G;
                }
                field("Earliest Export Date"; "Earliest Export Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the earliest export date.';
                }
                field("Last Export Date"; "Last Export Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the last export date.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        DaysEditable_G := (Recurrence = Recurrence::Week);
    end;

    var
        DaysEditable_G: Boolean;
}

