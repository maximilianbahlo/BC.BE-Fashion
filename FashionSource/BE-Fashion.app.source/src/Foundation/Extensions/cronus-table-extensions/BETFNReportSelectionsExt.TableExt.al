/// <summary>
/// [cronus-table-extensions]
/// Modules: [email]
/// </summary>
tableextension 5079211 "BET FN Report Selections Ext" extends "Report Selections"
{
    fields
    {
        #region [email]
        field(5079200; "BET FN Email Attachment Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Email Attachment Type';
            TableRelation = "BET FN Fashion Doc Typ Assgd"."Attachment Type" where("Source Table" = const(5079422));
            ToolTip = 'Specifies the Email Attachment Type.';
        }
        #endregion [email]
    }
}
