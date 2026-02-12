tableextension 5079239 "BET FN EDI Ship To Addr Ext" extends "Ship-to Address"
{
    fields
    {
        field(5079441; "BET FN No Of GLN"; Integer)
        {

            CalcFormula = count("BET FN GLN Participants" where("SourceType" = const("Ship-to Address"),
                                                          "Source No." = field("Customer No."),
                                                          "Source No. 2" = field(Code)));
            Caption = 'No. of GLN';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of GLN.';
        }
    }
}