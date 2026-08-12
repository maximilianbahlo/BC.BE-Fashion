/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5407561 "BET FN Price Notif. Entries"
{
    AccessByPermission = tabledata "BET FN Price Notif. Entry" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Notification Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Notif. Entry";
    Extensible = true;
    Permissions = tabledata "BET FN Price Notif. Entry" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = EntryNoVisible;
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Location Name"; Rec."Location Name")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    StyleExpr = StatusColor;
                }
                field(Inventory; Rec.Inventory)
                {
                }
                field("Transfer Inventory"; Rec."Transfer Inventory")
                {
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                }
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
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
                StatusColor := Format(PageStyle::Favorable);
            Rec.Status::Completed:
                StatusColor := Format(PageStyle::Unfavorable);
        end;
    end;

    var
        EntryNoVisible: Boolean;
        StatusColor: Text;
}

