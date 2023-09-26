page 5581076 "BET FN Supplier Activities"
{
    Caption = 'Supplier Activities';
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "BET FN Supplier Portal Cue";

    layout
    {
        area(Content)
        {
            cuegroup(Packages)
            {
                Caption = 'Packages';

                field("Open Package Preacquisitions"; Rec."Open Package Preacquisitions")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Package Preacquisitions";
                    ToolTip = 'Opens a list of all your not finished package acquisitions.';
                }

                field("Open Whse. Rcpt. Freight Lists"; Rec."Open Whse. Rcpt. Freight Lists")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Whse. Rcpt. Fr. Lists";
                    ToolTip = 'Opens a list of all your warehouse receipt freight lists in open status.';
                }

                field("Released Whse. Rcpt. Freight Lists"; Rec."Released Whse. Rcpt. Fr. Lists")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Whse. Rcpt. Fr. Lists";
                    ToolTip = 'Opens a list of all your warehouse receipt freight lists in released status.';
                }

                field("Open Whse. Receipt Packages"; Rec."Open Whse. Receipt Packages")
                {
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Whse. Receipt Packages";
                    ToolTip = 'Opens a list of all your warehouse receipt packages that are not related to a freight list.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewPackagePreacquisition)
            {
                ApplicationArea = All;
                Caption = 'New Package Preacquisition';
                ToolTip = 'Opens a new Package Preacquisition document.';
                Image = ItemAvailability;
                RunObject = page "BET FN Package Preacquisition";
                RunPageMode = Create;
            }

            action(WhseRcptFreightList)
            {
                ApplicationArea = All;
                Caption = 'New Whse. Rcpt. Freight List';
                ToolTip = 'Opens a new Warehouse Receipt Freight List document.';
                Image = ItemLines;
                RunObject = page "BET FN Whse. Rcpt. Fr. List";
                RunPageMode = Create;
            }
        }
    }

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        Vendor: Record Vendor;
    begin
        if not Rec.Get() then
            Rec.Insert();

        if UserSetup.Get(UserId) and (UserSetup."BET FN Vendor No." <> '') then begin
            Rec.SetFilter("Vendor No. Filter", UserSetup."BET FN Vendor No.");

            // To set a global filter on the current vendor no.
            Vendor.Reset();
            Vendor.FilterGroup(1);
            Vendor.SetFilter("No.", UserSetup."BET FN Vendor No.");
            Vendor.FilterGroup(0);
        end;
    end;
}