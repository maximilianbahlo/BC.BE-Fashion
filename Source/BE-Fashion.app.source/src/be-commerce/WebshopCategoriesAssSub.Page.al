page 5407564 "Webshop Categories Ass. Sub"
{
    // BE.Commerce

    Caption = 'Webshop Categories Assigned Sub';
    PageType = ListPart;
    SourceTable = "Webshop Category Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    Editable = false;
                }
                field("Webshop Category Code"; "Webshop Category Code")
                {
                }
                field("Main Category"; "Main Category")
                {
                }
                field(Description; Description)
                {

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        WebshopCategory_LT: Record "Webshop Category";
                        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
                    begin
                        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Webshop Category",
                                                                   "Webshop Channel Code",
                                                                   "Webshop Category Code",
                                                                   '',
                                                                   '',
                                                                   true,
                                                                   false,
                                                                   WebshopCategory_LT.FieldNo(Description));
                    end;
                }
                field("Webshop Category Path"; "Webshop Category Path")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Lines)
            {
                Caption = 'Lines';
                action("Copy to Item Selections")
                {
                    Caption = 'Copy to Item Selections';
                    Image = Copy;

                    trigger OnAction()
                    var
                        WebshopCategoryAssigned_LT: Record "Webshop Category Assigned";
                    begin
                        CurrPage.SetSelectionFilter(WebshopCategoryAssigned_LT);
                        CopyCategeorieToItems(WebshopCategoryAssigned_LT);
                    end;
                }
            }
        }
    }
}

