/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407572 "BET FN WS Item Selections"
{
    // [be-commerce]
    // 
    // beterna CLI 09.07.2019 #1316 Variable ItemNoFilter_L erweitert (Code 10 > Code20)

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Webshop Item Selections';
    PageType = List;
    SourceTable = "BET FN WS Item Selection";
    SourceTableView = SORTING("Webshop Channel Code", "Source Code 1");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Code 1"; Rec."Source Code 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Code 1.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Source Code 2"; Rec."Source Code 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Code 2.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Source Code 3"; Rec."Source Code 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Code 3.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = false;
                }
                field("Webshop Item"; Rec."Webshop Item")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Item.';
                    Editable = true;
                }
                field("Release as from date"; Rec."Release as from date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Release as from date.';
                    Editable = true;
                }
                field(Released; Rec.Released)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item is released.';
                    Editable = false;
                }
                field("First Released Date"; Rec."First Released Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Release Date.';
                    Editable = false;
                }
                field("Manually Reset Released"; Rec."Manually Reset Released")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the release was manually reseted.';
                    Editable = true;
                }
                field("Manually Reset Released by"; Rec."Manually Reset Released by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user of the manual reset.';
                    Editable = false;
                }
                field("Manually Reset Released at"; Rec."Manually Reset Released at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the timestamp of the manual reset.';
                    Editable = false;
                }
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
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN WS Item Card";
                RunPageLink = "No." = FIELD("Item No.");
            }
            action("Webshop Item Price")
            {
                ApplicationArea = All;
                Caption = 'Webshop Item Price';
                Tooltip = 'Webshop Item Price';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales Prices";
                RunPageLink = "Item No." = FIELD("Item No.");
            }
            action("Verfügbarkeit Variante")
            {
                ApplicationArea = All;
                Caption = 'Verfügbarkeit Variante';
                Tooltip = 'Verfügbarkeit Variante';
                Image = ItemAvailability;

                trigger OnAction()
                var
                    ItemVariant_LT: Record "Item Variant";
                    WebshopMgt_LC: Codeunit "BET FN WS Mgt";
                begin
                    if Rec."Source Type" = Database::"Item Variant" then begin
                        ItemVariant_LT.Get(Rec."Item No.", Rec."Variant Code");
                        Message(Format(WebshopMgt_LC.GetWebshopAvailabilityByItemVariant(ItemVariant_LT, '', Rec."Webshop Channel Code", false)));
                    end;
                end;
            }
        }
        area(processing)
        {
            action("Starte Freigabe für Webshop")
            {
                ApplicationArea = All;
                Caption = 'Starte Freigabe für Webshop';
                Tooltip = 'Starte Freigabe für Webshop';
                Image = Start;
                Promoted = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    ReleaseWebshopMgt_LC: Codeunit "BET FN WS Release Mgt";
                begin
                    Clear(ReleaseWebshopMgt_LC);
                    Item_LT.Get(Rec."Item No.");
                    ReleaseWebshopMgt_LC.CheckSingleItem(Item_LT, true);
                end;
            }
            action("Fehlerbericht Variantenfreigabe")
            {
                ApplicationArea = All;
                Caption = 'Fehlerbericht Variantenfreigabe';
                Tooltip = 'Fehlerbericht Variantenfreigabe';
                Image = EntriesList;
                Promoted = true;
                RunObject = Page "BET FN Item Event Journal";
                RunPageLink = "Item No." = FIELD("Item No."),
                              "Webshop Channel Code" = FIELD("Webshop Channel Code"),
                              Checked = CONST(false),
                              Error = CONST(true);
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        FormatLine();
    end;

    trigger OnOpenPage()
    var
        Item_LT: Record Item;
        WebshopSetup_LT: Record "BET FN WS Setup";
        WebshopItemSelectionMgt_LC: Codeunit "BET FN WS Item Selection Mgt";
    begin
        if Item_LT.Get(Rec.GetFilter("Source Code 1")) then begin
            Clear(WebshopItemSelectionMgt_LC);
            WebshopItemSelectionMgt_LC.StartCalculateWebshopItem(Item_LT, true);
        end;

        Rec.FilterGroup(2);
        WebshopSetup_LT.Get();
        case WebshopSetup_LT."Level Item Webshop Release" of
            // Alle darunter liegenden Ebeneden anzeigen!! Aber nicht von da aus Ändern! WebshopSetup_LT."Level Item Webshop Release" :: Item : SETRANGE("Source Type",Database::Item);
            WebshopSetup_LT."Level Item Webshop Release"::Colour:
                Rec.SetFilter("Source Type", '<>%1', Database::Item);
            WebshopSetup_LT."Level Item Webshop Release"::"Item Variant":
                Rec.SetFilter("Source Type", '<>%1', Database::"BET FN Colours Assigned");
        end;
        Rec.FilterGroup(0);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        Item_LT: Record Item;
        ReleaseWebshopMgt_LC: Codeunit "BET FN WS Release Mgt";
        ItemNoFilter_L: Code[20];
    begin
        // beterna CLI 09.07.2019 #1316 Variable ItemNoFilter_L erweitert (Code 10 > Code20)
        ItemNoFilter_L := Rec.GetFilter("Source Code 1");
        if ItemNoFilter_L <> '' then begin
            Item_LT.Get(ItemNoFilter_L);
            ReleaseWebshopMgt_LC.CheckSingleItem(Item_LT, false);
        end;
    end;

    var
        Emphasize_G: Boolean;

    local procedure FormatLine()
    begin
        Emphasize_G := Rec."Source Type" <> Database::"Item Variant";
    end;
}

