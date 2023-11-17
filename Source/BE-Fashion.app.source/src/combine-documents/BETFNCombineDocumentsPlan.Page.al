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

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the value of the Customer No. field.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the value of the Customer Name field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies what type of documents will be combined.';
                }
                field("Automatic Document Posting"; Rec."Automatic Document Posting")
                {
                    ToolTip = 'Specifies if the resulting document will be posted automatically, without a visual check.';
                }
            }
            group("Execution Interval")
            {
                Caption = 'Execution Interval';

                field(Interval; Rec.Interval)
                {
                    ToolTip = 'Specifies the value of the Interval field.';

                    trigger OnValidate()
                    begin
                        SetEditable(Rec, true);
                    end;
                }
                field("Monthly Interval"; Rec."Monthly Interval")
                {
                    Editable = MonthlyEdit;
                    ToolTip = 'Specifies the value of the Monthly Interval field.';

                    trigger OnValidate()
                    begin
                        SetEditable(Rec, true);
                    end;
                }
                field("Specific Day"; Rec."Specific Day")
                {
                    Editable = SpecificDayEdit;
                    ToolTip = 'Specifies the value of the Specific Day field.';
                }
                field("Next Execution Date"; Rec."Next Execution Date")
                {
                    ToolTip = 'Specifies the value of the Next Execution Date field.';
                }
                group(Group)
                {
                    Caption = 'Weekly Execution';
                    Editable = WeeklyEdit;

                    field(Monday; Rec.Monday)
                    {
                        ToolTip = 'Specifies if the Combine Documents task will be executed on Modays.';
                    }
                    field(Tuesday; Rec.Tuesday)
                    {
                        ToolTip = 'Specifies if the Combine Documents task will be executed on Tuesdays.';
                    }
                    field(Wednesday; Rec.Wednesday)
                    {
                        ToolTip = 'Specifies if the Combine Documents task will be executed on Wednesdays.';
                    }
                    field(Thursday; Rec.Thursday)
                    {
                        ToolTip = 'Specifies if the Combine Documents task will be executed on Thursdays.';
                    }
                    field(Friday; Rec.Friday)
                    {
                        ToolTip = 'Specifies if the Combine Documents task will be executed on Fridays.';
                    }
                    field(Saturday; Rec.Saturday)
                    {
                        ToolTip = 'Specifies if the Combine Documents task will be executed on Saturdays.';
                    }
                    field(Sunday; Rec.Sunday)
                    {
                        ToolTip = 'Specifies if the Combine Documents task will be executed on Sundays.';
                    }
                }
            }
            group("Document Creation")
            {
                Caption = 'Document Creation';

                field("Filter Date On"; Rec."Filter Date On")
                {
                    ToolTip = 'Specifies the field that will be used to filter the date on.';
                }
                field("Filter Date Until"; Rec."Filter Date Until")
                {
                    ToolTip = 'Specifies the value of the Filter Date Until field.';
                }
                field("Calculation Until"; Rec."Calculation Until")
                {
                    ToolTip = 'Specifies the maximum date of the documents to be combined.';
                }
            }
            group(History)
            {
                Caption = 'History';

                field("Last Execution Date"; Rec."Last Execution")
                {
                    ToolTip = 'Specifies the value of the Last Execution field.';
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
    /// <param name="FromValidation">If true, a CurrPage.SaveRecord will be performed before updating.</param>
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