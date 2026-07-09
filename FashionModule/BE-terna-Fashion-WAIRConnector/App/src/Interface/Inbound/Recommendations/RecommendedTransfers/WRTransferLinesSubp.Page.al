namespace BeTerna.Fashion.WAIRConnector;

page 5241087 "WR Transfer Lines Subp"
{
    Caption = 'WR Transfer Lines';
    PageType = ListPart;
    ApplicationArea = All;
    InsertAllowed = false;
    UsageCategory = None;
    SourceTable = "WR Transfer Line";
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
                field("From Location ID"; Rec."From Location ID")
                {
                    Editable = false;
                }
                field("To Location ID"; Rec."To Location ID")
                {
                    Editable = false;
                }
                field("Stock Keeping Unit ID"; Rec."Stock Keeping Unit ID")
                {
                    Editable = false;
                }
                field("Reference ID"; Rec."Reference ID")
                {
                    Editable = false;
                }
                field("Quantity"; Rec."Quantity")
                {
                    Editable = false;
                    AutoFormatType = 0;
                    AutoFormatExpression = '';
                }
                field("From Location Code"; Rec."From Location Code")
                {
                    Editable = false;
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    Editable = false;
                }
                field("To Location Name"; Rec."To Location Name")
                {
                }
                field("Item Number"; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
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
        Line: Record "WR Transfer Line";
    begin
        Line.Reset();
        SetSelectionFilter(Line);
        if not Line.IsEmpty() then
            Line.ModifyAll("Ignore Line", ShouldIgnore, false);
    end;
}