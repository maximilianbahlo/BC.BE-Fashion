/// <summary>
/// [combine-documents]
/// Modules: 
/// </summary>
page 5079275 "BET FN Combine Documents Plan."
{
    AutoSplitKey = true;
    UsageCategory = None;
    Caption = 'Combine Documents Planning';
    PageType = Card;
    SourceTable = "BET FN Combine Documents Plan.";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Customer No."; Rec."Customer No.")
                {
                }
                field("Customer Name"; Rec."Customer Name")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Automatic Document Posting"; Rec."Automatic Document Posting")
                {
                }
            }
            group("Execution Interval")
            {
                Caption = 'Execution Interval';

                field(Interval; Rec.Interval)
                {
                    trigger OnValidate()
                    begin
                        SetEditable(Rec, true);
                    end;
                }
                field("Monthly Interval"; Rec."Monthly Interval")
                {
                    Editable = MonthlyEdit;
                    trigger OnValidate()
                    begin
                        SetEditable(Rec, true);
                    end;
                }
                field("Specific Day"; Rec."Specific Day")
                {
                    Editable = SpecificDayEdit;
                }
                field("Next Execution Date"; Rec."Next Execution Date")
                {
                }
                group(Group)
                {
                    Caption = 'Weekly Execution';
                    Editable = WeeklyEdit;

                    field(Monday; Rec.Monday)
                    {
                    }
                    field(Tuesday; Rec.Tuesday)
                    {
                    }
                    field(Wednesday; Rec.Wednesday)
                    {
                    }
                    field(Thursday; Rec.Thursday)
                    {
                    }
                    field(Friday; Rec.Friday)
                    {
                    }
                    field(Saturday; Rec.Saturday)
                    {
                    }
                    field(Sunday; Rec.Sunday)
                    {
                    }
                }
            }
            group("Document Creation")
            {
                Caption = 'Document Creation';

                field("Filter Date On"; Rec."Filter Date On")
                {
                }
                field("Filter Date Until"; Rec."Filter Date Until")
                {
                }
                field("Calculation Until"; Rec."Calculation Until")
                {
                }
            }
            group(History)
            {
                Caption = 'History';

                field("Last Execution Date"; Rec."Last Execution")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";

                action("&Increase Next Execution Date")
                {
                    Caption = 'Increase Next Execution Date';
                    Image = Add;
                    ToolTip = 'Increase the Next Execution Date by one iteration.';

                    trigger OnAction()
                    begin
                        Rec.IncreaseDocumentDate(Rec);
                    end;

                }
                action("&Reset Next Execution Date")
                {
                    Caption = 'Reset Next Execution Date';
                    Image = Restore;
                    ToolTip = 'Reset the Next Execution Date to the closest date calculated for the current workdate.';

                    trigger OnAction()
                    begin
                        Rec.SetDocumentDate(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Increase Next Execution Date_Promoted"; "&Increase Next Execution Date")
                {
                }
                actionref("&Reset Next Execution Date_Promoted"; "&Reset Next Execution Date")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetEditable(Rec, false);
    end;

    var
        MonthlyEdit: Boolean;
        SpecificDayEdit: Boolean;
        WeeklyEdit: Boolean;

    /// <summary>
    /// Sets the Editable property of Interval-specific fields on the page.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record that is being displayed.</param>
    /// <param name="WithSaveRecord">If true, a CurrPage.SaveRecord will be performed before updating.</param>
    local procedure SetEditable(BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan."; WithSaveRecord: Boolean)
    begin
        if WithSaveRecord then
            CurrPage.SaveRecord();

        WeeklyEdit := false;
        MonthlyEdit := false;
        SpecificDayEdit := false;

        case BETFNCombineDocumentsPlan.Interval of
            BETFNCombineDocumentsPlan.Interval::Weekly:
                WeeklyEdit := true;
            BETFNCombineDocumentsPlan.Interval::Monthly:
                begin
                    MonthlyEdit := true;
                    if BETFNCombineDocumentsPlan."Monthly Interval" = BETFNCombineDocumentsPlan."Monthly Interval"::"Specific Day" then
                        SpecificDayEdit := true;
                end;
        end;
        CurrPage.Update(false);
    end;
}