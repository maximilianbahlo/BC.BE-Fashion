namespace BeTerna.Fashion.Demo.Finance;

using Microsoft.Finance.Currency;
using Microsoft.Finance.GeneralLedger.Account;

permissionset 5594402 "Fashion Finance Demo"
{
    Access = Internal;
    Caption = 'Fashion Finance Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion Finance Impl" = x,
        codeunit "Create Curr. Exch. Rate" = x,
        codeunit "Create GL Accounts" = x,
        codeunit "Finance Labels" = x,
        tabledata "Currency Exchange Rate" = rimd,
        tabledata "G/L Account" = RI;
}
