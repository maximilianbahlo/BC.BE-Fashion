codeunit 50524 "BET FN Create Main Waregroup"
{
    trigger OnRun()
    begin
        CreateMainWaregroups();
    end;

    /// <summary>
    /// creates BE-Fashion Demo Main Waregroups
    /// </summary>
    local procedure CreateMainWaregroupsFNDemo(var BETFNMainWaregroup: Record "BET FN Main Waregroup"; MainWaregroupCode: Code[10]; DivisionCode: Code[10]; MainWaregroupDescription: Text[30])
    begin
        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Code := MainWaregroupCode;
        BETFNMainWaregroup.Division := DivisionCode;
        BETFNMainWaregroup.Description := MainWaregroupDescription;
        BETFNMainWaregroup.Insert();
    end;

    /// <summary>
    /// Create Main Waregroups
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
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '10', '1', 'DOB Großkonfektion');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '14', '1', 'DOB Blusen/Strick');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '15', '1', 'DOB Wäsche');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '16', '1', 'DOB Sport');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '17', '1', 'DOB Jeans');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '18', '3', 'DOB Kleinteile');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '19', '2', 'D Schuhe');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '20', '1', 'HAKA Hose');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '21', '1', 'HAKA Anzug');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '22', '1', 'HAKA Sakko/Mantel');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '23', '1', 'HAKA Hemd');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '24', '1', 'HAKA Strick');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '25', '1', 'HAKA Wäsche');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '26', '1', 'HAKA Sport');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '27', '1', 'HAKA Jeans');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '28', '3', 'HAKA Kleinteile');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '29', '2', 'H Schuhe');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '33', '3', 'Damen Socken');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '34', '3', 'Herren Socken');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '40', '4', 'Hartwaren');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '60', '6', 'Sortimente');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '90', '9', 'Knöpfe');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '91', '9', 'Labels');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '92', '9', 'Hangtags');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '30', '1', 'Baby');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '32', '3', 'Damen Strumpfhosen');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '35', '3', 'Damen Kniestrümpfe');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '36', '3', 'Herren Kniestrümpfe');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '70', '3', 'Buch');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '94', '9', 'Garne');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '95', '9', 'Gummibänder');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '96', '9', 'Zipper');
        Clear(BETFNMainWaregroup);
        CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '99', '9', 'Oberstoff');
    end;
}