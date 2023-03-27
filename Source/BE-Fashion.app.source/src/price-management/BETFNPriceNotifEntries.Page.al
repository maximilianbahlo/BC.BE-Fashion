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
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                    Visible = EntryNoVisible;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    StyleExpr = StatusColor;
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Transfer Inventory"; Rec."Transfer Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Inventory.';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                }
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Gross Sales Price.';
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Complete)
            {
                ApplicationArea = All;
                Caption = 'Complete (Selection)';
                Tooltip = 'Mark as Complete when relabeling is done.';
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
                    CurrPage.Update(true);
                end;
            }
            action(Open)
            {
                ApplicationArea = All;
                Caption = 'Open (Selection)';
                Tooltip = 'Mark as Open.';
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
                    CurrPage.Update(true);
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
        StatusColor: Text;
        EntryNoVisible: Boolean;
}

