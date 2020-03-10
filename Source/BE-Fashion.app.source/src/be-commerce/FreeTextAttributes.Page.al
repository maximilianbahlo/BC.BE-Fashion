page 5407569 "Free Text Attributes"
{
    // BE.Commerce
    // BEDAV CLI 18.12.15 Action Export -> XMLport geändert

    Caption = 'Free Text Attributes';
    PageType = List;
    SourceTable = "Free Text Attribute";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Free Text Attribute",
                                                                   Code,
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   FieldNo(Description));

                        CurrPage.Update(false);
                    end;
                }
                field("Sort Order"; "Sort Order")
                {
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
            group("Master Data")
            {
                Caption = 'Master Data';
                action(Translations)
                {
                    Caption = 'Translations';
                    Image = Translations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Free Text Attribute",
                                                                   Code,
                                                                   '',
                                                                   '',
                                                                   '',
                                                                   false,
                                                                   true,
                                                                   FieldNo(Description));
                        CurrPage.Update(false);
                    end;
                }
            }
        }
        area(processing)
        {
            group("Function")
            {
                Caption = 'Function';
                action(Export)
                {
                    Caption = 'Export';
                    Image = XMLFile;
                    RunObject = XMLport "Free Text Attribute Export";
                }
            }
        }
    }
}

