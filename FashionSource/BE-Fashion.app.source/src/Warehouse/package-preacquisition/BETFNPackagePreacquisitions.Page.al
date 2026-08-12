page 5581063 "BET FN Package Preacquisitions"
{
    AccessByPermission = tabledata "BET FN Package Preacqu. Header" = R;
    ApplicationArea = All;
    Caption = 'Package Preacquisitions';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Header";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "BET FN Package Preacquisition";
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
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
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
