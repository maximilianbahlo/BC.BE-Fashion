tableextension 5079231 "BET FN EDI Location Ext" extends Location
{
    fields
    {
        field(5079401; "BET FN No Of GLN"; Integer)
        {

            CalcFormula = count("BET FN GLN Participants" where("SourceType" = filter(Location),
                                                          "Source No." = field(Code)));
            Caption = 'No. of GLNs';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Number of attached GLN.';
        }
    }
}
