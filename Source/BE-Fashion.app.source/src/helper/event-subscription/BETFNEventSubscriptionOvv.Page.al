/// <summary>
/// [event-subscription]
/// Modules: 
/// </summary>
page 5079203 "BET FN Event Subscription Ovv"
{
    // beterna ZN SKe 29.03.2017 erstellt für DEV.

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Event Subscription Overview';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "BET FN Event Subscription Buf";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = "Indentation Level";
                ShowAsTree = true;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Indentation Level"; "Indentation Level")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Line Type"; "Line Type")
                {
                    ApplicationArea = All;
                }
                field("Publisher Object Type"; "Publisher Object Type")
                {
                    ApplicationArea = All;
                    StyleExpr = StyleExpression_G;
                }
                field("Publisher Object ID"; "Publisher Object ID")
                {
                    ApplicationArea = All;
                    StyleExpr = StyleExpression_G;
                }
                field("No. of Publishers"; "No. of Publishers")
                {
                    ApplicationArea = All;
                    BlankZero = true;
                    StyleExpr = StyleExpression_G;
                }
                field("Publisher Object Name"; "Publisher Object Name")
                {
                    ApplicationArea = All;
                }
                field("Published Function"; "Published Function")
                {
                    ApplicationArea = All;
                    StyleExpr = StyleExpression_G;
                }
                field("No. of Subscribers"; "No. of Subscribers")
                {
                    ApplicationArea = All;
                    BlankZero = true;
                    StyleExpr = StyleExpression_G;
                }
                field("Subscriber Codeunit ID"; "Subscriber Codeunit ID")
                {
                    ApplicationArea = All;
                }
                field("Subscriber Object Name"; "Subscriber Object Name")
                {
                    ApplicationArea = All;
                }
                field("Subscriber Function"; "Subscriber Function")
                {
                    ApplicationArea = All;
                }
                field("Event Type"; "Event Type")
                {
                    ApplicationArea = All;
                }
                field(Active; Active)
                {
                    ApplicationArea = All;
                }
                field("Number of Calls"; "Number of Calls")
                {
                    ApplicationArea = All;
                }
                field("Error Information"; "Error Information")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Calculate)
            {
                ApplicationArea = All;
                Caption = 'Calculate';
                Image = CalculateHierarchy;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Create(Rec);
                    CurrPage.Update();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        StyleExpression_G := SetStyleExpression(Rec);
    end;

    trigger OnOpenPage()
    begin
        Create(Rec);
    end;

    var
        StyleExpression_G: Text[30];

    [Scope('OnPrem')]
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
        if "No. of Subscribers" > 1 then
            StyleExpression_L := 'Attention';

        exit(StyleExpression_L);
    end;
}

