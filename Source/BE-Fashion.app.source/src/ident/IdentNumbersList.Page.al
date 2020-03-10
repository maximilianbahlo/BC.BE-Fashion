page 5079202 "Ident Numbers List"
{
    // beterna DAN 27.09.17 #1011 Neu wiederhergestellt für Identnummern

    Caption = 'Ident Numbers List';
    CardPageID = "Ident Card";
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    SourceTable = "Ident Card";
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
                }
                field("Main Ident No."; "Main Ident No.")
                {
                }
                field("Document No."; "Document No.")
                {
                    Visible = false;
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group("&Ident Number")
            {
                Caption = '&Ident Number';
                action("&Statistics")
                {
                    Caption = '&Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Ident Card Statistic";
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
                        Caption = '&Remaining Quantity';
                        Image = ItemLedger;
                        Promoted = true;
                        PromotedCategory = Process;

                        trigger OnAction()
                        begin
                            ShowEntries(true);
                        end;
                    }
                    action("&All Entries")
                    {
                        Caption = '&All Entries';
                        Image = ItemLedger;
                        Promoted = true;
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

