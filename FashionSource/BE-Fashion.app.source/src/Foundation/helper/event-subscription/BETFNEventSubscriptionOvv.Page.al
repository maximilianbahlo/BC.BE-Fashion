/// <summary>
/// [event-subscription]
/// Modules: 
/// </summary>
page 5079203 "BET FN Event Subscription Ovv"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Event Subscription Overview';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "BET FN Event Subscription Buf";
    SourceTableTemporary = true;
    Extensible = true;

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
                }
                field("Indentation Level"; Rec."Indentation Level")
                {
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                }
                field("Publisher Object Type"; Rec."Publisher Object Type")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("Publisher Object ID"; Rec."Publisher Object ID")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("No. of Publishers"; Rec."No. of Publishers")
                {
                    BlankZero = true;
                    StyleExpr = StyleExpression_G;
                }
                field("Publisher Object Name"; Rec."Publisher Object Name")
                {
                }
                field("Published Function"; Rec."Published Function")
                {
                    StyleExpr = StyleExpression_G;
                }
                field("No. of Subscribers"; Rec."No. of Subscribers")
                {
                    BlankZero = true;
                    StyleExpr = StyleExpression_G;
                }
                field("Subscriber Codeunit ID"; Rec."Subscriber Codeunit ID")
                {
                }
                field("Subscriber Object Name"; Rec."Subscriber Object Name")
                {
                }
                field("Subscriber Function"; Rec."Subscriber Function")
                {
                }
                field("Event Type"; Rec."Event Type")
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Number of Calls"; Rec."Number of Calls")
                {
                }
                field("Error Information"; Rec."Error Information")
                {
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
                    CurrPage.Update(false);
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
        StyleExpression_G := Format(SetStyle(Rec));
    end;

    trigger OnOpenPage()
    begin
        Rec.Create(Rec);
    end;

    var
        StyleExpression_G: Text[30];

    [Obsolete('#48404. Pending removal - Using wrong Datatype (31.0)', '28.0')]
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
        //StyleExpression_L := PageStyle::Subordinate;
        end;

        //Es sollte nur einen Subscriber für jeden Publisher geben
        if Rec."No. of Subscribers" > 1 then
            StyleExpression_L := 'Attention';

        exit(StyleExpression_L);
    end;

    procedure SetStyle(EventSubscriptionBuffer_PT: Record "BET FN Event Subscription Buf"): PageStyle
    var
        StyleExpression_L: PageStyle;
    begin
        StyleExpression_L := PageStyle::Standard;

        case true of
            EventSubscriptionBuffer_PT."Line Type" = EventSubscriptionBuffer_PT."Line Type"::Object:
                StyleExpression_L := PageStyle::Strong;
            EventSubscriptionBuffer_PT."Line Type" = EventSubscriptionBuffer_PT."Line Type"::Publisher:
                StyleExpression_L := PageStyle::StrongAccent;
            EventSubscriptionBuffer_PT."Line Type" = EventSubscriptionBuffer_PT."Line Type"::Subscriber:
                StyleExpression_L := PageStyle::Favorable;
            else
                StyleExpression_L := PageStyle::Standard;
        //StyleExpression_L := PageStyle::Subordinate;
        end;

        //Es sollte nur einen Subscriber für jeden Publisher geben
        if EventSubscriptionBuffer_PT."No. of Subscribers" > 1 then
            StyleExpression_L := PageStyle::Attention;

        exit(StyleExpression_L);
    end;
}

