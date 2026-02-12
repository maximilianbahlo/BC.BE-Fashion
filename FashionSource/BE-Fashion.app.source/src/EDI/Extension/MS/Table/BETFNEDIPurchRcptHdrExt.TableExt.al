tableextension 5079237 "BET FN EDI Purch Rcpt Hdr Ext" extends "Purch. Rcpt. Header"
{
    fields
    {
        field(5079445; "BET FN EDI Order No Vendor"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Order No. Vendor';
        }
        field(5079446; "BET FN EDI Number Order Vfyn"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Number Order Verification';
        }
    }
}
