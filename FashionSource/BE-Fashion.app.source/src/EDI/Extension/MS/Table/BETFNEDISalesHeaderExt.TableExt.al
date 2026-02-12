tableextension 5079238 "BET FN EDI Sales Header Ext" extends "Sales Header"
{
    fields
    {
        field(5079442; "BET FN PRICAT Catalog"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'PRICAT Catalog';
            ToolTip = 'Specifies if this sales quote is used as an PRICAT Catalog.';
        }
    }
}