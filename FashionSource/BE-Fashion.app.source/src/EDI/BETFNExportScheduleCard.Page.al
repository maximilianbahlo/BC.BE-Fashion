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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Use for OUT SLSRPT"; Rec."Use for OUT SLSRPT")
                {
                }
                field("Use for OUT INVRPT"; Rec."Use for OUT INVRPT")
                {
                }
                field("Use for INVRPT Full Export"; Rec."Use for INVRPT Full Export")
                {
                }
            }
            group(Zeitplan)
            {
                field(Recurrence; Rec.Recurrence)
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37884 Pending - Replaced by enum: use Interval instead (Removed-On-Version)';
                    ObsoleteTag = '26.0';

                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Rec.Recurrence = Rec.Recurrence::Week);
                    end;
                }
                field(Interval; Rec.Interval)
                {
                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Rec.Interval = Rec.Interval::Week);
                    end;
                }
                field("Export on Mondays"; Rec."Export on Mondays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Tuesdays"; Rec."Export on Tuesdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Wednesdays"; Rec."Export on Wednesdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Thursdays"; Rec."Export on Thursdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Fridays"; Rec."Export on Fridays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Saturdays"; Rec."Export on Saturdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Sundays"; Rec."Export on Sundays")
                {
                    Editable = DaysEditable_G;
                }
                field("Earliest Export Date"; Rec."Earliest Export Date")
                {
                }
                field("Last Export Date"; Rec."Last Export Date")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        DaysEditable_G := (Rec.Interval = Rec.Interval::Week);
    end;

    var
        DaysEditable_G: Boolean;
}