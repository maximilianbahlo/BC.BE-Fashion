/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079202 "BET FN Identification Nos Lt"
{
    // beterna DAN 27.09.17 #1011 Neu wiederhergestellt für Identnummern

    ApplicationArea = All;
    Caption = 'Ident Numbers List';
    CardPageID = "BET FN Identification Card";
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Identification Card";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Main Ident No."; Rec."Main Ident No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Ident No.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Ident Number")
            {
                Caption = 'Ident Number';
                action("&Statistics")
                {
                    ApplicationArea = All;
                    Caption = 'Statistics';
                    ToolTip = 'Statistics';
                    Image = Statistics;
                    RunObject = Page "BET FN ID Crd Stats";
                    RunPageLink = "No." = field("No.");
                    RunPageView = sorting("No.");
                    ShortCutKey = 'F7';
                }
                group(Posten)
                {
                    Caption = 'Posten';
                    Image = Entries;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Entries';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    action("&Remaining Quantity")
                    {
                        ApplicationArea = All;
                        Caption = 'Remaining Quantity';
                        ToolTip = 'Remaining Quantity';
                        Image = ItemLedger;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action &Remaining Quantity2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(true);
                        end;
                    }
                    action("&All Entries")
                    {
                        ApplicationArea = All;
                        Caption = 'All Entries';
                        ToolTip = 'All Entries';
                        Image = ItemLedger;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action &All Entries2';
                        ObsoleteTag = '21.4';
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
                        ApplicationArea = All;
                        Caption = 'Remaining Quantity';
                        Tooltip = 'Remaining Quantity.';
                        Image = ItemLedger;

                        trigger OnAction()
                        begin
                            Rec.ShowEntries(true);
                        end;
                    }
                    action("&All Entries2")
                    {
                        ApplicationArea = All;
                        Caption = 'All Entries';
                        Tooltip = 'All Entries.';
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
                }
                actionref("&All Entries_Promoted"; "&All Entries")
                {
                }
#pragma warning restore AL0432
            }
        }
    }
}

