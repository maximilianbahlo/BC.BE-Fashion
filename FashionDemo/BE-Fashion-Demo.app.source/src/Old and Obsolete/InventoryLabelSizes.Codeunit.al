#pragma warning disable AA0247
namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5594415 "Inventory Label Sizes"
{
    SingleInstance = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#48770 Pending removal - Access should be internal (30.0)';
    ObsoleteTag = '28.0';

    var
        // ========================================
        // NUMERIC SIZES 1-35
        // ========================================
        Size1Tok: Label '1', Locked = true, MaxLength = 10;
        Size2Tok: Label '2', Locked = true, MaxLength = 10;
        Size3Tok: Label '3', Locked = true, MaxLength = 10;
        Size4Tok: Label '4', Locked = true, MaxLength = 10;
        Size5Tok: Label '5', Locked = true, MaxLength = 10;
        Size6Tok: Label '6', Locked = true, MaxLength = 10;
        Size7Tok: Label '7', Locked = true, MaxLength = 10;
        Size8Tok: Label '8', Locked = true, MaxLength = 10;
        Size9Tok: Label '9', Locked = true, MaxLength = 10;
        Size10Tok: Label '10', Locked = true, MaxLength = 10;
        Size11Tok: Label '11', Locked = true, MaxLength = 10;
        Size12Tok: Label '12', Locked = true, MaxLength = 10;
        Size13Tok: Label '13', Locked = true, MaxLength = 10;
        Size14Tok: Label '14', Locked = true, MaxLength = 10;
        Size15Tok: Label '15', Locked = true, MaxLength = 10;
        Size16Tok: Label '16', Locked = true, MaxLength = 10;
        Size17Tok: Label '17', Locked = true, MaxLength = 10;
        Size17HalfTok: Label '17 1/2', Locked = true, MaxLength = 10;
        Size18Tok: Label '18', Locked = true, MaxLength = 10;
        Size18HalfTok: Label '18 1/2', Locked = true, MaxLength = 10;
        Size19Tok: Label '19', Locked = true, MaxLength = 10;
        Size20Tok: Label '20', Locked = true, MaxLength = 10;
        Size21Tok: Label '21', Locked = true, MaxLength = 10;
        Size22Tok: Label '22', Locked = true, MaxLength = 10;
        Size23Tok: Label '23', Locked = true, MaxLength = 10;
        Size24Tok: Label '24', Locked = true, MaxLength = 10;
        Size25Tok: Label '25', Locked = true, MaxLength = 10;
        Size26Tok: Label '26', Locked = true, MaxLength = 10;
        Size27Tok: Label '27', Locked = true, MaxLength = 10;
        Size28Tok: Label '28', Locked = true, MaxLength = 10;
        Size29Tok: Label '29', Locked = true, MaxLength = 10;
        Size30Tok: Label '30', Locked = true, MaxLength = 10;
        Size31Tok: Label '31', Locked = true, MaxLength = 10;
        Size32Tok: Label '32', Locked = true, MaxLength = 10;
        Size33Tok: Label '33', Locked = true, MaxLength = 10;
        Size34Tok: Label '34', Locked = true, MaxLength = 10;
        Size35Tok: Label '35', Locked = true, MaxLength = 10;

        // ========================================
        // NUMERIC SIZES 36-60 (CLOTHING)
        // ========================================
        Size36Tok: Label '36', Locked = true, MaxLength = 10;
        Size37Tok: Label '37', Locked = true, MaxLength = 10;
        Size38Tok: Label '38', Locked = true, MaxLength = 10;
        Size39Tok: Label '39', Locked = true, MaxLength = 10;
        Size40Tok: Label '40', Locked = true, MaxLength = 10;
        Size41Tok: Label '41', Locked = true, MaxLength = 10;
        Size42Tok: Label '42', Locked = true, MaxLength = 10;
        Size43Tok: Label '43', Locked = true, MaxLength = 10;
        Size44Tok: Label '44', Locked = true, MaxLength = 10;
        Size45Tok: Label '45', Locked = true, MaxLength = 10;
        Size46Tok: Label '46', Locked = true, MaxLength = 10;
        Size47Tok: Label '47', Locked = true, MaxLength = 10;
        Size48Tok: Label '48', Locked = true, MaxLength = 10;
        Size49Tok: Label '49', Locked = true, MaxLength = 10;
        Size50Tok: Label '50', Locked = true, MaxLength = 10;
        Size51Tok: Label '51', Locked = true, MaxLength = 10;
        Size52Tok: Label '52', Locked = true, MaxLength = 10;
        Size53Tok: Label '53', Locked = true, MaxLength = 10;
        Size54Tok: Label '54', Locked = true, MaxLength = 10;
        Size55Tok: Label '55', Locked = true, MaxLength = 10;
        Size56Tok: Label '56', Locked = true, MaxLength = 10;
        Size57Tok: Label '57', Locked = true, MaxLength = 10;
        Size58Tok: Label '58', Locked = true, MaxLength = 10;
        Size59Tok: Label '59', Locked = true, MaxLength = 10;
        Size60Tok: Label '60', Locked = true, MaxLength = 10;

        // ========================================
        // NUMERIC SIZES 61-176 (CHILDREN & LARGE)
        // ========================================
        Size61Tok: Label '61', Locked = true, MaxLength = 10;
        Size62Tok: Label '62', Locked = true, MaxLength = 10;
        Size64Tok: Label '64', Locked = true, MaxLength = 10;
        Size65Tok: Label '65', Locked = true, MaxLength = 10;
        Size66Tok: Label '66', Locked = true, MaxLength = 10;
        Size68Tok: Label '68', Locked = true, MaxLength = 10;
        Size70Tok: Label '70', Locked = true, MaxLength = 10;
        Size75Tok: Label '75', Locked = true, MaxLength = 10;
        Size80Tok: Label '80', Locked = true, MaxLength = 10;
        Size85Tok: Label '85', Locked = true, MaxLength = 10;
        Size86Tok: Label '86', Locked = true, MaxLength = 10;
        Size90Tok: Label '90', Locked = true, MaxLength = 10;
        Size92Tok: Label '92', Locked = true, MaxLength = 10;
        Size94Tok: Label '94', Locked = true, MaxLength = 10;
        Size95Tok: Label '95', Locked = true, MaxLength = 10;
        Size98Tok: Label '98', Locked = true, MaxLength = 10;
        Size100Tok: Label '100', Locked = true, MaxLength = 10;
        Size102Tok: Label '102', Locked = true, MaxLength = 10;
        Size104Tok: Label '104', Locked = true, MaxLength = 10;
        Size105Tok: Label '105', Locked = true, MaxLength = 10;
        Size106Tok: Label '106', Locked = true, MaxLength = 10;
        Size110Tok: Label '110', Locked = true, MaxLength = 10;
        Size114Tok: Label '114', Locked = true, MaxLength = 10;
        Size115Tok: Label '115', Locked = true, MaxLength = 10;
        Size116Tok: Label '116', Locked = true, MaxLength = 10;
        Size120Tok: Label '120', Locked = true, MaxLength = 10;
        Size122Tok: Label '122', Locked = true, MaxLength = 10;
        Size125Tok: Label '125', Locked = true, MaxLength = 10;
        Size128Tok: Label '128', Locked = true, MaxLength = 10;
        Size130Tok: Label '130', Locked = true, MaxLength = 10;
        Size134Tok: Label '134', Locked = true, MaxLength = 10;
        Size140Tok: Label '140', Locked = true, MaxLength = 10;
        Size146Tok: Label '146', Locked = true, MaxLength = 10;
        Size152Tok: Label '152', Locked = true, MaxLength = 10;
        Size155Tok: Label '155', Locked = true, MaxLength = 10;
        Size157Tok: Label '157', Locked = true, MaxLength = 10;
        Size158Tok: Label '158', Locked = true, MaxLength = 10;
        Size159Tok: Label '159', Locked = true, MaxLength = 10;
        Size162Tok: Label '162', Locked = true, MaxLength = 10;
        Size164Tok: Label '164', Locked = true, MaxLength = 10;
        Size165Tok: Label '165', Locked = true, MaxLength = 10;
        Size170Tok: Label '170', Locked = true, MaxLength = 10;
        Size176Tok: Label '176', Locked = true, MaxLength = 10;

        // ========================================
        // HALF SIZES (DECIMAL)
        // ========================================
        Size35DecTok: Label '3,5', Locked = true, MaxLength = 10;
        Size45DecTok: Label '4,5', Locked = true, MaxLength = 10;
        Size55DecTok: Label '5,5', Locked = true, MaxLength = 10;
        Size65DecTok: Label '6,5', Locked = true, MaxLength = 10;
        Size75DecTok: Label '7,5', Locked = true, MaxLength = 10;
        Size85DecTok: Label '8,5', Locked = true, MaxLength = 10;
        Size95DecTok: Label '9,5', Locked = true, MaxLength = 10;
        Size105DecTok: Label '10,5', Locked = true, MaxLength = 10;
        Size115DecTok: Label '11,5', Locked = true, MaxLength = 10;
        Size125DecTok: Label '12,5', Locked = true, MaxLength = 10;
        Size365DecTok: Label '36,5', Locked = true, MaxLength = 10;
        Size375DecTok: Label '37,5', Locked = true, MaxLength = 10;
        Size385DecTok: Label '38,5', Locked = true, MaxLength = 10;
        Size395DecTok: Label '39,5', Locked = true, MaxLength = 10;
        Size405DecTok: Label '40,5', Locked = true, MaxLength = 10;
        Size415DecTok: Label '41,5', Locked = true, MaxLength = 10;

        // ========================================
        // SIZE RANGES (SLASH FORMAT)
        // ========================================
        Size36_38Tok: Label '36/38', Locked = true, MaxLength = 10;
        Size38_40Tok: Label '38/40', Locked = true, MaxLength = 10;
        Size40_42Tok: Label '40/42', Locked = true, MaxLength = 10;
        Size42_44Tok: Label '42/44', Locked = true, MaxLength = 10;
        Size43_45Tok: Label '43/45', Locked = true, MaxLength = 10;
        Size44_46Tok: Label '44/46', Locked = true, MaxLength = 10;
        Size45_47Tok: Label '45/47', Locked = true, MaxLength = 10;
        Size46_48Tok: Label '46/48', Locked = true, MaxLength = 10;
        Size47_49Tok: Label '47/49', Locked = true, MaxLength = 10;
        Size48_50Tok: Label '48/50', Locked = true, MaxLength = 10;
        Size49_51Tok: Label '49/51', Locked = true, MaxLength = 10;
        Size52_54Tok: Label '52/54', Locked = true, MaxLength = 10;
        Size98_104Tok: Label '98/104', Locked = true, MaxLength = 10;
        Size110_116Tok: Label '110/116', Locked = true, MaxLength = 10;
        Size122_128Tok: Label '122/128', Locked = true, MaxLength = 10;
        Size134_140Tok: Label '134/140', Locked = true, MaxLength = 10;
        Size146_152Tok: Label '146/152', Locked = true, MaxLength = 10;

        // ========================================
        // SIZE RANGES (DASH FORMAT)
        // ========================================
        Size35_38Tok: Label '35-38', Locked = true, MaxLength = 10;
        Size39_42Tok: Label '39-42', Locked = true, MaxLength = 10;
        Size43_46Tok: Label '43-46', Locked = true, MaxLength = 10;

        // ========================================
        // ALPHA SIZES (S, M, L, XL)
        // ========================================
        LTok: Label 'L', MaxLength = 10;
        MTok: Label 'M', MaxLength = 10;
        SizeLTok: Label 'L', Locked = true, MaxLength = 10;
        SizeLXLTok: Label 'L/XL', Locked = true, MaxLength = 10;
        SizeMTok: Label 'M', Locked = true, MaxLength = 10;
        SizeSTok: Label 'S', Locked = true, MaxLength = 10;
        SizeXLTok: Label 'XL', Locked = true, MaxLength = 10;
        SizeXSTok: Label 'XS', Locked = true, MaxLength = 10;
        SizeXXLTok: Label 'XXL', Locked = true, MaxLength = 10;
        SizeXXSTok: Label 'XXS', Locked = true, MaxLength = 10;
        SizeXXXLTok: Label 'XXXL', Locked = true, MaxLength = 10;
        STok: Label 'S', MaxLength = 10;
        XLTok: Label 'XL', MaxLength = 10;
        XSTok: Label 'XS', MaxLength = 10;
        XXLTok: Label 'XXL', MaxLength = 10;
        XXSTok: Label 'XXS', MaxLength = 10;
        XXXLTok: Label 'XXXL', MaxLength = 10;

        // ========================================
        // WIDTH SIZES (W-SERIES)
        // ========================================
        SizeW28Tok: Label 'W28', Locked = true, MaxLength = 10;
        SizeW30Tok: Label 'W30', Locked = true, MaxLength = 10;
        SizeW32Tok: Label 'W32', Locked = true, MaxLength = 10;
        SizeW34Tok: Label 'W34', Locked = true, MaxLength = 10;
        SizeW36Tok: Label 'W36', Locked = true, MaxLength = 10;
        SizeW38Tok: Label 'W38', Locked = true, MaxLength = 10;
        SizeW40Tok: Label 'W40', Locked = true, MaxLength = 10;
        SizeW42Tok: Label 'W42', Locked = true, MaxLength = 10;

        // ========================================
        // VOLUME SIZES (ML)
        // ========================================
        Size100MLTok: Label '100ML', Locked = true, MaxLength = 10;
        Size200MLTok: Label '200ML', Locked = true, MaxLength = 10;
        Size250MLTok: Label '250ML', Locked = true, MaxLength = 10;
        Size300MLTok: Label '300ML', Locked = true, MaxLength = 10;

        // ========================================
        // SIZE CATEGORY LABELS - WOMEN'S
        // ========================================
        WomensLbl: Label 'WOMENS', MaxLength = 30;
        WomensSize34to56Lbl: Label 'Womens Size 34 to 56', MaxLength = 30;
        WomensShoesEu36to42Lbl: Label 'Womens Shoes EU36 to 42', MaxLength = 30;
        WomensShoesUk3to8Lbl: Label 'Womens Shoes UK3 to 8', MaxLength = 30;
        WomensSizesLbl: Label 'WOMENS SIZE', MaxLength = 30;

        // ========================================
        // SIZE CATEGORY LABELS - MEN'S
        // ========================================
        CollarWidthMensShirtLbl: Label 'Collar Width Mens Shirt', MaxLength = 30;
        MensInter90to114Lbl: Label 'Mens Inter 90 to 114', MaxLength = 30;
        MensSize44to66Lbl: Label 'Mens Size 44 to 66', MaxLength = 30;
        MensShoesEu39to47Lbl: Label 'Mens Shoes EU39 to 47', MaxLength = 30;
        MensShoesUk6to13Lbl: Label 'Mens Shoes UK6 to 13', MaxLength = 30;
        MensSizesLbl: Label 'MENS SIZE', MaxLength = 30;

        // ========================================
        // SIZE CATEGORY LABELS - CHILDREN'S
        // ========================================
        ChildrensDsLbl: Label 'Childrens DS', MaxLength = 30;
        ChildrensShoes23to35Lbl: Label 'Childrens Shoes 23 to 35', MaxLength = 30;
        ChildrensSize86to176Lbl: Label 'Childrens Size 86 to 176', MaxLength = 30;

        // ========================================
        // SIZE CATEGORY LABELS - UNISEX & OTHER
        // ========================================
        UniSizesLbl: Label 'UNISEX SIZE', MaxLength = 30;
        UnisexXxsToXxxlLbl: Label 'Unisex XXS to XXXL', MaxLength = 30;
        OneSizeLbl: Label 'One Size', MaxLength = 30;

        // ========================================
        // SIZE CATEGORY LABELS - JEANS LENGTHS
        // ========================================
        JeansLength28Lbl: Label 'Jeans Length 28', MaxLength = 30;
        JeansLength29Lbl: Label 'Jeans Length 29', MaxLength = 30;
        JeansLength30Lbl: Label 'Jeans Length 30', MaxLength = 30;
        JeansLength31Lbl: Label 'Jeans Length 31', MaxLength = 30;
        JeansLength32Lbl: Label 'Jeans Length 32', MaxLength = 30;
        JeansLength34Lbl: Label 'Jeans Length 34', MaxLength = 30;
        JeansLength36Lbl: Label 'Jeans Length 36', MaxLength = 30;
        JeansLength38Lbl: Label 'Jeans Length 38', MaxLength = 30;
        JeansLength40Lbl: Label 'Jeans Length 40', MaxLength = 30;
        JeansLength42Lbl: Label 'Jeans Length 42', MaxLength = 30;

        // ========================================
        // SIZE CATEGORY LABELS - ACCESSORIES
        // ========================================
        CareProducts100to300mlLbl: Label 'Care Products 100 to 300ml', MaxLength = 30;
        Gloves6to13Lbl: Label 'Gloves 6 to 13', MaxLength = 30;
        KneeSocksLbl: Label 'Knee Socks', MaxLength = 30;
        MiddleZipperLbl: Label 'Middle Zipper', MaxLength = 30;
        Rings15to23Lbl: Label 'Rings 15 to 23', MaxLength = 30;
        SkisSnowboardsLbl: Label 'Skis & Snowboards', MaxLength = 30;
        SocksEu36to46Lbl: Label 'Socks EU36 to 46', MaxLength = 30;
        SocksNormalSizesLbl: Label 'SocksNormalSizes', MaxLength = 30;
        SocksUk9to13Lbl: Label 'Socks UK9 to 13', MaxLength = 30;

        // ========================================
        // SIZE LABELS & DESCRIPTORS
        // ========================================
        ComfortLbl: Label 'Comfort', MaxLength = 20;
        DashTok: Label '-', Locked = true, MaxLength = 20;
        Inch26to44Lbl: Label 'Inch26to44', MaxLength = 30;
        InchSizesLbl: Label 'INCH sizes', MaxLength = 20;
        InchTok: Label 'INCH', Locked = true, MaxLength = 10;
        LengthIngredientsLbl: Label 'LengthIngredients', MaxLength = 30;
        NOSBranchesLbl: Label 'NOSBranches', MaxLength = 30;
        NoSizeSmallLbl: Label 'NoSizeSmall', MaxLength = 30;
        RegularLbl: Label 'Regular', MaxLength = 20;
        SingleDashTok: Label '-', Locked = true, MaxLength = 10;
        SizeLabelLbl: Label 'Size label', MaxLength = 30;
        SizelabelDetailsLbl: Label 'SIZELABEL DETAILS', MaxLength = 30;
        SizeRunHÜTok: Label 'HÜ', Locked = true, MaxLength = 20;
        SlimLbl: Label 'Slim', MaxLength = 20;
        TshirtClassicLbl: Label 'TshirtClassic', MaxLength = 30;

    // ========================================
    // GETTERS: NUMERIC SIZES 1-35
    // ========================================
    procedure GetSize1Tok(): Code[10]
    begin
        exit(Size1Tok);
    end;

    procedure GetSize2Tok(): Code[10]
    begin
        exit(Size2Tok);
    end;

    procedure GetSize3Tok(): Code[10]
    begin
        exit(Size3Tok);
    end;

    procedure GetSize4Tok(): Code[10]
    begin
        exit(Size4Tok);
    end;

    procedure GetSize5Tok(): Code[10]
    begin
        exit(Size5Tok);
    end;

    procedure GetSize6Tok(): Code[10]
    begin
        exit(Size6Tok);
    end;

    procedure GetSize7Tok(): Code[10]
    begin
        exit(Size7Tok);
    end;

    procedure GetSize8Tok(): Code[10]
    begin
        exit(Size8Tok);
    end;

    procedure GetSize9Tok(): Code[10]
    begin
        exit(Size9Tok);
    end;

    procedure GetSize10Tok(): Code[10]
    begin
        exit(Size10Tok);
    end;

    procedure GetSize11Tok(): Code[10]
    begin
        exit(Size11Tok);
    end;

    procedure GetSize12Tok(): Code[10]
    begin
        exit(Size12Tok);
    end;

    procedure GetSize13Tok(): Code[10]
    begin
        exit(Size13Tok);
    end;

    procedure GetSize14Tok(): Code[10]
    begin
        exit(Size14Tok);
    end;

    procedure GetSize15Tok(): Code[10]
    begin
        exit(Size15Tok);
    end;

    procedure GetSize16Tok(): Code[10]
    begin
        exit(Size16Tok);
    end;

    procedure GetSize17Tok(): Code[10]
    begin
        exit(Size17Tok);
    end;

    procedure GetSize17HalfTok(): Code[10]
    begin
        exit(Size17HalfTok);
    end;

    procedure GetSize18Tok(): Code[10]
    begin
        exit(Size18Tok);
    end;

    procedure GetSize18HalfTok(): Code[10]
    begin
        exit(Size18HalfTok);
    end;

    procedure GetSize19Tok(): Code[10]
    begin
        exit(Size19Tok);
    end;

    procedure GetSize20Tok(): Code[10]
    begin
        exit(Size20Tok);
    end;

    procedure GetSize21Tok(): Code[10]
    begin
        exit(Size21Tok);
    end;

    procedure GetSize22Tok(): Code[10]
    begin
        exit(Size22Tok);
    end;

    procedure GetSize23Tok(): Code[10]
    begin
        exit(Size23Tok);
    end;

    procedure GetSize24Tok(): Code[10]
    begin
        exit(Size24Tok);
    end;

    procedure GetSize25Tok(): Code[10]
    begin
        exit(Size25Tok);
    end;

    procedure GetSize26Tok(): Code[10]
    begin
        exit(Size26Tok);
    end;

    procedure GetSize27Tok(): Code[10]
    begin
        exit(Size27Tok);
    end;

    procedure GetSize28Tok(): Code[10]
    begin
        exit(Size28Tok);
    end;

    procedure GetSize29Tok(): Code[10]
    begin
        exit(Size29Tok);
    end;

    procedure GetSize30Tok(): Code[10]
    begin
        exit(Size30Tok);
    end;

    procedure GetSize31Tok(): Code[10]
    begin
        exit(Size31Tok);
    end;

    procedure GetSize32Tok(): Code[10]
    begin
        exit(Size32Tok);
    end;

    procedure GetSize33Tok(): Code[10]
    begin
        exit(Size33Tok);
    end;

    procedure GetSize34Tok(): Code[10]
    begin
        exit(Size34Tok);
    end;

    procedure GetSize35Tok(): Code[10]
    begin
        exit(Size35Tok);
    end;

    // ========================================
    // GETTERS: NUMERIC SIZES 36-60 (CLOTHING)
    // ========================================
    procedure GetSize36Tok(): Code[10]
    begin
        exit(Size36Tok);
    end;

    procedure GetSize37Tok(): Code[10]
    begin
        exit(Size37Tok);
    end;

    procedure GetSize38Tok(): Code[10]
    begin
        exit(Size38Tok);
    end;

    procedure GetSize39Tok(): Code[10]
    begin
        exit(Size39Tok);
    end;

    procedure GetSize40Tok(): Code[10]
    begin
        exit(Size40Tok);
    end;

    procedure GetSize41Tok(): Code[10]
    begin
        exit(Size41Tok);
    end;

    procedure GetSize42Tok(): Code[10]
    begin
        exit(Size42Tok);
    end;

    procedure GetSize43Tok(): Code[10]
    begin
        exit(Size43Tok);
    end;

    procedure GetSize44Tok(): Code[10]
    begin
        exit(Size44Tok);
    end;

    procedure GetSize45Tok(): Code[10]
    begin
        exit(Size45Tok);
    end;

    procedure GetSize46Tok(): Code[10]
    begin
        exit(Size46Tok);
    end;

    procedure GetSize47Tok(): Code[10]
    begin
        exit(Size47Tok);
    end;

    procedure GetSize48Tok(): Code[10]
    begin
        exit(Size48Tok);
    end;

    procedure GetSize49Tok(): Code[10]
    begin
        exit(Size49Tok);
    end;

    procedure GetSize50Tok(): Code[10]
    begin
        exit(Size50Tok);
    end;

    procedure GetSize51Tok(): Code[10]
    begin
        exit(Size51Tok);
    end;

    procedure GetSize52Tok(): Code[10]
    begin
        exit(Size52Tok);
    end;

    procedure GetSize53Tok(): Code[10]
    begin
        exit(Size53Tok);
    end;

    procedure GetSize54Tok(): Code[10]
    begin
        exit(Size54Tok);
    end;

    procedure GetSize55Tok(): Code[10]
    begin
        exit(Size55Tok);
    end;

    procedure GetSize56Tok(): Code[10]
    begin
        exit(Size56Tok);
    end;

    procedure GetSize57Tok(): Code[10]
    begin
        exit(Size57Tok);
    end;

    procedure GetSize58Tok(): Code[10]
    begin
        exit(Size58Tok);
    end;

    procedure GetSize59Tok(): Code[10]
    begin
        exit(Size59Tok);
    end;

    procedure GetSize60Tok(): Code[10]
    begin
        exit(Size60Tok);
    end;

    // ========================================
    // GETTERS: NUMERIC SIZES 61-176 (CHILDREN & LARGE)
    // ========================================
    procedure GetSize61Tok(): Code[10]
    begin
        exit(Size61Tok);
    end;

    procedure GetSize62Tok(): Code[10]
    begin
        exit(Size62Tok);
    end;

    procedure GetSize64Tok(): Code[10]
    begin
        exit(Size64Tok);
    end;

    procedure GetSize65Tok(): Code[10]
    begin
        exit(Size65Tok);
    end;

    procedure GetSize66Tok(): Code[10]
    begin
        exit(Size66Tok);
    end;

    procedure GetSize68Tok(): Code[10]
    begin
        exit(Size68Tok);
    end;

    procedure GetSize70Tok(): Code[10]
    begin
        exit(Size70Tok);
    end;

    procedure GetSize75Tok(): Code[10]
    begin
        exit(Size75Tok);
    end;

    procedure GetSize80Tok(): Code[10]
    begin
        exit(Size80Tok);
    end;

    procedure GetSize85Tok(): Code[10]
    begin
        exit(Size85Tok);
    end;

    procedure GetSize86Tok(): Code[10]
    begin
        exit(Size86Tok);
    end;

    procedure GetSize90Tok(): Code[10]
    begin
        exit(Size90Tok);
    end;

    procedure GetSize92Tok(): Code[10]
    begin
        exit(Size92Tok);
    end;

    procedure GetSize94Tok(): Code[10]
    begin
        exit(Size94Tok);
    end;

    procedure GetSize95Tok(): Code[10]
    begin
        exit(Size95Tok);
    end;

    procedure GetSize98Tok(): Code[10]
    begin
        exit(Size98Tok);
    end;

    procedure GetSize100Tok(): Code[10]
    begin
        exit(Size100Tok);
    end;

    procedure GetSize102Tok(): Code[10]
    begin
        exit(Size102Tok);
    end;

    procedure GetSize104Tok(): Code[10]
    begin
        exit(Size104Tok);
    end;

    procedure GetSize105Tok(): Code[10]
    begin
        exit(Size105Tok);
    end;

    procedure GetSize106Tok(): Code[10]
    begin
        exit(Size106Tok);
    end;

    procedure GetSize110Tok(): Code[10]
    begin
        exit(Size110Tok);
    end;

    procedure GetSize114Tok(): Code[10]
    begin
        exit(Size114Tok);
    end;

    procedure GetSize115Tok(): Code[10]
    begin
        exit(Size115Tok);
    end;

    procedure GetSize116Tok(): Code[10]
    begin
        exit(Size116Tok);
    end;

    procedure GetSize120Tok(): Code[10]
    begin
        exit(Size120Tok);
    end;

    procedure GetSize122Tok(): Code[10]
    begin
        exit(Size122Tok);
    end;

    procedure GetSize125Tok(): Code[10]
    begin
        exit(Size125Tok);
    end;

    procedure GetSize128Tok(): Code[10]
    begin
        exit(Size128Tok);
    end;

    procedure GetSize130Tok(): Code[10]
    begin
        exit(Size130Tok);
    end;

    procedure GetSize134Tok(): Code[10]
    begin
        exit(Size134Tok);
    end;

    procedure GetSize140Tok(): Code[10]
    begin
        exit(Size140Tok);
    end;

    procedure GetSize146Tok(): Code[10]
    begin
        exit(Size146Tok);
    end;

    procedure GetSize152Tok(): Code[10]
    begin
        exit(Size152Tok);
    end;

    procedure GetSize155Tok(): Code[10]
    begin
        exit(Size155Tok);
    end;

    procedure GetSize157Tok(): Code[10]
    begin
        exit(Size157Tok);
    end;

    procedure GetSize158Tok(): Code[10]
    begin
        exit(Size158Tok);
    end;

    procedure GetSize159Tok(): Code[10]
    begin
        exit(Size159Tok);
    end;

    procedure GetSize162Tok(): Code[10]
    begin
        exit(Size162Tok);
    end;

    procedure GetSize164Tok(): Code[10]
    begin
        exit(Size164Tok);
    end;

    procedure GetSize165Tok(): Code[10]
    begin
        exit(Size165Tok);
    end;

    procedure GetSize170Tok(): Code[10]
    begin
        exit(Size170Tok);
    end;

    procedure GetSize176Tok(): Code[10]
    begin
        exit(Size176Tok);
    end;

    // ========================================
    // GETTERS: HALF SIZES (DECIMAL)
    // ========================================
    procedure GetSize35DecTok(): Code[10]
    begin
        exit(Size35DecTok);
    end;

    procedure GetSize45DecTok(): Code[10]
    begin
        exit(Size45DecTok);
    end;

    procedure GetSize55DecTok(): Code[10]
    begin
        exit(Size55DecTok);
    end;

    procedure GetSize65DecTok(): Code[10]
    begin
        exit(Size65DecTok);
    end;

    procedure GetSize75DecTok(): Code[10]
    begin
        exit(Size75DecTok);
    end;

    procedure GetSize85DecTok(): Code[10]
    begin
        exit(Size85DecTok);
    end;

    procedure GetSize95DecTok(): Code[10]
    begin
        exit(Size95DecTok);
    end;

    procedure GetSize105DecTok(): Code[10]
    begin
        exit(Size105DecTok);
    end;

    procedure GetSize115DecTok(): Code[10]
    begin
        exit(Size115DecTok);
    end;

    procedure GetSize125DecTok(): Code[10]
    begin
        exit(Size125DecTok);
    end;

    procedure GetSize365DecTok(): Code[10]
    begin
        exit(Size365DecTok);
    end;

    procedure GetSize375DecTok(): Code[10]
    begin
        exit(Size375DecTok);
    end;

    procedure GetSize385DecTok(): Code[10]
    begin
        exit(Size385DecTok);
    end;

    procedure GetSize395DecTok(): Code[10]
    begin
        exit(Size395DecTok);
    end;

    procedure GetSize405DecTok(): Code[10]
    begin
        exit(Size405DecTok);
    end;

    procedure GetSize415DecTok(): Code[10]
    begin
        exit(Size415DecTok);
    end;

    // ========================================
    // GETTERS: SIZE RANGES (SLASH FORMAT)
    // ========================================
    procedure GetSize36_38Tok(): Code[10]
    begin
        exit(Size36_38Tok);
    end;

    procedure GetSize38_40Tok(): Code[10]
    begin
        exit(Size38_40Tok);
    end;

    procedure GetSize40_42Tok(): Code[10]
    begin
        exit(Size40_42Tok);
    end;

    procedure GetSize42_44Tok(): Code[10]
    begin
        exit(Size42_44Tok);
    end;

    procedure GetSize43_45Tok(): Code[10]
    begin
        exit(Size43_45Tok);
    end;

    procedure GetSize44_46Tok(): Code[10]
    begin
        exit(Size44_46Tok);
    end;

    procedure GetSize45_47Tok(): Code[10]
    begin
        exit(Size45_47Tok);
    end;

    procedure GetSize46_48(): Code[10]
    begin
        exit(Size46_48Tok)
    end;

    procedure GetSize47_49Tok(): Code[10]
    begin
        exit(Size47_49Tok);
    end;

    procedure GetSize48_50Tok(): Code[10]
    begin
        exit(Size48_50Tok);
    end;

    procedure GetSize49_51Tok(): Code[10]
    begin
        exit(Size49_51Tok);
    end;

    procedure GetSize52_54Tok(): Code[10]
    begin
        exit(Size52_54Tok);
    end;

    procedure GetSize98_104Tok(): Code[10]
    begin
        exit(Size98_104Tok);
    end;

    procedure GetSize110_116Tok(): Code[10]
    begin
        exit(Size110_116Tok);
    end;

    procedure GetSize122_128Tok(): Code[10]
    begin
        exit(Size122_128Tok);
    end;

    procedure GetSize134_140Tok(): Code[10]
    begin
        exit(Size134_140Tok);
    end;

    procedure GetSize146_152Tok(): Code[10]
    begin
        exit(Size146_152Tok);
    end;

    // ========================================
    // GETTERS: SIZE RANGES (DASH FORMAT)
    // ========================================
    procedure GetSize35_38Tok(): Code[10]
    begin
        exit(Size35_38Tok);
    end;

    procedure GetSize39_42Tok(): Code[10]
    begin
        exit(Size39_42Tok);
    end;

    procedure GetSize43_46Tok(): Code[10]
    begin
        exit(Size43_46Tok);
    end;

    // ========================================
    // GETTERS: ALPHA SIZES (S, M, L, XL)
    // ========================================
    procedure GetLTok(): Code[10]
    begin
        exit(LTok);
    end;

    procedure GetMTok(): Code[10]
    begin
        exit(MTok);
    end;

    procedure GetSizeLTok(): Code[10]
    begin
        exit(SizeLTok);
    end;

    procedure GetSizeLXLTok(): Code[10]
    begin
        exit(SizeLXLTok);
    end;

    procedure GetSizeMTok(): Code[10]
    begin
        exit(SizeMTok);
    end;

    procedure GetSizeSTok(): Code[10]
    begin
        exit(SizeSTok);
    end;

    procedure GetSizeXLTok(): Code[10]
    begin
        exit(SizeXLTok);
    end;

    procedure GetSizeXSTok(): Code[10]
    begin
        exit(SizeXSTok);
    end;

    procedure GetSizeXXLTok(): Code[10]
    begin
        exit(SizeXXLTok);
    end;

    procedure GetSizeXXSTok(): Code[10]
    begin
        exit(SizeXXSTok);
    end;

    procedure GetSizeXXXLTok(): Code[10]
    begin
        exit(SizeXXXLTok);
    end;

    procedure GetSTok(): Code[10]
    begin
        exit(STok);
    end;

    procedure GetXLTok(): Code[10]
    begin
        exit(XLTok);
    end;

    procedure GetXSTok(): Code[10]
    begin
        exit(XSTok);
    end;

    procedure GetXXLTok(): Code[10]
    begin
        exit(XXLTok);
    end;

    procedure GetXXSTok(): Code[10]
    begin
        exit(XXSTok);
    end;

    procedure GetXXXLTok(): Code[10]
    begin
        exit(XXXLTok);
    end;

    // ========================================
    // GETTERS: WIDTH SIZES (W-SERIES)
    // ========================================
    procedure GetSizeW28Tok(): Code[10]
    begin
        exit(SizeW28Tok);
    end;

    procedure GetSizeW30Tok(): Code[10]
    begin
        exit(SizeW30Tok);
    end;

    procedure GetSizeW32Tok(): Code[10]
    begin
        exit(SizeW32Tok);
    end;

    procedure GetSizeW34Tok(): Code[10]
    begin
        exit(SizeW34Tok);
    end;

    procedure GetSizeW36Tok(): Code[10]
    begin
        exit(SizeW36Tok);
    end;

    procedure GetSizeW38Tok(): Code[10]
    begin
        exit(SizeW38Tok);
    end;

    procedure GetSizeW40Tok(): Code[10]
    begin
        exit(SizeW40Tok);
    end;

    procedure GetSizeW42Tok(): Code[10]
    begin
        exit(SizeW42Tok);
    end;

    // ========================================
    // GETTERS: VOLUME SIZES (ML)
    // ========================================
    procedure GetSize100MLTok(): Code[10]
    begin
        exit(Size100MLTok);
    end;

    procedure GetSize200MLTok(): Code[10]
    begin
        exit(Size200MLTok);
    end;

    procedure GetSize250MLTok(): Code[10]
    begin
        exit(Size250MLTok);
    end;

    procedure GetSize300MLTok(): Code[10]
    begin
        exit(Size300MLTok);
    end;

    // ========================================
    // GETTERS: SIZE CATEGORY LABELS - WOMEN'S
    // ========================================
    procedure GetWomensLbl(): Text[30]
    begin
        exit(WomensLbl);
    end;

    procedure GetWomensSize34to56Lbl(): Text[30]
    begin
        exit(WomensSize34to56Lbl);
    end;

    procedure GetWomensShoesEu36to42Lbl(): Text[30]
    begin
        exit(WomensShoesEu36to42Lbl);
    end;

    procedure GetWomensShoesUk3to8Lbl(): Text[30]
    begin
        exit(WomensShoesUk3to8Lbl);
    end;

    procedure GetWomensSizesLbl(): Text[30]
    begin
        exit(WomensSizesLbl);
    end;

    // ========================================
    // GETTERS: SIZE CATEGORY LABELS - MEN'S
    // ========================================
    procedure GetCollarWidthMensShirtLbl(): Text[30]
    begin
        exit(CollarWidthMensShirtLbl);
    end;

    procedure GetMensInter90to114Lbl(): Text[30]
    begin
        exit(MensInter90to114Lbl);
    end;

    procedure GetMensSize44to66Lbl(): Text[30]
    begin
        exit(MensSize44to66Lbl);
    end;

    procedure GetMensShoesEu39to47Lbl(): Text[30]
    begin
        exit(MensShoesEu39to47Lbl);
    end;

    procedure GetMensShoesUk6to13Lbl(): Text[30]
    begin
        exit(MensShoesUk6to13Lbl);
    end;

    procedure GetMensSizesLbl(): Text[30]
    begin
        exit(MensSizesLbl);
    end;

    // ========================================
    // GETTERS: SIZE CATEGORY LABELS - CHILDREN'S
    // ========================================
    procedure GetChildrensDsLbl(): Text[30]
    begin
        exit(ChildrensDsLbl);
    end;

    procedure GetChildrensShoes23to35Lbl(): Text[30]
    begin
        exit(ChildrensShoes23to35Lbl);
    end;

    procedure GetChildrensSize86to176Lbl(): Text[30]
    begin
        exit(ChildrensSize86to176Lbl);
    end;

    // ========================================
    // GETTERS: SIZE CATEGORY LABELS - UNISEX & OTHER
    // ========================================
    procedure GetOneSizeLbl(): Text[30]
    begin
        exit(OneSizeLbl);
    end;

    procedure GetUniSizesLbl(): Text[30]
    begin
        exit(UniSizesLbl);
    end;

    procedure GetUnisexXxsToXxxlLbl(): Text[30]
    begin
        exit(UnisexXxsToXxxlLbl);
    end;

    // ========================================
    // GETTERS: SIZE CATEGORY LABELS - JEANS LENGTHS
    // ========================================
    procedure GetJeansLength28Lbl(): Text[30]
    begin
        exit(JeansLength28Lbl);
    end;

    procedure GetJeansLength29Lbl(): Text[30]
    begin
        exit(JeansLength29Lbl);
    end;

    procedure GetJeansLength30Lbl(): Text[30]
    begin
        exit(JeansLength30Lbl);
    end;

    procedure GetJeansLength31Lbl(): Text[30]
    begin
        exit(JeansLength31Lbl);
    end;

    procedure GetJeansLength32Lbl(): Text[30]
    begin
        exit(JeansLength32Lbl);
    end;

    procedure GetJeansLength34Lbl(): Text[30]
    begin
        exit(JeansLength34Lbl);
    end;

    procedure GetJeansLength36Lbl(): Text[30]
    begin
        exit(JeansLength36Lbl);
    end;

    procedure GetJeansLength38Lbl(): Text[30]
    begin
        exit(JeansLength38Lbl);
    end;

    procedure GetJeansLength40Lbl(): Text[30]
    begin
        exit(JeansLength40Lbl);
    end;

    procedure GetJeansLength42Lbl(): Text[30]
    begin
        exit(JeansLength42Lbl);
    end;

    // ========================================
    // GETTERS: SIZE CATEGORY LABELS - ACCESSORIES
    // ========================================
    procedure GetCareProducts100to300mlLbl(): Text[30]
    begin
        exit(CareProducts100to300mlLbl);
    end;

    procedure GetGloves6to13Lbl(): Text[30]
    begin
        exit(Gloves6to13Lbl);
    end;

    procedure GetKneeSocksLbl(): Text[30]
    begin
        exit(KneeSocksLbl);
    end;

    procedure GetMiddleZipperLbl(): Text[30]
    begin
        exit(MiddleZipperLbl);
    end;

    procedure GetRings15to23Lbl(): Text[30]
    begin
        exit(Rings15to23Lbl);
    end;

    procedure GetSkisSnowboardsLbl(): Text[30]
    begin
        exit(SkisSnowboardsLbl);
    end;

    procedure GetSocksEu36to46Lbl(): Text[30]
    begin
        exit(SocksEu36to46Lbl);
    end;

    procedure GetSocksNormalSizesLbl(): Text[30]
    begin
        exit(SocksNormalSizesLbl);
    end;

    procedure GetSocksUk9to13Lbl(): Text[30]
    begin
        exit(SocksUk9to13Lbl);
    end;

    // ========================================
    // GETTERS: SIZE LABELS & DESCRIPTORS
    // ========================================
    procedure GetComfortLbl(): Code[20]
    begin
        exit(ComfortLbl);
    end;

    procedure GetDashTok(): Code[20]
    begin
        exit(DashTok);
    end;

    procedure GetInch26to44Lbl(): Text[30]
    begin
        exit(Inch26to44Lbl);
    end;

    procedure GetInchSizesLbl(): Code[20]
    begin
        exit(InchSizesLbl);
    end;

    procedure GetInchTok(): Code[10]
    begin
        exit(InchTok);
    end;

    procedure GetLengthIngredientsLbl(): Text[30]
    begin
        exit(LengthIngredientsLbl);
    end;

    procedure GetNOSBranchesLbl(): Text[30]
    begin
        exit(NOSBranchesLbl);
    end;

    procedure GetNoSizeSmallLbl(): Text[30]
    begin
        exit(NoSizeSmallLbl);
    end;

    procedure GetRegularLbl(): Code[20]
    begin
        exit(RegularLbl);
    end;

    procedure GetSingleDashTok(): Code[10]
    begin
        exit(SingleDashTok);
    end;

    procedure GetSizeLabelLbl(): Code[30]
    begin
        exit(SizeLabelLbl);
    end;

    procedure GetSizelabelDetailsLbl(): Code[30]
    begin
        exit(SizelabelDetailsLbl);
    end;

    procedure GetSizeRunHÜTok(): Code[20]
    begin
        exit(SizeRunHÜTok);
    end;

    procedure GetSlimLbl(): Code[20]
    begin
        exit(SlimLbl);
    end;

    procedure GetTshirtClassicLbl(): Text[30]
    begin
        exit(TshirtClassicLbl);
    end;
}

