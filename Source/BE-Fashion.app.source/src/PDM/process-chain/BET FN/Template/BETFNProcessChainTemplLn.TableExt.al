namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Template;

tableextension 5079225 "BET FN Process Chain Templ Ln" extends "Process Chain Templ Ln"
{
    fields
    {
        field(5079200; "BET FN Sample Type"; Code[10])
        {
            Caption = 'Sample Type';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            TableRelation = if ("Receiver Type" = const("Vendor Purchase Order")) "BET FN Sample Type" where("Sample Order Type" = const(Purchase))
            else
            if ("Receiver Type" = const("Customer Sales Order")) "BET FN Sample Type" where("Sample Order Type" = const(Sale));
            ToolTip = 'Specifies the Sample Type.';
        }
    }
}
