#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594466 "BET FD Create Main Waregroup"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateMainWaregroups();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo main waregroups
    /// </summary>
    /// <param name="BETFNMainWaregroup"></param>
    /// <param name="MainWaregroupCode"></param>
    /// <param name="DivisionCode"></param>
    /// <param name="MainWaregroupDescription"></param>
    local procedure CreateMainWaregroup(var BETFNMainWaregroup: Record "BET FN Main Waregroup"; MainWaregroupCode: Code[10]; DivisionCode: Code[10]; MainWaregroupDescription: Text[30])
    begin
        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Code := MainWaregroupCode;
        BETFNMainWaregroup.Division := DivisionCode;
        BETFNMainWaregroup.Description := MainWaregroupDescription;
        BETFNMainWaregroup.Insert();
    end;

    /// <summary>
    /// Creates fashion main waregroups
    /// </summary>
    local procedure CreateMainWaregroups()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Main Waregroups used" := true;
        BETFNFashionSetup.Modify();

        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '10', '1', 'Women''s outer wear');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '14', '1', 'Women''s blouses/knitwear');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '15', '1', 'Women''s underwear');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '16', '1', 'Women''s sportwear');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '17', '1', 'Women''s jeans');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '18', '3', 'Women''s accesories');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '19', '2', 'Women''s shoe');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '20', '1', 'Men''s pant');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '21', '1', 'Men''s suit');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '22', '1', 'Men''s jacket/coat');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '23', '1', 'Men''s shirt');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '24', '1', 'Men''s knitwear');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '25', '1', 'Men''s underwear');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '26', '1', 'Men''s sportswear');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '27', '1', 'Men''s jeans');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '28', '3', 'Men''s accesories');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '29', '2', 'Men''s shoes');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '33', '3', 'Women''s socks');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '34', '3', 'Men''s socks');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '40', '4', 'Hardware');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '60', '6', 'Assortments');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '90', '9', 'Buttons');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '91', '9', 'Labels');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '92', '9', 'Hangtags');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '30', '1', 'Baby');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '32', '3', 'Women''s tights');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '35', '3', 'Women''s knee socks');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '36', '3', 'Men''s knee socks');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '70', '3', 'Book');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '94', '9', 'Yarns');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '95', '9', 'Elastic bands');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '96', '9', 'Zipper');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroup(BETFNMainWaregroup, '99', '9', 'Outer fabric');
    end;
}