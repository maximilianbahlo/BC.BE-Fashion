/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079202 "BET FN Identification Nos Lt"
{
    ApplicationArea = All;
    Caption = 'Ident Numbers List';
    CardPageId = "BET FN Identification Card";
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Identification Card";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("Main Ident No."; Rec."Main Ident No.")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                    Visible = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Ident Number")
            {
                Caption = 'Ident Number';
                action("&Statistics")
                {
                    Caption = 'Statistics';
                    ToolTip = 'Statistics';
                    Image = Statistics;
                    RunObject = page "BET FN ID Crd Stats";
                    RunPageLink = "No." = field("No.");
                    RunPageView = sorting("No.");
                    ShortcutKey = 'F7';
                }
                group(Entries)
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action("&Remaining Quantity2")
                    {
                        Caption = 'Remaining Quantity';
                        ToolTip = 'Remaining Quantity.';
                        Image = ItemLedger;
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#48293 Pending removal - Reason deprecated (will be removed in version 30.5)';
                        ObsoleteTag = '27.5';

                        trigger OnAction()
                        begin
#pragma warning disable AL0432
                            Rec.ShowEntries(true);
#pragma warning restore AL0432
                        end;
                    }
                    action("&All Entries2")
                    {
                        Caption = 'All Entries';
                        ToolTip = 'All Entries.';
                        Image = ItemLedger;
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#48293 Pending removal - Reason deprecated (will be removed in version 30.5)';
                        ObsoleteTag = '27.5';

                        trigger OnAction()
                        begin
#pragma warning disable AL0432
                            Rec.ShowEntries(false);
#pragma warning restore AL0432
                        end;
                    }
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Statistics_Promoted"; "&Statistics")
                {
                }
            }
        }
    }
}

