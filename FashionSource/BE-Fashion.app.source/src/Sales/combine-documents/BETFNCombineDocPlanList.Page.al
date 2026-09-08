/// <summary>
/// [combine-documents]
/// Modules: 
/// </summary>
page 5079274 "BET FN Combine Doc. Plan. List"
{
    AccessByPermission = tabledata "BET FN Combine Documents Plan." = r;
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Combine Documents Planning List';
    CardPageId = "BET FN Combine Documents Plan.";
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Combine Documents Plan.";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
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
                field(Interval; Rec.Interval)
                {
                }
                field("Monthly Interval"; Rec."Monthly Interval")
                {
                }
                field("Specific Day"; Rec."Specific Day")
                {
                }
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
                field("Next Execution Date"; Rec."Next Execution Date")
                {
                }
                field("Last Execution Date"; Rec."Last Execution")
                {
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