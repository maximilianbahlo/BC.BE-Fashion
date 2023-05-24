/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407765 "BET FN Export Schedule Card"
{

    Caption = 'Export Schedule Card';
    DelayedInsert = true;
    PageType = Card;
    SourceTable = "BET FN Export Schedule";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Use for OUT SLSRPT"; Rec."Use for OUT SLSRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if used for OUT SLSRPT.';
                }
                field("Use for OUT INVRPT"; Rec."Use for OUT INVRPT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if used for OUT INVRPT.';
                }
                field("Use for INVRPT Full Export"; Rec."Use for INVRPT Full Export")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Use for INVRPT Full Export field.';
                }
            }
            group(Zeitplan)
            {
                field(Recurrence; Rec.Recurrence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recurrence.';

                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Rec.Recurrence = Rec.Recurrence::Week);
                    end;
                }
                field("Export on Mondays"; Rec."Export on Mondays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Mondays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Tuesdays"; Rec."Export on Tuesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Tuesdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Wednesdays"; Rec."Export on Wednesdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Wednesdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Thursdays"; Rec."Export on Thursdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Thursdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Fridays"; Rec."Export on Fridays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Fridays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Saturdays"; Rec."Export on Saturdays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Saturdays.';
                    Editable = DaysEditable_G;
                }
                field("Export on Sundays"; Rec."Export on Sundays")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Export is active on Sundays.';
                    Editable = DaysEditable_G;
                }
                field("Earliest Export Date"; Rec."Earliest Export Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the earliest export date.';
                }
                field("Last Export Date"; Rec."Last Export Date")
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
        DaysEditable_G := (Rec.Recurrence = Rec.Recurrence::Week);
    end;

    var
        DaysEditable_G: Boolean;
}