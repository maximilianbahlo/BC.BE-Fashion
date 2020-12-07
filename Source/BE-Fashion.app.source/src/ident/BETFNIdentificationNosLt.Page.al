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
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Main Ident No."; "Main Ident No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Ident No.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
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
                Caption = '&Ident Number';
                action("&Statistics")
                {
                    ApplicationArea = All;
                    Caption = '&Statistics';
                    Tooltip = '&Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN ID Crd Stats";
                    RunPageLink = "No." = FIELD("No.");
                    RunPageView = SORTING("No.");
                    ShortCutKey = 'F7';
                }
                group(Posten)
                {
                    Caption = 'Posten';
                    Image = Entries;
                    action("&Remaining Quantity")
                    {
                        ApplicationArea = All;
                        Caption = '&Remaining Quantity';
                        Tooltip = '&Remaining Quantity';
                        Image = ItemLedger;
                        Promoted = true;
                        PromotedOnly = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        begin
                            ShowEntries(true);
                        end;
                    }
                    action("&All Entries")
                    {
                        ApplicationArea = All;
                        Caption = '&All Entries';
                        Tooltip = '&All Entries';
                        Image = ItemLedger;
                        Promoted = true;
                        PromotedOnly = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        begin
                            ShowEntries(false);
                        end;
                    }
                }
            }
        }
    }
}

