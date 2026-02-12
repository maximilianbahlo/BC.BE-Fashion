tableextension 5079242 "BET FN EDI Vendor Colour Ext" extends "BET FN Vendor Colour"
{
    fields
    {
        field(5407701; "PRICAT Colour and Description"; Text[70])
        {
            Caption = 'PRICAT Colour and Description';
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteReason = 'This field is no longer needed as the information is available in "Vendor Colour Description 2".';
            ObsoleteTag = '26.3';
        }
    }
}