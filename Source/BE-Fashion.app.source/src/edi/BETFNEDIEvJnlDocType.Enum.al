enum 5079270 "BET FN EDI Ev. Jnl. Doc. Type"
{
    Caption = 'EDI Event Journal Document Type';
    Extensible = true;
    // Original option
    // OptionMembers = " ","IN PRICAT","IN ORDERS","IN ORDRSP","IN DESADV","IN SLSRPT","IN INVRPT","OUT PRICAT","OUT ORDERS","OUT ORDRSP","OUT DESADV","OUT SLSRPT","OUT INVRPT","IN INVOIC","OUT INVOIC","IN REM ADV","OUT REC ADV";

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "IN PRICAT")
    {
        Caption = 'IN PRICAT';
    }
    value(2; "IN ORDERS")
    {
        Caption = 'IN ORDERS';
    }
    value(3; "IN ORDRSP")
    {
        Caption = 'IN ORDRSP';
    }
    value(4; "IN DESADV")
    {
        Caption = 'IN DESADV';
    }
    value(5; "IN SLSRPT")
    {
        Caption = 'IN SLSRPT';
    }
    value(6; "IN INVRPT")
    {
        Caption = 'IN INVRPT';
    }
    value(7; "OUT PRICAT")
    {
        Caption = 'OUT PRICAT';
    }
    value(8; "OUT ORDERS")
    {
        Caption = 'OUT ORDERS';
    }
    value(9; "OUT ORDRSP")
    {
        Caption = 'OUT ORDRSP';
    }
    value(10; "OUT DESADV")
    {
        Caption = 'OUT DESADV';
    }
    value(11; "OUT SLSRPT")
    {
        Caption = 'OUT SLSRPT';
    }
    value(12; "OUT INVRPT")
    {
        Caption = 'OUT INVRPT';
    }
    value(13; "IN INVOIC")
    {
        Caption = 'IN INVOIC';
    }
    value(14; "OUT INVOIC")
    {
        Caption = 'OUT INVOIC';
    }
    value(15; "IN REM ADV")
    {
        Caption = 'IN REMADV';
    }
    value(16; "OUT REC ADV")
    {
        Caption = 'OUT RECADV';
    }
}