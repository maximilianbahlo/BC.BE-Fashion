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

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Main Ident No."; Rec."Main Ident No.")
                {
                    ToolTip = 'Specifies the Main Ident No.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ToolTip = 'Specifies the Ident Numbers Type.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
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
                group(Posten)
                {
                    Caption = 'Posten';
                    Image = Entries;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Entries';
                    ObsoleteTag = '24.0';
#pragma warning disable AW0014
                    Visible = false;
#pragma warning restore AW0014
                    Enabled = false;
                    action("&Remaining Quantity")
                    {
                        Caption = 'Remaining Quantity';
                        ToolTip = 'Remaining Quantity';
                        Image = ItemLedger;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action &Remaining Quantity2';
                        ObsoleteTag = '24.0';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(true);
                        end;
                    }
                    action("&All Entries")
                    {
                        Caption = 'All Entries';
                        ToolTip = 'All Entries';
                        Image = ItemLedger;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action &All Entries2';
                        ObsoleteTag = '24.0';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(false);
                        end;
                    }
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

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(true);
                        end;
                    }
                    action("&All Entries2")
                    {
                        Caption = 'All Entries';
                        ToolTip = 'All Entries.';
                        Image = ItemLedger;

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(false);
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
#pragma warning disable AL0432
                actionref("&Remaining Quantity_Promoted"; "&Remaining Quantity")
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = 'Actions has been obsoleted';
                    Visible = false;
                }
                actionref("&All Entries_Promoted"; "&All Entries")
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.0';
                    ObsoleteReason = 'Actions has been obsoleted';
                    Visible = false;
                }
#pragma warning restore AL0432
            }
        }
    }
}

