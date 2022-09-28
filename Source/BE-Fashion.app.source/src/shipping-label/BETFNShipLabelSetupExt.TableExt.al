tableextension 5079200 "BET FN Ship Label Setup Ext" extends "BET SAL Shipping Label Setup"
{
    fields
    {
        field(5079200; "BET FN Label Att. Type Code"; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = "BET FN Attachment Type".Code;
            Caption = 'Label Attachment Type Code';
        }

        field(5079201; "BET FN Ret. L. Att. Type Code"; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = "BET FN Attachment Type".Code;
            Caption = 'Return Label Attachment Type Code';
        }

        field(5079202; "BET FN Exp. D. Att. Type Code"; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = "BET FN Attachment Type".Code;
            Caption = 'Export Document Attachment Type Code';
        }
    }
}