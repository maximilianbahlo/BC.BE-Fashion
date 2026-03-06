namespace BeTerna.Fashion.Test.Sales;

using Microsoft.Sales.Pricing;
using Microsoft.Finance.VAT.Setup;
using BeTerna.Fashion.Test.Inventory;

codeunit 92071 SalesFactory
{
    Access = Public;

    var
        CoreHelper: Codeunit "CoreHelper";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";

    /// <summary>
    /// Create a new BET FN Order Type (Sale) record with a random code and description.
    /// </summary>
    /// <param name="BETFNOrderType"></param>
    /// <param name="CheckAvailability"></param>
    /// <param name="CheckSeasonColours"></param>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; CheckAvailability: Boolean; CheckSeasonColours: Boolean)
    begin
        CoreHelper.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, CheckAvailability, CheckSeasonColours);
    end;

    /// <summary>
    /// Set "Sales Preorder Order Type" and "Sales Reorder Order Type" on the BET FN Fashion Setup record.
    /// </summary>
    /// <param name="SalesPreorderType"></param>
    /// <param name="SalesReorderType"></param>
    procedure SetOrderTypesOnFashionSetup(SalesPreorderType: Code[10]; SalesReorderType: Code[10])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Sales Preorder Order Type" := SalesPreorderType;
        BETFNFashionSetup."Sales Reorder Order Type" := SalesReorderType;
        BETFNFashionSetup.Modify();
    end;

    procedure CreateCustomerPriceGroup(var CustomerPriceGroup: Record "Customer Price Group"; VATProdPostGrPrice: Code[10]; AllowInvoiceDisc: Boolean; AllowLineDisc: Boolean; PriceInclVAT: Boolean)
    var
        LibrarySales: Codeunit "Library - Sales";
    begin
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);

        if VATProdPostGrPrice <> '' then
            CustomerPriceGroup.Validate("VAT Bus. Posting Gr. (Price)", VATProdPostGrPrice);

        CustomerPriceGroup.Validate("Price Includes VAT", PriceInclVAT);
        CustomerPriceGroup.Validate("Allow Invoice Disc.", AllowInvoiceDisc);
        CustomerPriceGroup.Validate("Allow Line Disc.", AllowLineDisc);

        CustomerPriceGroup.Modify(true)
    end;

    procedure CreateCustomerPriceGroup(var CustomerPriceGroup: Record "Customer Price Group"; AllowInvoiceDisc: Boolean; AllowLineDisc: Boolean; PriceInclVAT: Boolean)
    var
        VATBusinessPostingGroup: Record "VAT Business Posting Group";
        LibrarySales: Codeunit "Library - Sales";
        LibraryERM: Codeunit "Library - ERM";
    begin
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);

        LibraryERM.FindVATBusinessPostingGroup(VATBusinessPostingGroup);
        CustomerPriceGroup.Validate("VAT Bus. Posting Gr. (Price)", VATBusinessPostingGroup.Code);

        CustomerPriceGroup.Validate("Price Includes VAT", PriceInclVAT);
        CustomerPriceGroup.Validate("Allow Invoice Disc.", AllowInvoiceDisc);
        CustomerPriceGroup.Validate("Allow Line Disc.", AllowLineDisc);

        CustomerPriceGroup.Modify(true)
    end;

    procedure CreateTypeOfSendDocument_FN(var BETFNTypeofSendDocument: Record "BET FN Type Of Send Document"; Type: Option Invoice,"Cr.Memo"; InPackage: Boolean; Letter: Boolean; EMail: Boolean; EDI: Boolean)
    begin
        BETFNTypeofSendDocument.Init();
        BETFNTypeofSendDocument.Code := LibraryUtility.GenerateRandomCode(BETFNTypeofSendDocument.FieldNo(Code), Database::"BET FN Type Of Send Document");
#pragma warning disable AL0603
        BETFNTypeofSendDocument.Type := Type;
#pragma warning restore AL0603
        BETFNTypeofSendDocument."In Package" := InPackage;
        BETFNTypeofSendDocument.Letter := Letter;
        BETFNTypeofSendDocument."E-Mail" := EMail;
        BETFNTypeofSendDocument.EDI := EDI;
        BETFNTypeofSendDocument.Insert();
    end;

    procedure CreateCustomerBlockReason(var BETFNCustomerBlockReason: Record "BET FN Customer Block Reason"; BlockOrder: Boolean; BlockAllocation_P: Boolean; BlockShipment_P: Boolean; CustomerBlock_P: Integer)
    begin
        BETFNCustomerBlockReason.Init();
        BETFNCustomerBlockReason.Code := LibraryUtility.GenerateRandomCode(BETFNCustomerBlockReason.FieldNo(Code), Database::"BET FN Customer Block Reason");
        BETFNCustomerBlockReason."Block Order" := BlockOrder;
        BETFNCustomerBlockReason."Block Allocation" := BlockAllocation_P;
        BETFNCustomerBlockReason."Block Shipment" := BlockShipment_P;
#pragma warning disable AL0603
        BETFNCustomerBlockReason."Customer Block" := CustomerBlock_P;
#pragma warning restore AL0603
        BETFNCustomerBlockReason.Insert();
    end;

    procedure CreateAgent(var BETFNAgent: Record "BET FN Agent")
    var
        BETFNCommission: Record "BET FN Commission";
    begin
        CreateCommission(BETFNCommission);

        BETFNAgent.Init();
        BETFNAgent.Code := LibraryUtility.GenerateRandomCode(BETFNAgent.FieldNo(Code), Database::"BET FN Agent");
        BETFNAgent.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNAgent.Description)), 1, MaxStrLen(BETFNAgent.Description));
        BETFNAgent."Commission %" := LibraryRandom.RandInt(99);
        BETFNAgent."Commission Code" := BETFNCommission.Code;
        BETFNAgent.Insert();
    end;

    procedure CreateCommission(var BETFNCommission: Record "BET FN Commission")
    begin
        BETFNCommission.Init();
        BETFNCommission.Code := LibraryUtility.GenerateRandomCode(BETFNCommission.FieldNo(Code), Database::"BET FN Commission");
        BETFNCommission.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNCommission.Description)), 1, MaxStrLen(BETFNCommission.Description));
        BETFNCommission.Insert();
    end;
}