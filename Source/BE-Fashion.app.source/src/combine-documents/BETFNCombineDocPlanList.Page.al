/// <summary>
/// [combine-documents]
/// Modules: 
/// </summary>
page 5079274 "BET FN Combine Doc. Plan. List"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Combine Documents Planning List';
    CardPageId = "BET FN Combine Documents Plan.";
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Combine Documents Plan.";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
                field(Interval; Rec.Interval)
                {
                    ToolTip = 'Specifies the value of the Interval field.';
                }
                field("Monthly Interval"; Rec."Monthly Interval")
                {
                    ToolTip = 'Specifies the value of the Monthly Interval field.';
                }
                field("Specific Day"; Rec."Specific Day")
                {
                    ToolTip = 'Specifies the value of the Specific Day field.';
                }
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
                field("Next Execution Date"; Rec."Next Execution Date")
                {
                    ToolTip = 'Specifies the value of the Next Execution Date field.';
                }
                field("Last Execution Date"; Rec."Last Execution")
                {
                    ToolTip = 'Specifies the value of the Last Execution field.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079211; Links)
            {
            }
            systempart(Control5079208; Notes)
            {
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
    }
}