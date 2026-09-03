/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5594100 "BET FN Return Reason Ext" extends "Return Reason"
{
    fields
    {
        field(5594100; "BET FN ReturnType"; Enum "BET FN Return Type")
        {
            Caption = 'Return Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this return reason applies to Returns, Complaints, or both (blank).';
            AllowInCustomizations = AsReadOnly;
        }
    }
}
