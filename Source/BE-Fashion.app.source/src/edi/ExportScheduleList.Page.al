page 5407764 "Export Schedule List"
{
    // BEDAV AS FD 18.07.16 - Editierbarkeit in Übersicht OnAfterGetCurrRecord!

    Caption = 'Export Schedule List';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Export Schedule";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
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
                field("Use for OUT SLSRPT"; "Use for OUT SLSRPT")
                {
                }
                field("Use for OUT INVRPT"; "Use for OUT INVRPT")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Berechne nächstes Export Datum")
            {
                Caption = 'Berechne nächstes Export Datum';
                Image = CalculateHierarchy;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    CalculateNextExport(Rec);
                end;
            }
            action("Verarbeite Zeile")
            {

                trigger OnAction()
                var
                    ExportSchedule_LT: Record "Export Schedule";
                begin

                    Clear(ExportScheduleMgt_GC);
                    ExportSchedule_LT.Reset();
                    CurrPage.SetSelectionFilter(ExportSchedule_LT);
                    ExportScheduleMgt_GC.ProcessExportSchedule(ExportSchedule_LT);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        DaysEditable_G := (Recurrence = Recurrence::Week); // BEDAV AS FD 18.07.16
    end;

    trigger OnAfterGetRecord()
    begin
        // DaysEditable_G := (Recurrence = Recurrence::Week); // BEDAV AS FD 18.07.16
    end;

    var
        ExportScheduleMgt_GC: Codeunit "Export Schedule Mgt.";
        DaysEditable_G: Boolean;
}

