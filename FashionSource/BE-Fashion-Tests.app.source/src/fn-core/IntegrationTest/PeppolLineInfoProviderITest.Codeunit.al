namespace BeTerna.Fashion.Test.FnCore;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Peppol;
using Microsoft.Sales.Document;
using System.TestLibraries.Utilities;

codeunit 92150 "PEPPOL Line Info ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        LibraryInventory: Codeunit "Library - Inventory";

    [Test]
    procedure StandardItemGTINTakesPrecedence()
    var
        Item: Record Item;
        SalesLine: Record "Sales Line";
    begin
        CreateItemSalesLine(Item, SalesLine);
        Item.GTIN := '4006381333931';
        Item.Modify();
        SalesLine."BET FN GTIN Code" := '5012345678900';

        AssertLineItemInfo(SalesLine, Enum::"PEPPOL 3.0 Format"::"BET FN PEPPOL Sales", Item.GTIN);
    end;

    [Test]
    procedure FashionLineGTINFillsBlankItemGTIN()
    var
        Item: Record Item;
        SalesLine: Record "Sales Line";
    begin
        CreateItemSalesLine(Item, SalesLine);
        SalesLine."BET FN GTIN Code" := '5012345678900';

        AssertLineItemInfo(SalesLine, Enum::"PEPPOL 3.0 Format"::"BET FN PEPPOL Sales", SalesLine."BET FN GTIN Code");
        AssertLineItemInfo(SalesLine, Enum::"PEPPOL 3.0 Format"::"BET FN PEPPOL Service", SalesLine."BET FN GTIN Code");
    end;

    [Test]
    procedure VariantReferenceGTINFillsBlankLineGTIN()
    var
        Item: Record Item;
        ItemReference: Record "Item Reference";
        SalesLine: Record "Sales Line";
    begin
        CreateItemSalesLine(Item, SalesLine);
        SalesLine."Variant Code" := 'PEPPOL';
        SalesLine."BET FN Ident Nos Type Enum" := SalesLine."BET FN Ident Nos Type Enum"::GTIN;
        ItemReference.Init();
        ItemReference."Item No." := Item."No.";
        ItemReference."Variant Code" := SalesLine."Variant Code";
        ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
        ItemReference."Reference No." := '5012345678900';
        ItemReference.Insert();

        AssertLineItemInfo(SalesLine, Enum::"PEPPOL 3.0 Format"::"BET FN PEPPOL Sales", ItemReference."Reference No.");
    end;

    [Test]
    procedure NonItemLineRetainsStandardInformation()
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Type := SalesLine.Type::"G/L Account";
        SalesLine.Description := 'PEPPOL account line';
        SalesLine."Description 2" := 'Additional description';
        SalesLine."BET FN GTIN Code" := '5012345678900';

        AssertLineItemInfo(SalesLine, Enum::"PEPPOL 3.0 Format"::"BET FN PEPPOL Sales", '');
    end;

    local procedure CreateItemSalesLine(var Item: Record Item; var SalesLine: Record "Sales Line")
    begin
        LibraryInventory.CreateItem(Item);
        Item.GTIN := '';
        Item.Modify();
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := Item."No.";
        SalesLine.Description := 'PEPPOL item line';
        SalesLine."Description 2" := 'Additional description';
    end;

    local procedure AssertLineItemInfo(SalesLine: Record "Sales Line"; PeppolFormat: Enum "PEPPOL 3.0 Format"; ExpectedGTIN: Text)
    var
        StandardPeppol: Codeunit "PEPPOL30";
        LineInfoProvider: Interface "PEPPOL Line Info Provider";
        StandardLineInfo: array[7] of Text;
        FashionLineInfo: array[7] of Text;
        Index: Integer;
    begin
        StandardPeppol.GetLineItemInfo(SalesLine, StandardLineInfo[1], StandardLineInfo[2], StandardLineInfo[3], StandardLineInfo[4], StandardLineInfo[5], StandardLineInfo[6], StandardLineInfo[7]);
        LineInfoProvider := PeppolFormat;
        LineInfoProvider.GetLineItemInfo(SalesLine, FashionLineInfo[1], FashionLineInfo[2], FashionLineInfo[3], FashionLineInfo[4], FashionLineInfo[5], FashionLineInfo[6], FashionLineInfo[7]);

        Assert.AreEqual(ExpectedGTIN, FashionLineInfo[4], 'PEPPOL must return the expected GTIN.');
        for Index := 1 to ArrayLen(StandardLineInfo) do
            if Index <> 4 then
                Assert.AreEqual(StandardLineInfo[Index], FashionLineInfo[Index], StrSubstNo('PEPPOL item information field %1 must retain standard behavior.', Index));
    end;
}
