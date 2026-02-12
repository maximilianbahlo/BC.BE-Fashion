/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232685 "BET FN User Setup Ext" extends "User Setup"
{
    // [fashion-documents],MDE,MDM
    // 

    fields
    {
        field(5079202; "BET FN Photo Camera Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Photo Camera Path';
            ToolTip = 'Specifies the Photo Camera Path.';
            AllowInCustomizations = AsReadOnly;
        }
        #region [advice]
        field(5079203; "BET FN Finish Advice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finish Advice';
            ToolTip = 'Specifies if the finishing of advices is allowed.';
            AllowInCustomizations = AsReadOnly;
        }
        #endregion [advice]
        #region [item-correction]
        field(5079204; "BET FN Start Item Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Item Correction';
            ToolTip = 'Specifies if starting an Item Correction is allowed.';
            AllowInCustomizations = AsReadOnly;
        }
        #endregion [item-correction]
        #region [fashion-documents]
        field(5079205; "BET FN Hide Fashion Documents"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Hide External Documents';
            ToolTip = 'Specifies if External Documents are hidden.';
            AllowInCustomizations = AsReadOnly;
        }
        #endregion [fashion-documents]
        field(5079206; "BET FN Whse Pos Neg Adj all"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Pos.  Neg. Adj. allowed';
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
            AllowInCustomizations = AsReadOnly;
        }
        field(5079207; "BET FN Default Printer Name"; Text[250])
        {
            Caption = 'Default Printer Name';
            DataClassification = CustomerContent;
            TableRelation = Printer;
            ToolTip = 'Specifies the default printer name for that user.';
            AllowInCustomizations = AsReadOnly;
        }
        field(5407621; "BET FN Allowance Post Log Cor"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Post Log. Correction';
            ToolTip = 'Specifies if the posting of Logistic Corrections is allowed.';
            AllowInCustomizations = AsReadOnly;
        }
        #region [package-preacquisition]
        field(5079200; "BET FN Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the vendor no. of the user in the supplier portal.';
            AllowInCustomizations = AsReadOnly;
        }
        #endregion [package-preacquisition]
    }
}
