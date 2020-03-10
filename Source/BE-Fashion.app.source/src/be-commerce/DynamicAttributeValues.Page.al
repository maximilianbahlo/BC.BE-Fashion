page 5407566 "Dynamic Attribute Values"
{
    // BE.Commerce

    Caption = 'Dynamic Attribute Values';
    PageType = List;
    SourceTable = "Dynamic Attribute Value";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Dynamic Attribute Code"; "Dynamic Attribute Code")
                {
                    Visible = false;
                }
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Dynamic Attribute Value",
                                                                   "Dynamic Attribute Code",
                                                                   Code,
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
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079205; Notes)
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
                Image = DataEntry;
                action("Übersetzungen")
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
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Dynamic Attribute Value",
                                                                   "Dynamic Attribute Code",
                                                                   Code,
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
    }
}

