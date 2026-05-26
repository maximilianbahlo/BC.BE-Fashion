namespace BeTerna.Fashion.Demo.Finance;

using Microsoft.Finance.Currency;

codeunit 5240918 "Finance Labels"
{
    Access = Internal;

    var
        // Currency Codes
        CurrencyCodeUSDTok: Label 'USD', Locked = true, MaxLength = 10;
        CurrencyCodeEURTok: Label 'EUR', Locked = true, MaxLength = 10;
        CurrencyCodeCHFTok: Label 'CHF', Locked = true, MaxLength = 10;

        #region Finance Posting
        GLAccountNo3982Tok: Label '3982', Locked = true, MaxLength = 20;
        GLAccountNo3985Tok: Label '3985', Locked = true, MaxLength = 20;
        GLAccountNo3960Tok: Label '3960', Locked = true, MaxLength = 20;
        GLAccountFinishedGoodsLbl: Label 'Finished goods', MaxLength = 100;
        GLAccountFinishedGoodsInterimLbl: Label 'Finished goods (Interim)', MaxLength = 100;
        GLAccountInventoryChangesLbl: Label 'Inventory changes', MaxLength = 100;
    #endregion

    // Currency Exchange Rate
    procedure GetCurrencyCodeUSDLbl(): Code[10]
    begin
        exit(CurrencyCodeUSDTok);
    end;

    procedure GetCurrencyCodeEURLbl(): Code[10]
    begin
        exit(CurrencyCodeEURTok);
    end;

    procedure GetCurrencyCodeCHFLbl(): Code[10]
    begin
        exit(CurrencyCodeCHFTok);
    end;


    #region Finance Posting
    procedure GetGLAccountNo3982Tok(): Code[20]
    begin
        exit(GLAccountNo3982Tok);
    end;

    procedure GetGLAccountNo3985Tok(): Code[20]
    begin
        exit(GLAccountNo3985Tok);
    end;

    procedure GetGLAccountNo3960Tok(): Code[20]
    begin
        exit(GLAccountNo3960Tok);
    end;

    procedure GetGLAccountFinishedGoodsLbl(): Text[100]
    begin
        exit(GLAccountFinishedGoodsLbl);
    end;

    procedure GetGLAccountFinishedGoodsInterimLbl(): Text[100]
    begin
        exit(GLAccountFinishedGoodsInterimLbl);
    end;

    procedure GetGLAccountInventoryChangesLbl(): Text[100]
    begin
        exit(GLAccountInventoryChangesLbl);
    end;
    #endregion
}