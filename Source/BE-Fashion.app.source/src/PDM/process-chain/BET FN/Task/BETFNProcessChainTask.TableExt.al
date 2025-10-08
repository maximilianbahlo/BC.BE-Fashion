namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Task;

tableextension 5079224 "BET FN Process Chain Task" extends "Process Chain Task"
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
