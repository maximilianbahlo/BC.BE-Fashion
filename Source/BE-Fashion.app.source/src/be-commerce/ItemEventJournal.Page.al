page 5407562 "Item Event Journal"
{
    // BE.Commerce
    // 
    // beterna USC 03.07.17 Control <Item No. 2> auf Editable FALSE gesetzt (#948)

    Caption = 'Item Event Journal';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Item Event Journal";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Event No."; "Event No.")
                {
                    Editable = false;
                }
                field("Event Date"; "Event Date")
                {
                    Editable = false;
                }
                field("Event Time"; "Event Time")
                {
                    Editable = false;
                }
                field("Start Time"; "Start Time")
                {
                    Editable = false;
                }
                field("End Time"; "End Time")
                {
                    Editable = false;
                }
                field(Error; Error)
                {
                    Editable = false;
                }
                field("Error Text"; "Error Text")
                {
                    Editable = false;
                }
                field(Show; Show)
                {
                    Editable = false;
                }
                field("Filter"; Filter)
                {
                    Editable = false;
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Editable = false;
                }
                field("Source Type"; "Source Type")
                {
                    Editable = false;
                }
                field("Source Code"; "Source Code")
                {
                    Editable = false;
                }
                field("Language Code"; "Language Code")
                {
                    Editable = false;
                }
                field(Checked; Checked)
                {
                    Editable = true;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Webshop Item Card")
            {
                Caption = 'Webshop Item Card';
                Description = 'FN';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                begin
                    if "Item No." <> '' then begin
                        Item_LT.Get("Item No.");
                        Page.Run(Page::"Webshop Item Card", Item_LT);
                    end;
                end;
            }
            action("Set checked selected lines")
            {
                Caption = 'Set checked selected lines';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemEventJournal_LT: Record "Item Event Journal";
                    WebshopReleaseMgt_LC: Codeunit "Webshop Release Mgt.";
                    SetCheckedToSelectedLinesQst: Label 'Set checked to the %1 selected lines?',Comment = '%1';
                begin
                    CurrPage.SetSelectionFilter(ItemEventJournal_LT);
                    if not Confirm(StrSubstNo(SetCheckedToSelectedLinesQst, Format(ItemEventJournal_LT.Count()))) then
                        exit;

                    Clear(WebshopReleaseMgt_LC);
                    WebshopReleaseMgt_LC.SetLineStatusToChecked(ItemEventJournal_LT);
                end;
            }
            action("Starte Artikelprüfung")
            {
                Caption = 'Starte Artikelprüfung';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopReleaseMgt_LC: Codeunit "Webshop Release Mgt.";
                begin
                    Clear(WebshopReleaseMgt_LC);
                    WebshopReleaseMgt_LC.CheckRelease();
                end;
            }
        }
    }
}

