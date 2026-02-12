tableextension 5079241 "BET FN EDI Wrhs Rcpt Ln Ext" extends "Warehouse Receipt Line"
{
    fields
    {
        field(5407701; "BET FN IN DESADV Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN DESADV Qty.';
            DecimalPlaces = 0 : 5;
        }
        field(5407702; "BET FN Diff Qty IN DESADV"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference Qty. IN DESADV';
            DecimalPlaces = 0 : 5;
        }
    }
}