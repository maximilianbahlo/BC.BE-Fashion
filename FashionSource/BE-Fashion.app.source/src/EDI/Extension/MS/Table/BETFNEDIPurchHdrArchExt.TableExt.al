tableextension 5079233 "BET FN EDI PurchHdrArch Ext" extends "Purchase Header Archive"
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