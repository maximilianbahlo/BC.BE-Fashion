page 5079203 "Event Subscription Overview"
{
    // beterna ZN SKe 29.03.2017 erstellt für DEV.

    Caption = 'Event Subscription Overview';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "Event Subscription Buffer";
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
                    Visible = false;
                }
                field("Indentation Level"; "Indentation Level")
                {
                    Visible = false;
                }
                field("Line Type"; "Line Type")
                {
                }
                field("Publisher Object Type"; "Publisher Object Type")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Publisher Object ID"; "Publisher Object ID")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("No. of Publishers"; "No. of Publishers")
                {
                    BlankZero = true;
                    StyleExpr = StyleExpression_G;
                }
                field("Publisher Object Name"; "Publisher Object Name")
                {
                }
                field("Published Function"; "Published Function")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("No. of Subscribers"; "No. of Subscribers")
                {
                    BlankZero = true;
                    StyleExpr = StyleExpression_G;
                }
                field("Subscriber Codeunit ID"; "Subscriber Codeunit ID")
                {
                }
                field("Subscriber Object Name"; "Subscriber Object Name")
                {
                }
                field("Subscriber Function"; "Subscriber Function")
                {
                }
                field("Event Type"; "Event Type")
                {
                }
                field(Active; Active)
                {
                }
                field("Number of Calls"; "Number of Calls")
                {
                }
                field("Error Information"; "Error Information")
                {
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
                Caption = 'Calculate';
                Image = CalculateHierarchy;
                Promoted = true;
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
    procedure SetStyleExpression(EventSubscriptionBuffer_PT: Record "Event Subscription Buffer"): Text[30]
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

