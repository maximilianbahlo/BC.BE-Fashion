tableextension 5079229 "BET FN EDI Vendor Ext." extends Vendor
{
    fields
    {
        field(5079446; "BET FN No Of Vendor GLN"; Integer)
        {

            CalcFormula = count("BET FN GLN Participants" where("SourceType" = const(Vendor),
                                                          "Source No." = field("No.")));
            Caption = 'No. of Vendor GLN';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Vendor GLN.';
        }

        field(5407700; "BET FN EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
    }
}