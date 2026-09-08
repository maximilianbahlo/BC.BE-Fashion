namespace BeTerna.Fashion.Purchase.OrderMatrix.Utility;

using Microsoft.Purchases.Document;

/// <summary>
/// Provides centralized error handling for purchase order matrix operations.
/// Handles record not found scenarios with meaningful error messages using ErrorInfo type.
/// </summary>
codeunit 5618957 "POM Error Helper"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    var
        ErrorType: ErrorType;


    /// <summary>
    /// Throws an error when a purchase header record is not found.
    /// </summary>
    /// <param name="DocumentType">The purchase document type (Order, Invoice, etc.)</param>
    /// <param name="DocumentNo">The purchase document number</param>
    procedure ThrowPurchaseHeaderNotFoundError(DocumentType: Enum "Purchase Document Type"; DocumentNo: Code[20])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(PurchaseHeaderNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(PurchaseHeaderNotFoundErr, DocumentType, DocumentNo));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when a distribution header record is not found.
    /// </summary>
    /// <param name="ItemNo">The item number</param>
    /// <param name="Colour">The item colour</param>
    /// <param name="SizeRun">The size run code</param>
    procedure ThrowDistributionHeaderNotFoundError(ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(DistributionHeaderNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(DistributionHeaderNotFoundErr, ItemNo, Colour, SizeRun));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when a distribution line record is not found.
    /// </summary>
    /// <param name="ItemNo">The item number</param>
    /// <param name="Colour">The item colour</param>
    /// <param name="SizeRun">The size run code</param>
    /// <param name="LocationCode">The location code</param>
    procedure ThrowDistributionLineNotFoundError(ItemNo: Code[20]; Colour: Code[35]; SizeRun: Code[10]; LocationCode: Code[10])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(DistributionLineNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(DistributionLineNotFoundErr, ItemNo, Colour, SizeRun, LocationCode));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when the purchase matrix header data has not been loaded into the page.
    /// </summary>
    procedure ThrowPurchMatrixHeaderNotLoadedError()
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(PurchMatrixHeaderNotLoadedTitleLbl);
        ErrorInfo.Message(PurchMatrixHeaderNotLoadedErr);
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when no item variants are found for the given item and colour.
    /// </summary>
    /// <param name="ItemNo">The item number</param>
    /// <param name="Colour">The colour code</param>
    procedure ThrowItemVariantNotFoundError(ItemNo: Code[20]; Colour: Code[35])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(ItemVariantNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(ItemVariantNotFoundErr, ItemNo, Colour));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when an item variant record is not found by item number and variant code.
    /// </summary>
    /// <param name="ItemNo">The item number</param>
    /// <param name="VariantCode">The variant code</param>
    procedure ThrowItemVariantByCodeNotFoundError(ItemNo: Code[20]; VariantCode: Code[10])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(ItemVariantByCodeNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(ItemVariantByCodeNotFoundErr, VariantCode, ItemNo));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when the Purchase Order Matrix Setup record is not found.
    /// </summary>
    procedure ThrowSetupNotFoundError()
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(SetupNotFoundTitleLbl);
        ErrorInfo.Message(SetupNotFoundErr);
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when a default lot header record is not found.
    /// </summary>
    /// <param name="LotNo">The default lot number</param>
    procedure ThrowDefaultLotNotFoundError(LotNo: Code[20])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(DefaultLotNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(DefaultLotNotFoundErr, LotNo));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when the quantity total matrix line is not found.
    /// </summary>
    /// <param name="Colour">The colour code</param>
    /// <param name="SizeRun">The size run code</param>
    /// <param name="ExpectedReceiptDate">The expected receipt date</param>
    procedure ThrowPurchMatrixLineTotalNotFoundError(Colour: Code[35]; SizeRun: Code[10]; ExpectedReceiptDate: Date)
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(PurchMatrixLineTotalNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(PurchMatrixLineTotalNotFoundErr, Colour, SizeRun, ExpectedReceiptDate));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when the quantity-to-distribute matrix line is not found.
    /// </summary>
    /// <param name="Colour">The colour code</param>
    /// <param name="SizeRun">The size run code</param>
    /// <param name="ExpectedReceiptDate">The expected receipt date</param>
    procedure ThrowPurchMatrixLineToDistributeNotFoundError(Colour: Code[35]; SizeRun: Code[10]; ExpectedReceiptDate: Date)
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(PurchMatrixLineToDistributeNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(PurchMatrixLineToDistributeNotFoundErr, Colour, SizeRun, ExpectedReceiptDate));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when the distribution-remainder matrix line is not found.
    /// </summary>
    /// <param name="Colour">The colour code</param>
    /// <param name="SizeRun">The size run code</param>
    /// <param name="ExpectedReceiptDate">The expected receipt date</param>
    procedure ThrowPurchMatrixLineDistributionRemainderNotFoundError(Colour: Code[35]; SizeRun: Code[10]; ExpectedReceiptDate: Date)
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(PurchMatrixLineDistributionRemainderNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(PurchMatrixLineDistributionRemainderNotFoundErr, Colour, SizeRun, ExpectedReceiptDate));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when the distribution-hold matrix line is not found.
    /// </summary>
    /// <param name="Colour">The colour code</param>
    /// <param name="SizeRun">The size run code</param>
    /// <param name="ExpectedReceiptDate">The expected receipt date</param>
    procedure ThrowPurchMatrixLineDistributionHoldNotFoundError(Colour: Code[35]; SizeRun: Code[10]; ExpectedReceiptDate: Date)
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(PurchMatrixLineDistributionHoldNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(PurchMatrixLineDistributionHoldNotFoundErr, Colour, SizeRun, ExpectedReceiptDate));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when no location matrix lines are found for the given colour, size run and date.
    /// </summary>
    /// <param name="Colour">The colour code</param>
    /// <param name="SizeRun">The size run code</param>
    /// <param name="ExpectedReceiptDate">The expected receipt date</param>
    procedure ThrowPurchMatrixLocationLineNotFoundError(Colour: Code[35]; SizeRun: Code[10]; ExpectedReceiptDate: Date)
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(PurchMatrixLocationLineNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(PurchMatrixLocationLineNotFoundErr, Colour, SizeRun, ExpectedReceiptDate));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when the User Setup record is not found for the current user.
    /// </summary>
    /// <param name="UserId">The user ID</param>
    procedure ThrowUserSetupNotFoundError(UserId: Code[50])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(UserSetupNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(UserSetupNotFoundErr, UserId));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when an item record is not found.
    /// </summary>
    /// <param name="ItemNo">The item number</param>
    procedure ThrowItemNotFoundError(ItemNo: Code[20])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(ItemNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(ItemNotFoundErr, ItemNo));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when a location record is not found.
    /// </summary>
    /// <param name="LocationCode">The location code</param>
    procedure ThrowLocationNotFoundError(LocationCode: Code[10])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(LocationNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(LocationNotFoundErr, LocationCode));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when a BET FN Lot Header record is not found.
    /// </summary>
    /// <param name="ItemNo">The item number</param>
    /// <param name="LotCode">The lot code</param>
    procedure ThrowLotHeaderNotFoundError(ItemNo: Code[20]; LotCode: Code[20])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(LotHeaderNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(LotHeaderNotFoundErr, LotCode, ItemNo));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when a BET FN Lot Line record is not found.
    /// </summary>
    /// <param name="Colour">The colour code</param>
    /// <param name="SizeRun">The size run code</param>
    procedure ThrowLotLineNotFoundError(Colour: Code[35]; SizeRun: Code[10])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(LotLineNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(LotLineNotFoundErr, Colour, SizeRun));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Throws an error when a BET FN Distribution Header Purch record is not found.
    /// </summary>
    /// <param name="AllocationType">The allocation type (option value)</param>
    /// <param name="No">The distribution header number</param>
    procedure ThrowDistributionHdrPurchNotFoundError(AllocationType: Integer; No: Code[20])
    var
        ErrorInfo: ErrorInfo;
    begin
        ErrorInfo.Title(DistributionHdrPurchNotFoundTitleLbl);
        ErrorInfo.Message(StrSubstNo(DistributionHdrPurchNotFoundErr, AllocationType, No));
        ErrorInfo.ErrorType(ErrorType::Client);
        Error(ErrorInfo);
    end;

    var
        PurchaseHeaderNotFoundTitleLbl: Label 'Purchase Header Not Found';
        PurchaseHeaderNotFoundErr: Label 'Purchase header not found for document type %1 and document number %2.', Comment = '%1: Document Type, %2: Document No.';
        DistributionHeaderNotFoundTitleLbl: Label 'Distribution Header Not Found';
        DistributionHeaderNotFoundErr: Label 'Distribution header not found for item %1, colour %2, and size run %3.', Comment = '%1: Item No., %2: Colour, %3: Size Run';
        DistributionLineNotFoundTitleLbl: Label 'Distribution Line Not Found';
        DistributionLineNotFoundErr: Label 'Distribution line not found for item %1, colour %2, size run %3, and location %4.', Comment = '%1: Item No., %2: Colour, %3: Size Run, %4: Location Code';
        PurchMatrixHeaderNotLoadedTitleLbl: Label 'Matrix Header Not Loaded';
        PurchMatrixHeaderNotLoadedErr: Label 'The purchase matrix header data has not been loaded. Please reopen the matrix page.';
        ItemVariantNotFoundTitleLbl: Label 'Item Variant Not Found';
        ItemVariantNotFoundErr: Label 'No item variants found for item %1 and colour %2.', Comment = '%1: Item No., %2: Colour';
        ItemVariantByCodeNotFoundTitleLbl: Label 'Item Variant Not Found';
        ItemVariantByCodeNotFoundErr: Label 'Item variant %1 not found for item %2.', Comment = '%1: Variant Code, %2: Item No.';
        SetupNotFoundTitleLbl: Label 'Setup Not Found';
        SetupNotFoundErr: Label 'The Purchase Order Matrix Setup record was not found. Please configure the setup before proceeding.';
        DefaultLotNotFoundTitleLbl: Label 'Default Lot Not Found';
        DefaultLotNotFoundErr: Label 'Default lot %1 was not found.', Comment = '%1: Lot No.';
        PurchMatrixLineTotalNotFoundTitleLbl: Label 'Matrix Total Line Not Found';
        PurchMatrixLineTotalNotFoundErr: Label 'The quantity total matrix line for colour %1, size run %2, date %3 was not found. Regenerate the matrix.', Comment = '%1: Colour, %2: Size Run, %3: Expected Receipt Date';
        PurchMatrixLineToDistributeNotFoundTitleLbl: Label 'Matrix Distribute Line Not Found';
        PurchMatrixLineToDistributeNotFoundErr: Label 'The quantity-to-distribute matrix line for colour %1, size run %2, date %3 was not found. Regenerate the matrix.', Comment = '%1: Colour, %2: Size Run, %3: Expected Receipt Date';
        PurchMatrixLineDistributionRemainderNotFoundTitleLbl: Label 'Matrix Remainder Line Not Found';
        PurchMatrixLineDistributionRemainderNotFoundErr: Label 'The distribution-remainder matrix line for colour %1, size run %2, date %3 was not found. Regenerate the matrix.', Comment = '%1: Colour, %2: Size Run, %3: Expected Receipt Date';
        PurchMatrixLineDistributionHoldNotFoundTitleLbl: Label 'Matrix Hold Line Not Found';
        PurchMatrixLineDistributionHoldNotFoundErr: Label 'The distribution-hold matrix line for colour %1, size run %2, date %3 was not found. Regenerate the matrix.', Comment = '%1: Colour, %2: Size Run, %3: Expected Receipt Date';
        PurchMatrixLocationLineNotFoundTitleLbl: Label 'Matrix Location Line Not Found';
        PurchMatrixLocationLineNotFoundErr: Label 'The location matrix line for colour %1, size run %2, date %3 was not found. Regenerate the matrix.', Comment = '%1: Colour, %2: Size Run, %3: Expected Receipt Date';
        UserSetupNotFoundTitleLbl: Label 'User Setup Not Found';
        UserSetupNotFoundErr: Label 'No User Setup record was found for user %1. Please create a User Setup entry.', Comment = '%1: User ID';
        ItemNotFoundTitleLbl: Label 'Item Not Found';
        LocationNotFoundTitleLbl: Label 'Location Not Found';
        ItemNotFoundErr: Label 'Item %1 was not found.', Comment = '%1: Item No.';
        LocationNotFoundErr: Label 'Location %1 was not found.', Comment = '%1: Location Code';
        LotHeaderNotFoundTitleLbl: Label 'Lot Header Not Found';
        LotHeaderNotFoundErr: Label 'Lot header for lot code %1 and item %2 was not found.', Comment = '%1: Lot Code, %2: Item No.';
        LotLineNotFoundTitleLbl: Label 'Lot Line Not Found';
        LotLineNotFoundErr: Label 'No lot line found for colour %1 and size run %2.', Comment = '%1: Colour, %2: Size Run';
        DistributionHdrPurchNotFoundTitleLbl: Label 'Distribution Header Not Found';
        DistributionHdrPurchNotFoundErr: Label 'Distribution header (type %1, no. %2) was not found.', Comment = '%1: Allocation Type, %2: No.';
}
