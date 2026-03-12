tableextension 5079223 "BET FN Process Chain Ln" extends "Process Chain Ln"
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
            trigger OnValidate()
            begin
                if ("BET FN Sample Type" <> '') and (Quantity = 0) then
                    Validate(Quantity, 1);
            end;
        }
    }


}
