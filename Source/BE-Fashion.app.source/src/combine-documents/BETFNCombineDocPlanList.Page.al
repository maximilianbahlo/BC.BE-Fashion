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
        area(content)
        {
            repeater(General)
            {
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer No. field.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Name field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies what type of documents will be combined.';
                }
                field("Automatic Document Posting"; Rec."Automatic Document Posting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the resulting document will be posted automatically, without a visual check.';
                }
                field(Interval; Rec.Interval)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Interval field.';
                }
                field("Monthly Interval"; Rec."Monthly Interval")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Monthly Interval field.';
                }
                field("Specific Day"; Rec."Specific Day")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Specific Day field.';
                }
                field(Monday; Rec.Monday)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Combine Documents task will be executed on Modays.';
                }
                field(Tuesday; Rec.Tuesday)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Combine Documents task will be executed on Tuesdays.';
                }
                field(Wednesday; Rec.Wednesday)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Combine Documents task will be executed on Wednesdays.';
                }
                field(Thursday; Rec.Thursday)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Combine Documents task will be executed on Thursdays.';
                }
                field(Friday; Rec.Friday)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Combine Documents task will be executed on Fridays.';
                }
                field(Saturday; Rec.Saturday)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Combine Documents task will be executed on Saturdays.';
                }
                field(Sunday; Rec.Sunday)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Combine Documents task will be executed on Sundays.';
                }
                field("Next Execution Date"; Rec."Next Execution Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Next Execution Date field.';
                }
                field("Last Execution Date"; Rec."Last Execution")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Last Execution field.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079211; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079208; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";

                action("&Increase Next Execution Date")
                {
                    ApplicationArea = All;
                    Caption = '&Increase Next Execution Date';
                    Image = Add;
                    ToolTip = 'Increase the Next Execution Date by one iteration.';

                    trigger OnAction()
                    begin
                        Rec.IncreaseDocumentDate(Rec);
                    end;

                }
                action("&Reset Next Execution Date")
                {
                    ApplicationArea = All;
                    Caption = '&Reset Next Execution Date';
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