namespace BeTerna.Fashion.WAIRConnector;

page 5241085 "WR Stock Target Lines Subp"
{
    Caption = 'WR Stock Target Lines';
    PageType = ListPart;
    ApplicationArea = All;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = None;
    SourceTable = "WR Stock Target Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Document No."; Rec."Document No.")
                {
                    Visible = false;

                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;

                }
                field("Ignore Line"; Rec."Ignore Line")
                {

                }
                field("Has Error"; Rec."Has Error")
                {
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    Editable = false;
                }
                field("Location ID"; Rec."Location ID")
                {
                    Editable = false;
                }
                field("Stock Keeping Unit ID"; Rec."Stock Keeping Unit ID")
                {
                    Editable = false;
                }
                field("Forecast Date"; Rec."Forecast Date")
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Location Name"; Rec."Location Name")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                }
                field("Size Code"; Rec."Size Code")
                {
                }
                field("Target Quantity"; Rec."Target Quantity")
                {
                    Editable = false;
                    AutoFormatType = 0;
                    AutoFormatExpression = '';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SetIgnore)
            {
                Caption = 'Set Ignore';
                ToolTip = 'Sets the ignore flag for the selected lines.';
                Image = Edit;

                trigger OnAction()
                begin
                    SetIgnoreLines(true);
                    CurrPage.Update(false);
                end;
            }
            action(ResetIgnore)
            {
                Caption = 'Reset Ignore';
                ToolTip = 'Resets the ignore flag for the selected lines.';
                Image = Edit;

                trigger OnAction()
                begin
                    SetIgnoreLines(false);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    local procedure SetIgnoreLines(ShouldIgnore: Boolean)
    var
        Line: Record "WR Stock Target Line";
    begin
        Line.Reset();
        SetSelectionFilter(Line);
        if not Line.IsEmpty() then
            Line.ModifyAll("Ignore Line", ShouldIgnore, false);
    end;
}