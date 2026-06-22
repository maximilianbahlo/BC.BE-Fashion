namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using Microsoft.Purchases.Vendor;

tableextension 5618863 "T23 Vendor Ext" extends Vendor
{
    fields
    {
        field(5618862; "BET FN Distribution Direction"; Enum "Distribution Direction")
        {
            Caption = 'Distribution Direction';
            ToolTip = 'Specifies the distribution direction.';
            DataClassification = CustomerContent;
        }
    }
}