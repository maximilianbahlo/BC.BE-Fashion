/// <summary>
/// [event-subscription]
/// Modules: 
/// </summary>
page 5079203 "BET FN Event Subscription Ovv"
{
    // beterna ZN SKe 29.03.2017 erstellt für DEV.

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Event Subscription Overview';
    Editable = false;
    PageType = Worksheet;
    AnalysisModeEnabled = false;
    SourceTable = "BET FN Event Subscription Buf";
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec."Indentation Level";
                ShowAsTree = true;
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Indentation Level"; Rec."Indentation Level")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Indentation Level.';
                }
                field("Line Type"; Rec."Line Type")
                {
                    ToolTip = 'Specifies the Line Type.';
                }
                field("Publisher Object Type"; Rec."Publisher Object Type")
                {
                    StyleExpr = StyleExpression_G;
                    ToolTip = 'Specifies the Publisher Object Type.';
                }
                field("Publisher Object ID"; Rec."Publisher Object ID")
                {
                    StyleExpr = StyleExpression_G;
                    ToolTip = 'Specifies the Publisher Object ID.';
                }
                field("No. of Publishers"; Rec."No. of Publishers")
                {
                    BlankZero = true;
                    StyleExpr = StyleExpression_G;
                    ToolTip = 'Specifies the number of publishers.';
                }
                field("Publisher Object Name"; Rec."Publisher Object Name")
                {
                    ToolTip = 'Specifies the Publisher Object Name.';
                }
                field("Published Function"; Rec."Published Function")
                {
                    StyleExpr = StyleExpression_G;
                    ToolTip = 'Specifies the Published Function.';
                }
                field("No. of Subscribers"; Rec."No. of Subscribers")
                {
                    BlankZero = true;
                    StyleExpr = StyleExpression_G;
                    ToolTip = 'Specifies the number of subscribers.';
                }
                field("Subscriber Codeunit ID"; Rec."Subscriber Codeunit ID")
                {
                    ToolTip = 'Specifies the Subscriber Codeunit ID.';
                }
                field("Subscriber Object Name"; Rec."Subscriber Object Name")
                {
                    ToolTip = 'Specifies the Subscriber Object Name.';
                }
                field("Subscriber Function"; Rec."Subscriber Function")
                {
                    ToolTip = 'Specifies the Subscriber Function.';
                }
                field("Event Type"; Rec."Event Type")
                {
                    ToolTip = 'Specifies the Event Type.';
                }
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies Active.';
                }
                field("Number of Calls"; Rec."Number of Calls")
                {
                    ToolTip = 'Specifies the number of calls.';
                }
                field("Error Information"; Rec."Error Information")
                {
                    ToolTip = 'Specifies the error information.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Calculate)
            {
                Caption = 'Calculate';
                ToolTip = 'Calculate.';
                Image = CalculateHierarchy;

                trigger OnAction()
                begin
                    Rec.Create(Rec);
                    CurrPage.Update();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate_Promoted; Calculate)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        StyleExpression_G := SetStyleExpression(Rec);
    end;

    trigger OnOpenPage()
    begin
        Rec.Create(Rec);
    end;

    var
        StyleExpression_G: Text[30];

    procedure SetStyleExpression(EventSubscriptionBuffer_PT: Record "BET FN Event Subscription Buf"): Text[30]
    var
        StyleExpression_L: Text[30];
    begin
        StyleExpression_L := 'Standard';

        case true of
            EventSubscriptionBuffer_PT."Line Type" = EventSubscriptionBuffer_PT."Line Type"::Object:
                StyleExpression_L := 'Strong';
            EventSubscriptionBuffer_PT."Line Type" = EventSubscriptionBuffer_PT."Line Type"::Publisher:
                StyleExpression_L := 'StrongAccent';
            EventSubscriptionBuffer_PT."Line Type" = EventSubscriptionBuffer_PT."Line Type"::Subscriber:
                StyleExpression_L := 'Favorable';
            else
                StyleExpression_L := 'Standard';
        //StyleExpression_L := 'Subordinate';
        end;

        //Es sollte nur einen Subscriber für jeden Publisher geben
        if Rec."No. of Subscribers" > 1 then
            StyleExpression_L := 'Attention';

        exit(StyleExpression_L);
    end;
}

