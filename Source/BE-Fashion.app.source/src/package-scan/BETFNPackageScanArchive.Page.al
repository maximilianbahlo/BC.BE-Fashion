/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
page 5232669 "BET FN Package Scan Archive"
{
    Caption = 'Package Scan Archive';
    PageType = Card;
    SourceTable = "BET FN Package Scan Hdr Arch";
    Editable = false;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    ApplicationArea = All;
                }
                field("No. Series"; Rec."No. Series")
                {
                    ToolTip = 'Specifies the No. Series.';
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                    ApplicationArea = All;
                }
            }
            part(Packages; "BET FN Package Scan Sub Arch")
            {
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Document No." = field("No."), "Document Type" = field("Document Type");
            }
            group("Internal Information")
            {
                Caption = 'Internal Information';

                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the Created Date.';
                    ApplicationArea = All;
                }
                field("Created Time"; Rec."Created Time")
                {
                    ToolTip = 'Specifies the Created Time.';
                    ApplicationArea = All;
                }
                field("Created by user"; Rec."Created by user")
                {
                    ToolTip = 'Specifies the Created by user.';
                    ApplicationArea = All;
                }
                field("Archived at Date"; Rec."Archived at Date")
                {
                    ToolTip = 'Specifies the Archived at Date.';
                    ApplicationArea = All;
                }
                field("Archived at Time"; Rec."Archived at Time")
                {
                    ToolTip = 'Specifies the Archived at Time.';
                    ApplicationArea = All;
                }
                field("Archived by user"; Rec."Archived by user")
                {
                    ToolTip = 'Specifies the Archived by user.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(PrintClaimDocument)
            {
                ApplicationArea = All;
                Caption = 'Print Claim confirmation';
                Image = PrintAcknowledgement;
                ToolTip = 'Print the Claim confirmation document including the package contents to be signed by the consignee.';
                Visible = (Rec."Document Type" = Rec."Document Type"::Claim);

                trigger OnAction()
                var
                    BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
                begin
                    BETFNPackageScanMgt.PrintClaimDocumentForPackageScanArchive(Rec, true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(PrintClaimDocument_Promoted; PrintClaimDocument)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Packages.Page.SetVisibility(Rec."Document Type");
    end;
}
