tableextension 5079232 "BET FN EDI Coll Inv Lt Lb Ext" extends "BET FN Collective Inv Lt Ln"
{
    fields
    {
        field(100; "EDI Export Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Export Entry No.';
            TableRelation = "BET FN EDI Export Handler"."Entry No.";
            ToolTip = 'Specifies the EDI Export Entry No.';
        }
    }
}