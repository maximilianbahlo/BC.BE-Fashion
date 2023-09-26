page 5581082 "BET FN Whse. Receipt Package"
{
    Caption = 'Whse. Receipt Package';
    PageType = Card;
    SourceTable = "BET FN Whse. Receipt P. Header";
    InsertAllowed = false;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the document.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of the vendor that created the packages.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the vendor that created the packages.';
                    Importance = Additional;
                }
                field("Package Preacquisition No."; Rec."Package Preacquisition No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the package preacquisition document from which the package was created.';
                }
                field("Created From"; Rec."Created From")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which user created the package.';
                    Importance = Additional;
                }
                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the package was created.';
                    Importance = Additional;
                }
                field("Created Time"; Rec."Created Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time the package was created.';
                    Importance = Additional;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity of items in the package.';
                }
            }

            group(Information)
            {
                Caption = 'Information';

                field(Lenght; Rec.Lenght)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the length in cm of the package.';
                }
                field(Width; Rec.Width)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the width in cm of the package.';
                }
                field(Height; Rec.Height)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the height in cm of the package.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the net weight in kg of the package.';
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the gross weight in kg of the package.';
                }
                field("Shipping Label printed"; Rec."Shipping Label printed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies that a shipping label has already been printed for the package.';
                    Editable = false;
                }
                field("Allow Overship"; Rec."Allow Overship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies that the package can overship the purchase order.';
                }
            }

            part(Subpage; "BET FN Whse. Rcpt. P. Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
                Editable = false;
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(PackageLabel)
            {
                Caption = 'Whse. Receipt Package Label';
                ToolTip = 'Prints the Label for the Warehouse Receipt Package.';
                ApplicationArea = All;
                Image = PrintCover;
                trigger OnAction()
                var
                    BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
                    BETFNPackagePreMgt: Codeunit "BET FN Package Pre. Mgt.";
                begin
                    BETFNWhseReceiptPHeader.Reset();
                    BETFNWhseReceiptPHeader.Get(Rec."No.");
                    BETFNWhseReceiptPHeader.SetRecFilter();
                    BETFNPackagePreMgt.PrintWhseRcptPackageLabel(BETFNWhseReceiptPHeader, true);
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        if UserSetup."BET FN Vendor No." <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetRange("Vendor No.", UserSetup."BET FN Vendor No.");
            Rec.FilterGroup(0);
        end;
    end;
}
