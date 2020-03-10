page 5407576 "Webshop Vendor Colours"
{
    // BE.Commerce
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Webshop Vendor Colours';
    PageType = List;
    SourceTable = "Vendor Colour";

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Colour Code"; "Vendor Colour Code")
                {
                }
                field("Vendor Colour Description"; "Vendor Colour Description")
                {
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                }
                field("Webshop Description"; WebshopDescription_G)
                {
                    Caption = 'Webshop Description';
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookUpDescription();
                    end;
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
            group("Vendor Colours")
            {
                Caption = 'Vendor Colours';
                action(Translations)
                {
                    Caption = 'Translations';
                    Image = Translations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        LookUpDescription();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetDescription();
    end;

    var
        WebshopDescription_G: Text[50];

    [Scope('OnPrem')]
    procedure GetDescription()
    var
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopDescription_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"Vendor Colour", "Vendor No.", "Vendor Colour Code", '', '', FieldNo("Vendor Colour Description"));
    end;

    [Scope('OnPrem')]
    procedure LookUpDescription()
    var
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Vendor Colour", "Vendor No.", "Vendor Colour Code", '', '', false, true, FieldNo("Vendor Colour Description"));
        CurrPage.Update(false);
    end;
}

