/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079221 "User Setup Ext" extends "User Setup"
{
    layout
    {
        addafter("User ID")
        {
            field("E-Mail"; "E-Mail")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the E-Mail.';
            }
        }

        addafter("Allow Posting To")
        {
            field("Unlimited Purchase Approval"; "Unlimited Purchase Approval")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies that the user on this line is allowed to approve purchase records with no maximum amount. If you select this check box, then you cannot fill the Purchase Amount Approval Limit field.';
            }
        }

        addafter("Time Sheet Admin.")
        {
            field("Hide Fashion Documents"; "Hide Fashion Documents")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Fashion Documents are hidden.';
            }
            field("Photo Camera Path"; "Photo Camera Path")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Photo Camera Path.';
            }
            field("Finish Advice"; "Finish Advice")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the finishing of advices is allowed.';
            }
            field("Start Item Correction"; "Start Item Correction")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if starting an Item Correction is allowed.';
            }
            field("Use Master Data Setup"; "Use Master Data Setup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the use of the Master Data Setup is allowed.';
            }
            field("Whse. Pos. & Neg. Adj. allowed"; "Whse. Pos. & Neg. Adj. allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if warehouse posting and negative adjustjments are allowed.';
            }
            field("Allow Post Log. Correction"; "Allow Post Log. Correction")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the posting of Logistic Corrections is allowed.';
            }
            field("Payment Release allowed"; "Payment Release allowed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the release of payments is allowed.';
            }
        }
    }
}
