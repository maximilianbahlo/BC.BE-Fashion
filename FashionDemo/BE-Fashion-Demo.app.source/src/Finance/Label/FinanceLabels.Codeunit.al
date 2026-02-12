namespace BeTerna.Fashion.Demo.Finance;

using Microsoft.Finance.Currency;

codeunit 5240918 "Finance Labels"
{
    Access = Internal;
    Permissions =
        tabledata "Currency Exchange Rate" = R;

    var
        // Currency Codes
        CurrencyCodeUSDLbl: Label 'USD', Locked = true;
        CurrencyCodeEURLbl: Label 'EUR', Locked = true;
        CurrencyCodeCHFLbl: Label 'CHF', Locked = true;

        #region Finance Posting
        GLAccountNo3982Tok: Label '3982', Locked = true;
        GLAccountNo3985Tok: Label '3985', Locked = true;
        GLAccountNo3960Tok: Label '3960', Locked = true;
        GLAccountFinishedGoodsLbl: Label 'Finished goods';
        GLAccountFinishedGoodsInterimLbl: Label 'Finished goods (Interim)';
        GLAccountInventoryChangesLbl: Label 'Inventory changes';
    #endregion

    // Currency Exchange Rate
    procedure GetCurrencyCodeUSDLbl(): Code[10]
    begin
        exit(CurrencyCodeUSDLbl);
    end;

    procedure GetCurrencyCodeEURLbl(): Code[10]
    begin
        exit(CurrencyCodeEURLbl);
    end;

    procedure GetCurrencyCodeCHFLbl(): Code[10]
    begin
        exit(CurrencyCodeCHFLbl);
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