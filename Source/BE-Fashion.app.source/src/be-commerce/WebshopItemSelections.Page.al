page 5407572 "Webshop Item Selections"
{
    // BE.Commerce
    // 
    // beterna CLI 09.07.2019 #1316 Variable ItemNoFilter_L erweitert (Code 10 > Code20)

    Caption = 'Webshop Item Selections';
    PageType = List;
    SourceTable = "Webshop Item Selection";
    SourceTableView = SORTING("Webshop Channel Code", "Source Code 1");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = Indentation;
                ShowAsTree = true;
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Source Type"; "Source Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Code 1"; "Source Code 1")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Source Code 2"; "Source Code 2")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Source Code 3"; "Source Code 3")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Colour Description"; "Colour Description")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = Emphasize_G;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                }
                field("Webshop Item"; "Webshop Item")
                {
                    Editable = true;
                }
                field("Release as from date"; "Release as from date")
                {
                    Editable = true;
                }
                field(Released; Released)
                {
                    Editable = false;
                }
                field("First Released Date"; "First Released Date")
                {
                    Editable = false;
                }
                field("Manually Reset Released"; "Manually Reset Released")
                {
                    Editable = true;
                }
                field("Manually Reset Released by"; "Manually Reset Released by")
                {
                    Editable = false;
                }
                field("Manually Reset Released at"; "Manually Reset Released at")
                {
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
                Caption = 'Webshop Item Card';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Webshop Item Card";
                RunPageLink = "No." = FIELD("Item No.");
            }
            action("Webshop Item Price")
            {
                Caption = 'Webshop Item Price';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales Prices";
                RunPageLink = "Item No." = FIELD("Item No.");
            }
            action("Verfügbarkeit Variante")
            {
                Caption = 'Verfügbarkeit Variante';

                trigger OnAction()
                var
                    ItemVariant_LT: Record "Item Variant";
                    WebshopMgt_LC: Codeunit "Webshop Mgt.";
                begin
                    if "Source Type" = Database::"Item Variant" then begin
                        ItemVariant_LT.Get("Item No.", "Variant Code");
                        Message(Format(WebshopMgt_LC.GetWebshopAvailabilityByItemVariant(ItemVariant_LT, '', "Webshop Channel Code", false)));
                    end;
                end;
            }
        }
        area(processing)
        {
            action("Starte Freigabe für Webshop")
            {
                Caption = 'Starte Freigabe für Webshop';
                Image = Start;
                Promoted = true;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    ReleaseWebshopMgt_LC: Codeunit "Webshop Release Mgt.";
                begin
                    Clear(ReleaseWebshopMgt_LC);
                    Item_LT.Get("Item No.");
                    ReleaseWebshopMgt_LC.CheckSingleItem(Item_LT, true);
                end;
            }
            action("Fehlerbericht Variantenfreigabe")
            {
                Caption = 'Fehlerbericht Variantenfreigabe';
                Image = EntriesList;
                Promoted = true;
                RunObject = Page "Item Event Journal";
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
        WebshopSetup_LT: Record "Webshop Setup";
        WebshopItemSelectionMgt_LC: Codeunit "Webshop Item Selection Mgt.";
    begin
        if Item_LT.Get(GetFilter("Source Code 1")) then begin
            Clear(WebshopItemSelectionMgt_LC);
            WebshopItemSelectionMgt_LC.StartCalculateWebshopItem(Item_LT, true);
        end;

        FilterGroup(2);
        WebshopSetup_LT.Get();
        case WebshopSetup_LT."Level Item Webshop Release" of
            // Alle darunter liegenden Ebeneden anzeigen!! Aber nicht von da aus Ändern! WebshopSetup_LT."Level Item Webshop Release" :: Item : SETRANGE("Source Type",Database::Item);
            WebshopSetup_LT."Level Item Webshop Release"::Colour:
                SetFilter("Source Type", '<>%1', Database::Item);
            WebshopSetup_LT."Level Item Webshop Release"::"Item Variant":
                SetFilter("Source Type", '<>%1', Database::"Colours Assigned");
        end;
        FilterGroup(0);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        Item_LT: Record Item;
        ReleaseWebshopMgt_LC: Codeunit "Webshop Release Mgt.";
        ItemNoFilter_L: Code[20];
    begin
        // beterna CLI 09.07.2019 #1316 Variable ItemNoFilter_L erweitert (Code 10 > Code20)
        ItemNoFilter_L := GetFilter("Source Code 1");
        if ItemNoFilter_L <> '' then begin
            Item_LT.Get(ItemNoFilter_L);
            ReleaseWebshopMgt_LC.CheckSingleItem(Item_LT, false);
        end;
    end;

    var
        Emphasize_G: Boolean;

    local procedure FormatLine()
    begin
        Emphasize_G := "Source Type" <> Database::"Item Variant";
    end;
}

