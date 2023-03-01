/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5407570 "BET FN Price Mgt Locations"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Price Management Locations';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "BET FN Price Mgt Location";
    SourceTableView = SORTING("Entry No.");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    StyleExpr = Style;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    StyleExpr = Style;
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                    StyleExpr = Style;
                    HideValue = HideLocation;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    StyleExpr = StatusColor;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    HideValue = HideColorCode;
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
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Gross Sales Price.';
                    BlankZero = true;
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price.';
                    BlankZero = true;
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
        area(navigation)
        {
            action(Complete)
            {
                ApplicationArea = All;
                Caption = 'Complete';
                Tooltip = 'Mark as Complete when relabeling is done.';
                Image = CompleteLine;

                trigger OnAction()
                var
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    BETFNPriceMgt.CompleteOpenYesNo(Rec, true, true);
                    CurrPage.Update(true);
                end;
            }
            action(Open)
            {
                ApplicationArea = All;
                Caption = 'Open';
                Tooltip = 'Mark as Open.';
                Image = NewStatusChange;

                trigger OnAction()
                var
                    BETFNPriceMgt: Codeunit "BET FN Price Mgt";
                begin
                    BETFNPriceMgt.CompleteOpenYesNo(Rec, false, true);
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

    procedure SetStyle()
    begin
        case Rec."Line Type" of
            Rec."Line Type"::Location:
                begin
                    Style := 'Strong';
                    HideLocation := false;
                    HideColorCode := true;
                end;
            Rec."Line Type"::"Price Management":
                begin
                    Style := 'Standard';
                    HideLocation := true;
                    HideColorCode := true;
                end;
            Rec."Line Type"::"Item":
                begin
                    Style := 'Standard';
                    HideLocation := true;
                    HideColorCode := false;
                end;
        end;

        case Rec.Status of
            Rec.Status::Open:
                StatusColor := 'Favorable';
            Rec.Status::Completed:
                StatusColor := 'Unfavorable';
        end;
    end;

    var
        Style: Text;
        HideLocation: Boolean;
        HideColorCode: Boolean;
        StatusColor: Text;
}