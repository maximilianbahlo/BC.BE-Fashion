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
            }
            field("BET FN Photo Camera Path"; Rec."BET FN Photo Camera Path")
            {
                ApplicationArea = All;
            }
            field("BET FN Finish Advice"; Rec."BET FN Finish Advice")
            {
                ApplicationArea = All;
            }
            field("BET FN Start Item Correction"; Rec."BET FN Start Item Correction")
            {
                ApplicationArea = All;
                Visible = LegacyItemCorrectionVisible;
            }
            field("BET FN Allowance Post Log Cor"; Rec."BET FN Allowance Post Log Cor")
            {
                ApplicationArea = All;
            }
            field("BET FN Default Printer Name"; Rec."BET FN Default Printer Name")
            {
                ApplicationArea = All;
            }
            #region [package-preacquisition]
            field("BET FN Vendor No."; Rec."BET FN Vendor No.")
            {
                ApplicationArea = All;
            }
            #endregion [package-preacquisition]
        }
    }

    trigger OnOpenPage()
    var
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
    begin
        LegacyItemCorrectionVisible := not BETFNFeatureKeyMig.IsItemCorrectionEnabled();
    end;

    var
        LegacyItemCorrectionVisible: Boolean;
}
