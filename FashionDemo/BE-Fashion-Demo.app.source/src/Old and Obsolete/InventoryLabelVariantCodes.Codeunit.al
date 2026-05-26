#pragma warning disable AA0247
namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5240928 "Inventory Label Variant Codes"
{
    SingleInstance = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#48770 Pending removal - Access should be internal (30.0)';
    ObsoleteTag = '28.0';

    var
        // ========================================
        // VARIANT CODES 1-20
        // ========================================
        VariantCode1Tok: Label '1', Locked = true, MaxLength = 10;
        VariantCode2Tok: Label '2', Locked = true, MaxLength = 10;
        VariantCode3Tok: Label '3', Locked = true, MaxLength = 10;
        VariantCode4Tok: Label '4', Locked = true, MaxLength = 10;
        VariantCode5Tok: Label '5', Locked = true, MaxLength = 10;
        VariantCode6Tok: Label '6', Locked = true, MaxLength = 10;
        VariantCode7Tok: Label '7', Locked = true, MaxLength = 10;
        VariantCode8Tok: Label '8', Locked = true, MaxLength = 10;
        VariantCode9Tok: Label '9', Locked = true, MaxLength = 10;
        VariantCode10Tok: Label '10', Locked = true, MaxLength = 10;
        VariantCode11Tok: Label '11', Locked = true, MaxLength = 10;
        VariantCode12Tok: Label '12', Locked = true, MaxLength = 10;
        VariantCode13Tok: Label '13', Locked = true, MaxLength = 10;
        VariantCode14Tok: Label '14', Locked = true, MaxLength = 10;
        VariantCode15Tok: Label '15', Locked = true, MaxLength = 10;
        VariantCode16Tok: Label '16', Locked = true, MaxLength = 10;
        VariantCode17Tok: Label '17', Locked = true, MaxLength = 10;
        VariantCode18Tok: Label '18', Locked = true, MaxLength = 10;
        VariantCode19Tok: Label '19', Locked = true, MaxLength = 10;
        VariantCode20Tok: Label '20', Locked = true, MaxLength = 10;

        // ========================================
        // VARIANT CODES 21-40
        // ========================================
        VariantCode21Tok: Label '21', Locked = true, MaxLength = 10;
        VariantCode22Tok: Label '22', Locked = true, MaxLength = 10;
        VariantCode23Tok: Label '23', Locked = true, MaxLength = 10;
        VariantCode24Tok: Label '24', Locked = true, MaxLength = 10;
        VariantCode25Tok: Label '25', Locked = true, MaxLength = 10;
        VariantCode26Tok: Label '26', Locked = true, MaxLength = 10;
        VariantCode27Tok: Label '27', Locked = true, MaxLength = 10;
        VariantCode28Tok: Label '28', Locked = true, MaxLength = 10;
        VariantCode29Tok: Label '29', Locked = true, MaxLength = 10;
        VariantCode30Tok: Label '30', Locked = true, MaxLength = 10;
        VariantCode31Tok: Label '31', Locked = true, MaxLength = 10;
        VariantCode32Tok: Label '32', Locked = true, MaxLength = 10;
        VariantCode33Tok: Label '33', Locked = true, MaxLength = 10;
        VariantCode34Tok: Label '34', Locked = true, MaxLength = 10;
        VariantCode35Tok: Label '35', Locked = true, MaxLength = 10;
        VariantCode36Tok: Label '36', Locked = true, MaxLength = 10;
        VariantCode37Tok: Label '37', Locked = true, MaxLength = 10;
        VariantCode38Tok: Label '38', Locked = true, MaxLength = 10;
        VariantCode39Tok: Label '39', Locked = true, MaxLength = 10;
        VariantCode40Tok: Label '40', Locked = true, MaxLength = 10;

        // ========================================
        // VARIANT CODES 41-60
        // ========================================
        VariantCode41Tok: Label '41', Locked = true, MaxLength = 10;
        VariantCode42Tok: Label '42', Locked = true, MaxLength = 10;
        VariantCode43Tok: Label '43', Locked = true, MaxLength = 10;
        VariantCode44Tok: Label '44', Locked = true, MaxLength = 10;
        VariantCode45Tok: Label '45', Locked = true, MaxLength = 10;
        VariantCode46Tok: Label '46', Locked = true, MaxLength = 10;
        VariantCode47Tok: Label '47', Locked = true, MaxLength = 10;
        VariantCode48Tok: Label '48', Locked = true, MaxLength = 10;
        VariantCode49Tok: Label '49', Locked = true, MaxLength = 10;
        VariantCode50Tok: Label '50', Locked = true, MaxLength = 10;
        VariantCode51Tok: Label '51', Locked = true, MaxLength = 10;
        VariantCode52Tok: Label '52', Locked = true, MaxLength = 10;
        VariantCode53Tok: Label '53', Locked = true, MaxLength = 10;
        VariantCode54Tok: Label '54', Locked = true, MaxLength = 10;
        VariantCode55Tok: Label '55', Locked = true, MaxLength = 10;
        VariantCode56Tok: Label '56', Locked = true, MaxLength = 10;
        VariantCode57Tok: Label '57', Locked = true, MaxLength = 10;
        VariantCode58Tok: Label '58', Locked = true, MaxLength = 10;
        VariantCode59Tok: Label '59', Locked = true, MaxLength = 10;
        VariantCode60Tok: Label '60', Locked = true, MaxLength = 10;

        // ========================================
        // VARIANT CODES 61-80
        // ========================================
        VariantCode61Tok: Label '61', Locked = true, MaxLength = 10;
        VariantCode62Tok: Label '62', Locked = true, MaxLength = 10;
        VariantCode63Tok: Label '63', Locked = true, MaxLength = 10;
        VariantCode64Tok: Label '64', Locked = true, MaxLength = 10;
        VariantCode65Tok: Label '65', Locked = true, MaxLength = 10;
        VariantCode66Tok: Label '66', Locked = true, MaxLength = 10;
        VariantCode67Tok: Label '67', Locked = true, MaxLength = 10;
        VariantCode68Tok: Label '68', Locked = true, MaxLength = 10;
        VariantCode69Tok: Label '69', Locked = true, MaxLength = 10;
        VariantCode70Tok: Label '70', Locked = true, MaxLength = 10;
        VariantCode71Tok: Label '71', Locked = true, MaxLength = 10;
        VariantCode72Tok: Label '72', Locked = true, MaxLength = 10;
        VariantCode73Tok: Label '73', Locked = true, MaxLength = 10;
        VariantCode74Tok: Label '74', Locked = true, MaxLength = 10;
        VariantCode75Tok: Label '75', Locked = true, MaxLength = 10;
        VariantCode76Tok: Label '76', Locked = true, MaxLength = 10;
        VariantCode77Tok: Label '77', Locked = true, MaxLength = 10;
        VariantCode78Tok: Label '78', Locked = true, MaxLength = 10;
        VariantCode79Tok: Label '79', Locked = true, MaxLength = 10;
        VariantCode80Tok: Label '80', Locked = true, MaxLength = 10;

        // ========================================
        // VARIANT CODES 81-100
        // ========================================
        VariantCode81Tok: Label '81', Locked = true, MaxLength = 10;
        VariantCode82Tok: Label '82', Locked = true, MaxLength = 10;
        VariantCode83Tok: Label '83', Locked = true, MaxLength = 10;
        VariantCode84Tok: Label '84', Locked = true, MaxLength = 10;
        VariantCode85Tok: Label '85', Locked = true, MaxLength = 10;
        VariantCode86Tok: Label '86', Locked = true, MaxLength = 10;
        VariantCode87Tok: Label '87', Locked = true, MaxLength = 10;
        VariantCode88Tok: Label '88', Locked = true, MaxLength = 10;
        VariantCode89Tok: Label '89', Locked = true, MaxLength = 10;
        VariantCode90Tok: Label '90', Locked = true, MaxLength = 10;
        VariantCode91Tok: Label '91', Locked = true, MaxLength = 10;
        VariantCode92Tok: Label '92', Locked = true, MaxLength = 10;
        VariantCode93Tok: Label '93', Locked = true, MaxLength = 10;
        VariantCode94Tok: Label '94', Locked = true, MaxLength = 10;
        VariantCode95Tok: Label '95', Locked = true, MaxLength = 10;
        VariantCode96Tok: Label '96', Locked = true, MaxLength = 10;
        VariantCode97Tok: Label '97', Locked = true, MaxLength = 10;
        VariantCode98Tok: Label '98', Locked = true, MaxLength = 10;
        VariantCode99Tok: Label '99', Locked = true, MaxLength = 10;
        VariantCode100Tok: Label '100', Locked = true, MaxLength = 10;

        // ========================================
        // VARIANT CODES 101-128
        // ========================================
        VariantCode101Tok: Label '101', Locked = true, MaxLength = 10;
        VariantCode102Tok: Label '102', Locked = true, MaxLength = 10;
        VariantCode103Tok: Label '103', Locked = true, MaxLength = 10;
        VariantCode104Tok: Label '104', Locked = true, MaxLength = 10;
        VariantCode105Tok: Label '105', Locked = true, MaxLength = 10;
        VariantCode106Tok: Label '106', Locked = true, MaxLength = 10;
        VariantCode107Tok: Label '107', Locked = true, MaxLength = 10;
        VariantCode108Tok: Label '108', Locked = true, MaxLength = 10;
        VariantCode109Tok: Label '109', Locked = true, MaxLength = 10;
        VariantCode110Tok: Label '110', Locked = true, MaxLength = 10;
        VariantCode111Tok: Label '111', Locked = true, MaxLength = 10;
        VariantCode112Tok: Label '112', Locked = true, MaxLength = 10;
        VariantCode113Tok: Label '113', Locked = true, MaxLength = 10;
        VariantCode114Tok: Label '114', Locked = true, MaxLength = 10;
        VariantCode115Tok: Label '115', Locked = true, MaxLength = 10;
        VariantCode116Tok: Label '116', Locked = true, MaxLength = 10;
        VariantCode117Tok: Label '117', Locked = true, MaxLength = 10;
        VariantCode118Tok: Label '118', Locked = true, MaxLength = 10;
        VariantCode119Tok: Label '119', Locked = true, MaxLength = 10;
        VariantCode120Tok: Label '120', Locked = true, MaxLength = 10;
        VariantCode121Tok: Label '121', Locked = true, MaxLength = 10;
        VariantCode122Tok: Label '122', Locked = true, MaxLength = 10;
        VariantCode123Tok: Label '123', Locked = true, MaxLength = 10;
        VariantCode124Tok: Label '124', Locked = true, MaxLength = 10;
        VariantCode125Tok: Label '125', Locked = true, MaxLength = 10;
        VariantCode126Tok: Label '126', Locked = true, MaxLength = 10;
        VariantCode127Tok: Label '127', Locked = true, MaxLength = 10;
        VariantCode128Tok: Label '128', Locked = true, MaxLength = 10;

    // ========================================
    // GETTERS: VARIANT CODES 1-20
    // ========================================
    procedure GetVariantCode1Tok(): Code[10]
    begin
        exit(VariantCode1Tok);
    end;

    procedure GetVariantCode2Tok(): Code[10]
    begin
        exit(VariantCode2Tok);
    end;

    procedure GetVariantCode3Tok(): Code[10]
    begin
        exit(VariantCode3Tok);
    end;

    procedure GetVariantCode4Tok(): Code[10]
    begin
        exit(VariantCode4Tok);
    end;

    procedure GetVariantCode5Tok(): Code[10]
    begin
        exit(VariantCode5Tok);
    end;

    procedure GetVariantCode6Tok(): Code[10]
    begin
        exit(VariantCode6Tok);
    end;

    procedure GetVariantCode7Tok(): Code[10]
    begin
        exit(VariantCode7Tok);
    end;

    procedure GetVariantCode8Tok(): Code[10]
    begin
        exit(VariantCode8Tok);
    end;

    procedure GetVariantCode9Tok(): Code[10]
    begin
        exit(VariantCode9Tok);
    end;

    procedure GetVariantCode10Tok(): Code[10]
    begin
        exit(VariantCode10Tok);
    end;

    procedure GetVariantCode11Tok(): Code[10]
    begin
        exit(VariantCode11Tok);
    end;

    procedure GetVariantCode12Tok(): Code[10]
    begin
        exit(VariantCode12Tok);
    end;

    procedure GetVariantCode13Tok(): Code[10]
    begin
        exit(VariantCode13Tok);
    end;

    procedure GetVariantCode14Tok(): Code[10]
    begin
        exit(VariantCode14Tok);
    end;

    procedure GetVariantCode15Tok(): Code[10]
    begin
        exit(VariantCode15Tok);
    end;

    procedure GetVariantCode16Tok(): Code[10]
    begin
        exit(VariantCode16Tok);
    end;

    procedure GetVariantCode17Tok(): Code[10]
    begin
        exit(VariantCode17Tok);
    end;

    procedure GetVariantCode18Tok(): Code[10]
    begin
        exit(VariantCode18Tok);
    end;

    procedure GetVariantCode19Tok(): Code[10]
    begin
        exit(VariantCode19Tok);
    end;

    procedure GetVariantCode20Tok(): Code[10]
    begin
        exit(VariantCode20Tok);
    end;

    // ========================================
    // GETTERS: VARIANT CODES 21-40
    // ========================================
    procedure GetVariantCode21Tok(): Code[10]
    begin
        exit(VariantCode21Tok);
    end;

    procedure GetVariantCode22Tok(): Code[10]
    begin
        exit(VariantCode22Tok);
    end;

    procedure GetVariantCode23Tok(): Code[10]
    begin
        exit(VariantCode23Tok);
    end;

    procedure GetVariantCode24Tok(): Code[10]
    begin
        exit(VariantCode24Tok);
    end;

    procedure GetVariantCode25Tok(): Code[10]
    begin
        exit(VariantCode25Tok);
    end;

    procedure GetVariantCode26Tok(): Code[10]
    begin
        exit(VariantCode26Tok);
    end;

    procedure GetVariantCode27Tok(): Code[10]
    begin
        exit(VariantCode27Tok);
    end;

    procedure GetVariantCode28Tok(): Code[10]
    begin
        exit(VariantCode28Tok);
    end;

    procedure GetVariantCode29Tok(): Code[10]
    begin
        exit(VariantCode29Tok);
    end;

    procedure GetVariantCode30Tok(): Code[10]
    begin
        exit(VariantCode30Tok);
    end;

    procedure GetVariantCode31Tok(): Code[10]
    begin
        exit(VariantCode31Tok);
    end;

    procedure GetVariantCode32Tok(): Code[10]
    begin
        exit(VariantCode32Tok);
    end;

    procedure GetVariantCode33Tok(): Code[10]
    begin
        exit(VariantCode33Tok);
    end;

    procedure GetVariantCode34Tok(): Code[10]
    begin
        exit(VariantCode34Tok);
    end;

    procedure GetVariantCode35Tok(): Code[10]
    begin
        exit(VariantCode35Tok);
    end;

    procedure GetVariantCode36Tok(): Code[10]
    begin
        exit(VariantCode36Tok);
    end;

    procedure GetVariantCode37Tok(): Code[10]
    begin
        exit(VariantCode37Tok);
    end;

    procedure GetVariantCode38Tok(): Code[10]
    begin
        exit(VariantCode38Tok);
    end;

    procedure GetVariantCode39Tok(): Code[10]
    begin
        exit(VariantCode39Tok);
    end;

    procedure GetVariantCode40Tok(): Code[10]
    begin
        exit(VariantCode40Tok);
    end;

    // ========================================
    // GETTERS: VARIANT CODES 41-60
    // ========================================
    procedure GetVariantCode41Tok(): Code[10]
    begin
        exit(VariantCode41Tok);
    end;

    procedure GetVariantCode42Tok(): Code[10]
    begin
        exit(VariantCode42Tok);
    end;

    procedure GetVariantCode43Tok(): Code[10]
    begin
        exit(VariantCode43Tok);
    end;

    procedure GetVariantCode44Tok(): Code[10]
    begin
        exit(VariantCode44Tok);
    end;

    procedure GetVariantCode45Tok(): Code[10]
    begin
        exit(VariantCode45Tok);
    end;

    procedure GetVariantCode46Tok(): Code[10]
    begin
        exit(VariantCode46Tok);
    end;

    procedure GetVariantCode47Tok(): Code[10]
    begin
        exit(VariantCode47Tok);
    end;

    procedure GetVariantCode48Tok(): Code[10]
    begin
        exit(VariantCode48Tok);
    end;

    procedure GetVariantCode49Tok(): Code[10]
    begin
        exit(VariantCode49Tok);
    end;

    procedure GetVariantCode50Tok(): Code[10]
    begin
        exit(VariantCode50Tok);
    end;

    procedure GetVariantCode51Tok(): Code[10]
    begin
        exit(VariantCode51Tok);
    end;

    procedure GetVariantCode52Tok(): Code[10]
    begin
        exit(VariantCode52Tok);
    end;

    procedure GetVariantCode53Tok(): Code[10]
    begin
        exit(VariantCode53Tok);
    end;

    procedure GetVariantCode54Tok(): Code[10]
    begin
        exit(VariantCode54Tok);
    end;

    procedure GetVariantCode55Tok(): Code[10]
    begin
        exit(VariantCode55Tok);
    end;

    procedure GetVariantCode56Tok(): Code[10]
    begin
        exit(VariantCode56Tok);
    end;

    procedure GetVariantCode57Tok(): Code[10]
    begin
        exit(VariantCode57Tok);
    end;

    procedure GetVariantCode58Tok(): Code[10]
    begin
        exit(VariantCode58Tok);
    end;

    procedure GetVariantCode59Tok(): Code[10]
    begin
        exit(VariantCode59Tok);
    end;

    procedure GetVariantCode60Tok(): Code[10]
    begin
        exit(VariantCode60Tok);
    end;

    // ========================================
    // GETTERS: VARIANT CODES 61-80
    // ========================================
    procedure GetVariantCode61Tok(): Code[10]
    begin
        exit(VariantCode61Tok);
    end;

    procedure GetVariantCode62Tok(): Code[10]
    begin
        exit(VariantCode62Tok);
    end;

    procedure GetVariantCode63Tok(): Code[10]
    begin
        exit(VariantCode63Tok);
    end;

    procedure GetVariantCode64Tok(): Code[10]
    begin
        exit(VariantCode64Tok);
    end;

    procedure GetVariantCode65Tok(): Code[10]
    begin
        exit(VariantCode65Tok);
    end;

    procedure GetVariantCode66Tok(): Code[10]
    begin
        exit(VariantCode66Tok);
    end;

    procedure GetVariantCode67Tok(): Code[10]
    begin
        exit(VariantCode67Tok);
    end;

    procedure GetVariantCode68Tok(): Code[10]
    begin
        exit(VariantCode68Tok);
    end;

    procedure GetVariantCode69Tok(): Code[10]
    begin
        exit(VariantCode69Tok);
    end;

    procedure GetVariantCode70Tok(): Code[10]
    begin
        exit(VariantCode70Tok);
    end;

    procedure GetVariantCode71Tok(): Code[10]
    begin
        exit(VariantCode71Tok);
    end;

    procedure GetVariantCode72Tok(): Code[10]
    begin
        exit(VariantCode72Tok);
    end;

    procedure GetVariantCode73Tok(): Code[10]
    begin
        exit(VariantCode73Tok);
    end;

    procedure GetVariantCode74Tok(): Code[10]
    begin
        exit(VariantCode74Tok);
    end;

    procedure GetVariantCode75Tok(): Code[10]
    begin
        exit(VariantCode75Tok);
    end;

    procedure GetVariantCode76Tok(): Code[10]
    begin
        exit(VariantCode76Tok);
    end;

    procedure GetVariantCode77Tok(): Code[10]
    begin
        exit(VariantCode77Tok);
    end;

    procedure GetVariantCode78Tok(): Code[10]
    begin
        exit(VariantCode78Tok);
    end;

    procedure GetVariantCode79Tok(): Code[10]
    begin
        exit(VariantCode79Tok);
    end;

    procedure GetVariantCode80Tok(): Code[10]
    begin
        exit(VariantCode80Tok);
    end;

    // ========================================
    // GETTERS: VARIANT CODES 81-100
    // ========================================
    procedure GetVariantCode81Tok(): Code[10]
    begin
        exit(VariantCode81Tok);
    end;

    procedure GetVariantCode82Tok(): Code[10]
    begin
        exit(VariantCode82Tok);
    end;

    procedure GetVariantCode83Tok(): Code[10]
    begin
        exit(VariantCode83Tok);
    end;

    procedure GetVariantCode84Tok(): Code[10]
    begin
        exit(VariantCode84Tok);
    end;

    procedure GetVariantCode85Tok(): Code[10]
    begin
        exit(VariantCode85Tok);
    end;

    procedure GetVariantCode86Tok(): Code[10]
    begin
        exit(VariantCode86Tok);
    end;

    procedure GetVariantCode87Tok(): Code[10]
    begin
        exit(VariantCode87Tok);
    end;

    procedure GetVariantCode88Tok(): Code[10]
    begin
        exit(VariantCode88Tok);
    end;

    procedure GetVariantCode89Tok(): Code[10]
    begin
        exit(VariantCode89Tok);
    end;

    procedure GetVariantCode90Tok(): Code[10]
    begin
        exit(VariantCode90Tok);
    end;

    procedure GetVariantCode91Tok(): Code[10]
    begin
        exit(VariantCode91Tok);
    end;

    procedure GetVariantCode92Tok(): Code[10]
    begin
        exit(VariantCode92Tok);
    end;

    procedure GetVariantCode93Tok(): Code[10]
    begin
        exit(VariantCode93Tok);
    end;

    procedure GetVariantCode94Tok(): Code[10]
    begin
        exit(VariantCode94Tok);
    end;

    procedure GetVariantCode95Tok(): Code[10]
    begin
        exit(VariantCode95Tok);
    end;

    procedure GetVariantCode96Tok(): Code[10]
    begin
        exit(VariantCode96Tok);
    end;

    procedure GetVariantCode97Tok(): Code[10]
    begin
        exit(VariantCode97Tok);
    end;

    procedure GetVariantCode98Tok(): Code[10]
    begin
        exit(VariantCode98Tok);
    end;

    procedure GetVariantCode99Tok(): Code[10]
    begin
        exit(VariantCode99Tok);
    end;

    procedure GetVariantCode100Tok(): Code[10]
    begin
        exit(VariantCode100Tok);
    end;

    // ========================================
    // GETTERS: VARIANT CODES 101-128
    // ========================================
    procedure GetVariantCode101Tok(): Code[10]
    begin
        exit(VariantCode101Tok);
    end;

    procedure GetVariantCode102Tok(): Code[10]
    begin
        exit(VariantCode102Tok);
    end;

    procedure GetVariantCode103Tok(): Code[10]
    begin
        exit(VariantCode103Tok);
    end;

    procedure GetVariantCode104Tok(): Code[10]
    begin
        exit(VariantCode104Tok);
    end;

    procedure GetVariantCode105Tok(): Code[10]
    begin
        exit(VariantCode105Tok);
    end;

    procedure GetVariantCode106Tok(): Code[10]
    begin
        exit(VariantCode106Tok);
    end;

    procedure GetVariantCode107Tok(): Code[10]
    begin
        exit(VariantCode107Tok);
    end;

    procedure GetVariantCode108Tok(): Code[10]
    begin
        exit(VariantCode108Tok);
    end;

    procedure GetVariantCode109Tok(): Code[10]
    begin
        exit(VariantCode109Tok);
    end;

    procedure GetVariantCode110Tok(): Code[10]
    begin
        exit(VariantCode110Tok);
    end;

    procedure GetVariantCode111Tok(): Code[10]
    begin
        exit(VariantCode111Tok);
    end;

    procedure GetVariantCode112Tok(): Code[10]
    begin
        exit(VariantCode112Tok);
    end;

    procedure GetVariantCode113Tok(): Code[10]
    begin
        exit(VariantCode113Tok);
    end;

    procedure GetVariantCode114Tok(): Code[10]
    begin
        exit(VariantCode114Tok);
    end;

    procedure GetVariantCode115Tok(): Code[10]
    begin
        exit(VariantCode115Tok);
    end;

    procedure GetVariantCode116Tok(): Code[10]
    begin
        exit(VariantCode116Tok);
    end;

    procedure GetVariantCode117Tok(): Code[10]
    begin
        exit(VariantCode117Tok);
    end;

    procedure GetVariantCode118Tok(): Code[10]
    begin
        exit(VariantCode118Tok);
    end;

    procedure GetVariantCode119Tok(): Code[10]
    begin
        exit(VariantCode119Tok);
    end;

    procedure GetVariantCode120Tok(): Code[10]
    begin
        exit(VariantCode120Tok);
    end;

    procedure GetVariantCode121Tok(): Code[10]
    begin
        exit(VariantCode121Tok);
    end;

    procedure GetVariantCode122Tok(): Code[10]
    begin
        exit(VariantCode122Tok);
    end;

    procedure GetVariantCode123Tok(): Code[10]
    begin
        exit(VariantCode123Tok);
    end;

    procedure GetVariantCode124Tok(): Code[10]
    begin
        exit(VariantCode124Tok);
    end;

    procedure GetVariantCode125Tok(): Code[10]
    begin
        exit(VariantCode125Tok);
    end;

    procedure GetVariantCode126Tok(): Code[10]
    begin
        exit(VariantCode126Tok);
    end;

    procedure GetVariantCode127Tok(): Code[10]
    begin
        exit(VariantCode127Tok);
    end;

    procedure GetVariantCode128Tok(): Code[10]
    begin
        exit(VariantCode128Tok);
    end;
}
