tableextension 5079200 "BET FN Ship. Label Setup Ext." extends "BET SAL Shipping Label Setup"
{
    fields
    {
        field(5079200; "BET FN Label Att. Type Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "BET FN Attachment Type".Code;
            Caption = 'BET FN Label Att. Type Code';
        }

        field(5079201; "BET FN Ret. L. Att. Type Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "BET FN Attachment Type".Code;
            Caption = 'BET FN Ret. L. Att. Type Code';
        }

        field(5079202; "BET FN Exp. D. Att. Type Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "BET FN Attachment Type".Code;
            Caption = 'BET FN Exp. D. Att. Type Code';
        }
    }
}