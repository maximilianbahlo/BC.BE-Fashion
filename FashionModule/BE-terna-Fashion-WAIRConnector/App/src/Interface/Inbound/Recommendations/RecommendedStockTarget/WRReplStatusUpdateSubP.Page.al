namespace BeTerna.Fashion.WAIRConnector;

page 5241102 "WR Repl. Status Update SubP"
{
    Caption = 'WR Replenishment Status Update Lines';
    PageType = ListPart;
    ApplicationArea = All;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    UsageCategory = None;
    SourceTable = "WR Repl. Status Update Line";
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
                field("Location Id"; Rec."Location Id")
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Style Id"; Rec."Style Id")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Replenishment Active"; Rec."Replenishment Active")
                {
                }
                field("Changed Level"; Rec."Changed Level")
                {
                }
                field("Changed DateTime"; Rec."Changed DateTime")
                {
                }
                field("Changed By"; Rec."Changed By")
                {
                }
                field(Reason; Rec.Reason)
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Related)
            {
                Caption = 'Related';

                action(ViewRelatedSKUs)
                {
                    Caption = 'View Related SKUs';
                    ToolTip = 'View the related SKUs for this replenishment status update line.';
                    Image = View;

                    trigger OnAction()
                    var
                        ReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU";
                    begin
                        ReplStatusUpdateLnSKU.Reset();
                        ReplStatusUpdateLnSKU.SetRange("Document No.", Rec."Document No.");
                        ReplStatusUpdateLnSKU.SetRange("Line No.", Rec."Line No.");
                        Page.Run(Page::"WR Repl. Status Update SKUs", ReplStatusUpdateLnSKU);
                    end;
                }
            }
        }
    }
}