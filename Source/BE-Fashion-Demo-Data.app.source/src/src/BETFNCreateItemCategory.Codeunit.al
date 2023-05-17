codeunit 50520 "BET FN Create Item Category"
{
    trigger OnRun()
    begin
        CreateItemCategories();
    end;

    /// <summary>
    /// creates BE-Fashion Demo item categories
    /// </summary>
    local procedure CreateItemCategoriesFNDemo(var ItemCategory: Record "Item Category"; DivisionCode: Code[10]; MainWaregroupCode: Code[10]; ItemCategoryCode: Code[20]; ItemCategoryDescription: Text[100]; DefGenProdPostGrp: Code[20]; DefInvtPostGrp: Code[20]; DefVATBusPostGrp: Code[20])
    begin
        ItemCategory.Init();
        ItemCategory.Code := ItemCategoryCode;
        ItemCategory.Description := ItemCategoryDescription;
        ItemCategory.Insert(true);

        ItemCategory.Validate("BET FN Division", DivisionCode);
        ItemCategory.Validate("BET FN Main Waregroup", MainWaregroupCode);
        ItemCategory."BET FN Def Gen Prod Post Gr" := DefGenProdPostGrp;
        ItemCategory."BET FN Def Inventory Post Gr" := DefInvtPostGrp;
        ItemCategory."BET FN Def VAT Bus Post Gr Pr" := DefVATBusPostGrp;
        ItemCategory.Modify(true);
    end;

    /// <summary>
    /// Create Item Categories
    /// </summary>
    local procedure CreateItemCategories()
    var
        ItemCategory: Record "Item Category";
    begin
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '101', 'Rock', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '102', 'Bluse', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '103', 'Hose', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '17', '104', 'Jeanshose', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '16', '105', 'Shorts, Bermuda, Capri', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '14', '106', 'Pullover', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '14', '107', 'Sweatshirt', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '14', '108', 'Shirt', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '14', '109', 'Top, Longtop', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '110', 'D.-Weste', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '111', 'Jacke,Blazer', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '112', 'Kleid', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '113', 'Kostüm', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '114', 'Mantel', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '115', 'Hosenanzug', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '16', '116', 'Jogginganzug', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '16', '118', 'Bademode', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '16', '119', 'Wäsche,Mieder', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '18', '121', 'Tuch', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '18', '122', 'Tasch', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '18', '123', 'Ring', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '2', '19', '125', 'Damen Schuhe', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '33', '126', 'Damen Socken', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '32', '127', 'Damen Strumpfhosen', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '35', '128', 'Damen Kniestrümpfe', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '2', '29', '201', 'Herren Schuhe', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '23', '202', 'Oberhemd', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '20', '203', 'Hose', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '27', '204', 'Jeanshose', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '22', '205', 'Jacke', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '24', '206', 'H.-Pullover', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '24', '207', 'H.-Sweatshirt', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '24', '208', 'Shirt', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '22', '209', 'Blouson', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '22', '210', 'Weste', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '22', '211', 'Sacck,Janker', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '21', '212', 'Anzug', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '22', '214', 'H.-Mantel', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '34', '220', 'Herren Socken', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '36', '221', 'Herren Kniestrümpfe', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '18', '222', 'Handschuh', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '2', '29', '223', 'ATC', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '25', '224', 'SOCKEN', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '25', '225', 'ALPINESTARS', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '4', '40', '226', 'NITRO BOARDS', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '28', '230', 'Krawatte', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '28', '235', 'Einstecktuch', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '28', '240', 'Mütze', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '4', '40', '290', 'Optik', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '1', '30', '300', 'Babymode', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '4', '40', '500', 'Pflegemittel', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '6', '60', '600', 'Verkaufssortimente', 'SONST', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '3', '70', '700', 'Buch', 'HANDEL', '1', 'EU');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '90', '910', 'Metallknöpfe', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '90', '911', 'Plastikknöpfe', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '91', '915', 'Sizelabel', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '91', '916', 'Carelabel', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '92', '918', 'normales Hangtag', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '92', '919', 'Infotag', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '94', '922', 'Nähgarn', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '94', '923', 'Denimgarn, extradick', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '95', '924', 'elastisches Band flach', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '96', '926', 'nylon spiral zipper no. 3', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '99', '931', 'fein gewebt', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '96', '933', 'InfoReisverschluß (RV)tag', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '99', '935', 'Vlies', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '99', '936', 'Futter', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategoriesFNDemo(ItemCategory, '9', '99', '938', 'Stickerei', 'ROHMAT', '3', 'INLAND');
    end;
}