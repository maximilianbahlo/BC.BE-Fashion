/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232630 "BET FN Document Commission Lns"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Document Commission Lines';
    PageType = List;
#pragma warning disable AL0432
    SourceTable = "BET FN Document Commission Ln";
#pragma warning restore AL0432
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Agent No."; Rec."Agent No.")
                {
                    Editable = false;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Main Agent"; Rec."Main Agent")
                {
                }
                field("Commission Code"; Rec."Commission Code 20")
                {
                    Editable = Editable_G;
                }
                field("Commission %"; Rec."Commission %")
                {
                    Editable = Editable_G;
                }
                field("Calculated Commission %"; Rec."Calculated Commission %")
                {
                    Editable = false;
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    Editable = false;
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    Editable = Editable_G;
                }
                field("Original Commission Code"; Rec."Original Commission Code 20")
                {
                    Editable = false;
                }
                field("Changed by"; Rec."Changed by")
                {
                    Editable = false;
                }
                field("Changing Date"; Rec."Changing Date")
                {
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Editable = false;
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    Editable = false;
                }
                field("Base Amount"; Rec."Base Amount")
                {
                    Editable = false;
                }
                field("Commission Amount"; Rec."Commission Amount")
                {
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Editable = false;
                }
                field("Manually Created Line"; Rec."Manually Created Line")
                {
                    Editable = false;
                }
                field("Manually Created Line by"; Rec."Manually Created Line by")
                {
                    Editable = false;
                }
                field("Manually Created Line at"; Rec."Manually Created Line at")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Manually Create Line")
            {
                Caption = 'Manually Create Line';
                ToolTip = 'Manually Create Line';
                Image = CreateDocument;

                trigger OnAction()
                var
#pragma warning disable AL0432
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
                begin
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CreateManuallyDocumentCommissionLine(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref("Manually Create Line_Promoted"; "Manually Create Line")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Editable_G := Rec.Status = Rec.Status::Open;
    end;

    var
        Editable_G: Boolean;
}

