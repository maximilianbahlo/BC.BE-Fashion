/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079221 "BET FN User Setup Ext" extends "User Setup"
{
    layout
    {
        addafter("User ID")
        {
            field("BET FN E-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the E-Mail.';
            }
        }

        addafter("Allow Posting To")
        {
            field("BET FN Unlimited Purchase Approval"; Rec."Unlimited Purchase Approval")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies that the user on this line is allowed to approve purchase records with no maximum amount. If you select this check box, then you cannot fill the Purchase Amount Approval Limit field.';
            }
        }

        addafter("Time Sheet Admin.")
        {
            field("BET FN Hide Fashion Documents"; Rec."BET FN Hide Fashion Documents")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if External Documents are hidden.';
            }
            field("BET FN Photo Camera Path"; Rec."BET FN Photo Camera Path")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Photo Camera Path.';
            }
            field("BET FN Finish Advice"; Rec."BET FN Finish Advice")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the finishing of advices is allowed.';
            }
            field("BET FN Start Item Correction"; Rec."BET FN Start Item Correction")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if starting an Item Correction is allowed.';
            }
            field("BET FN Whse. Pos. & Neg. Adj. allowed"; Rec."BET FN Whse Pos Neg Adj all")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if warehouse posting and negative adjustjments are allowed.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
                ObsoleteTag = '21.1';
            }
            field("BET FN Allowance Post Log Cor"; Rec."BET FN Allowance Post Log Cor")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the posting of Logistic Corrections is allowed.';
            }
            field("BET FN Default Printer Name"; Rec."BET FN Default Printer Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the default printer name for that user.';
            }
            #region [package-preacquisition]
            field("BET FN Vendor No."; Rec."BET FN Vendor No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the vendor no. of the user in the supplier portal.';
            }
            #endregion [package-preacquisition]
        }
    }
}
