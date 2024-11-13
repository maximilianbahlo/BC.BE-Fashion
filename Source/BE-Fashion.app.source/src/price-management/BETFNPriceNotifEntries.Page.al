/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5407561 "BET FN Price Notif. Entries"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Notification Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Notif. Entry";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                    Visible = EntryNoVisible;
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ToolTip = 'Specifies the Location Name.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    StyleExpr = StatusColor;
                }
                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the Inventory.';
                }
                field("Transfer Inventory"; Rec."Transfer Inventory")
                {
                    ToolTip = 'Specifies the Transfer Inventory.';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ToolTip = 'Specifies the Reduction Date.';
                }
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                    ToolTip = 'Specifies the Current Gross Sales Price.';
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
                    ToolTip = 'Specifies the New Gross Sales Price.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Complete)
            {
                Caption = 'Complete (Selection)';
                ToolTip = 'Mark as Complete when relabeling is done.';
                Image = CompleteLine;
                Gesture = RightSwipe;
                Scope = Repeater;

                trigger OnAction()
                var
                    BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    BETFNPriceNotifEntry.Reset();
                    CurrPage.SetSelectionFilter(BETFNPriceNotifEntry);
                    BETFNPriceMgt.CompleteOpenSelection(BETFNPriceNotifEntry, true);
                    CurrPage.Update(false);
                end;
            }
            action(Open)
            {
                Caption = 'Open (Selection)';
                ToolTip = 'Mark as Open.';
                Image = NewStatusChange;
                Gesture = LeftSwipe;
                Scope = Repeater;

                trigger OnAction()
                var
                    BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    BETFNPriceNotifEntry.Reset();
                    CurrPage.SetSelectionFilter(BETFNPriceNotifEntry);
                    BETFNPriceMgt.CompleteOpenSelection(BETFNPriceNotifEntry, false);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Complete Promoted"; Complete)
                {
                }
                actionref("Open Promoted"; Open)
                {
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    trigger OnOpenPage()
    begin
        if Rec.GetFilter("Document No.") <> '' then
            EntryNoVisible := false
        else
            EntryNoVisible := true;
    end;

    procedure SetStyle()
    begin
        case Rec.Status of
            Rec.Status::Open:
                StatusColor := 'Favorable';
            Rec.Status::Completed:
                StatusColor := 'Unfavorable';
        end;
    end;

    var
        EntryNoVisible: Boolean;
        StatusColor: Text;
}

