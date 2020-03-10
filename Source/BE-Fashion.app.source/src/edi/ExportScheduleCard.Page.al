page 5407765 "Export Schedule Card"
{
    Caption = 'Export Schedule Card';
    DelayedInsert = true;
    PageType = Card;
    SourceTable = "Export Schedule";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Use for OUT SLSRPT"; "Use for OUT SLSRPT")
                {
                }
                field("Use for OUT INVRPT"; "Use for OUT INVRPT")
                {
                }
            }
            group(Zeitplan)
            {
                field(Recurrence; Recurrence)
                {

                    trigger OnValidate()
                    begin
                        DaysEditable_G := (Recurrence = Recurrence::Week);
                    end;
                }
                field("Export on Mondays"; "Export on Mondays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Tuesdays"; "Export on Tuesdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Wednesdays"; "Export on Wednesdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Thursdays"; "Export on Thursdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Fridays"; "Export on Fridays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Saturdays"; "Export on Saturdays")
                {
                    Editable = DaysEditable_G;
                }
                field("Export on Sundays"; "Export on Sundays")
                {
                    Editable = DaysEditable_G;
                }
                field("Earliest Export Date"; "Earliest Export Date")
                {
                }
                field("Last Export Date"; "Last Export Date")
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
        DaysEditable_G := (Recurrence = Recurrence::Week);
    end;

    var
        DaysEditable_G: Boolean;
}

