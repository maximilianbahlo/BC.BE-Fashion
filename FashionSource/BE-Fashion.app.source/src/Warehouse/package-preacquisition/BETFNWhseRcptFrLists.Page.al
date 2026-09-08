page 5581079 "BET FN Whse. Rcpt. Fr. Lists"
{
    AccessByPermission = tabledata "BET FN Package Preacqu. Header" = r;
    ApplicationArea = All;
    Caption = 'Warehouse Receipt Freight Lists';
    PageType = List;
    SourceTable = "BET FN Whse. Rcpt. Freight H.";
    UsageCategory = Lists;
    CardPageId = "BET FN Whse. Rcpt. Fr. List";
    Editable = false;
    Extensible = true;
    Permissions = tabledata "User Setup" = r;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }

                field("Vendor No."; Rec."Vendor No.")
                {
                }

                field("Vendor Name"; Rec."Vendor Name")
                {
                }

                field(Status; Rec.Status)
                {
                }

                field("Created Date"; Rec."Created Date")
                {
                }

                field("Finished Date"; Rec."Finished Date")
                {
                }
            }
        }

        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
            }
            systempart(Control1905767507; Notes)
            {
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
