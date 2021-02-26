/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407562 "BET FN Item Event Journal"
{
    // [be-commerce]
    // 
    // beterna USC 03.07.17 Control <Item No. 2> auf Editable FALSE gesetzt (#948)

    ApplicationArea = All;
    Caption = 'Item Event Journal';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Item Event Journal";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                    Editable = false;
                }
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Date.';
                    Editable = false;
                }
                field("Event Time"; Rec."Event Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event Time.';
                    Editable = false;
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Time.';
                    Editable = false;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Time.';
                    Editable = false;
                }
                field(Error; Rec.Error)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error.';
                    Editable = false;
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                    Editable = false;
                }
                field(Show; Rec.Show)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show.';
                    Editable = false;
                }
                field("Filter"; Rec.Filter)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filter.';
                    Editable = false;
                }
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Editable = false;
                }
                field("Source Code"; Rec."Source Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Code.';
                    Editable = false;
                }
                field("Language Code"; Rec."Language Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Language Code.';
                    Editable = false;
                }
                field(Checked; Rec.Checked)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Checked.';
                    Editable = true;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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
            action("Webshop Item Card")
            {
                ApplicationArea = All;
                Caption = 'Webshop Item Card';
                Tooltip = 'Webshop Item Card';
                Description = 'FN';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                begin
                    if Rec."Item No." <> '' then begin
                        Item_LT.Get(Rec."Item No.");
                        Page.Run(Page::"BET FN WS Item Card", Item_LT);
                    end;
                end;
            }
            action("Set checked selected lines")
            {
                ApplicationArea = All;
                Caption = 'Set checked selected lines';
                Tooltip = 'Set checked selected lines';
                Image = Start;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemEventJournal_LT: Record "BET FN Item Event Journal";
                    WebshopReleaseMgt_LC: Codeunit "BET FN WS Release Mgt";
                    SetCheckedToSelectedLinesQst: Label 'Set checked to the %1 selected lines?', Comment = '%1';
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
                ApplicationArea = All;
                Caption = 'Starte Artikelprüfung';
                Tooltip = 'Starte Artikelprüfung';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopReleaseMgt_LC: Codeunit "BET FN WS Release Mgt";
                begin
                    Clear(WebshopReleaseMgt_LC);
                    WebshopReleaseMgt_LC.CheckRelease();
                end;
            }
        }
    }
}

