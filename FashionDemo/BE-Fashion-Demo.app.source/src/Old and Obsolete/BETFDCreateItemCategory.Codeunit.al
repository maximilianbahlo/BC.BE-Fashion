#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594462 "BET FD Create Item Category"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateItemCategories();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo item categories
    /// </summary>
    /// <param name="ItemCategory"></param>
    /// <param name="DivisionCode"></param>
    /// <param name="MainWaregroupCode"></param>
    /// <param name="ItemCategoryCode"></param>
    /// <param name="ItemCategoryDescription"></param>
    /// <param name="DefGenProdPostGrp"></param>
    /// <param name="DefInvtPostGrp"></param>
    /// <param name="DefVATBusPostGrp"></param>
    local procedure CreateItemCategory(var ItemCategory: Record "Item Category"; DivisionCode: Code[10]; MainWaregroupCode: Code[10]; ItemCategoryCode: Code[20]; ItemCategoryDescription: Text[100]; DefGenProdPostGrp: Code[20]; DefInvtPostGrp: Code[20]; DefVATBusPostGrp: Code[20])
    begin
        ItemCategory.Init();
        ItemCategory.Code := ItemCategoryCode;
        ItemCategory.Description := ItemCategoryDescription;
        ItemCategory.Validate("BET FN Division", DivisionCode);
        ItemCategory.Validate("BET FN Main Waregroup", MainWaregroupCode);
        ItemCategory."BET FN Def Gen Prod Post Gr" := DefGenProdPostGrp;
        ItemCategory."BET FN Def Inventory Post Gr" := DefInvtPostGrp;
        ItemCategory."BET FN Def VAT Bus Post Gr Pr" := DefVATBusPostGrp;
        ItemCategory.Insert(true);
    end;

    /// <summary>
    /// Creates fashion item categories
    /// </summary>
    local procedure CreateItemCategories()
    var
        ItemCategory: Record "Item Category";
    begin
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '101', 'Skirt', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '102', 'Blouse', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '103', 'Pant', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '17', '104', 'Jeans', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '16', '105', 'Shorts, Bermuda, Capri', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '14', '106', 'Pullover', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '14', '107', 'Sweatshirt', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '14', '108', 'Shirt', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '14', '109', 'Top, Longtop', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '110', 'Vest', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '111', 'Jacket, blazer', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '112', 'Dress', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '113', 'Costume', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '114', 'Coat', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '10', '115', 'Pants suit', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '16', '116', 'Jogging suit', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '16', '118', 'Swimwear', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '16', '119', 'Lingerie, bodice', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '18', '121', 'Scarf', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '18', '122', 'Bag', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '18', '123', 'Ring', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '2', '19', '125', 'Women''s shoes', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '33', '126', 'Women''s socks', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '32', '127', 'Women''s tights', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '35', '128', 'Women''s knee socks', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '2', '29', '201', 'Men''s shoes', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '23', '202', 'Shirt', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '20', '203', 'Pant', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '27', '204', 'Jeans', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '22', '205', 'Jacket', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '24', '206', 'Pullover', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '24', '207', 'Sweatshirt', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '24', '208', 'Shirt', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '22', '209', 'Blouse', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '22', '210', 'Vest', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '22', '211', 'Jacket, jacket', 'HANDEL', '2', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '21', '212', 'Suit', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '22', '214', 'Coat', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '34', '220', 'Men''s socks', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '36', '221', 'Men''s knee socks', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '18', '222', 'Glove', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '2', '29', '223', 'ATC', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '25', '224', 'Socks', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '25', '225', 'Road Jackets', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '4', '40', '226', 'Snowboards', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '28', '230', 'Necktie', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '28', '235', 'Pocket square', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '28', '240', 'Hat', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '4', '40', '290', 'Optics', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '1', '30', '300', 'Baby fashion', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '4', '40', '500', 'Care products', 'HANDEL', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '6', '60', '600', 'Sales ranges', 'SONST', '1', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '3', '70', '700', 'Book', 'HANDEL', '1', 'EU');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '90', '910', 'Metal buttons', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '90', '911', 'Plastic buttons', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '91', '915', 'Size label', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '91', '916', 'Care label', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '92', '918', 'Regular Hangtag', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '92', '919', 'Infotag', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '94', '922', 'Sewing thread', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '94', '923', 'Denim yarn, extra thick', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '95', '924', 'Elastic band flat', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '96', '926', 'Nylon spiral zipper no. 3', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '99', '931', 'Finely woven', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '96', '933', 'Info zipper tag', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '99', '935', 'Fleece', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '99', '936', 'Lining', 'ROHMAT', '3', 'INLAND');
        Clear(ItemCategory);
        CreateItemCategory(ItemCategory, '9', '99', '938', 'Embroidery', 'ROHMAT', '3', 'INLAND');
    end;
}