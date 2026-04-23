page 5581082 "BET FN Whse. Receipt Package"
{
    Caption = 'Whse. Receipt Package';
    PageType = Card;
    SourceTable = "BET FN Whse. Receipt P. Header";
    InsertAllowed = false;
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "BET FN Whse. Receipt P. Header" = r,
                      tabledata "User Setup" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;

                field("No."; Rec."No.")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    Importance = Additional;
                }
                field("Package Preacquisition No."; Rec."Package Preacquisition No.")
                {
                }
                field("Created From"; Rec."Created From")
                {
                    Importance = Additional;
                }
                field("Created Date"; Rec."Created Date")
                {
                    Importance = Additional;
                }
                field("Created Time"; Rec."Created Time")
                {
                    Importance = Additional;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                }
            }

            group(Information)
            {
                Caption = 'Information';

                field(Lenght; Rec.Lenght)
                {
                }
                field(Width; Rec.Width)
                {
                }
                field(Height; Rec.Height)
                {
                }
                field("Net Weight"; Rec."Net Weight")
                {
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                }
                field("Shipping Label printed"; Rec."Shipping Label printed")
                {
                    Editable = false;
                }
                field("Allow Overship"; Rec."Allow Overship")
                {
                }
            }

            part(Subpage; "BET FN Whse. Rcpt. P. Subpage")
            {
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
        UserSetup.Get(UserId());
        if UserSetup."BET FN Vendor No." <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetRange("Vendor No.", UserSetup."BET FN Vendor No.");
            Rec.FilterGroup(0);
        end;
    end;
}
