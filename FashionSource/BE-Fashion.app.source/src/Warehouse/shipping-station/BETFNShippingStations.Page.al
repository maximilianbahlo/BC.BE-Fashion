page 5407637 "BET FN Shipping Stations"
{
    AccessByPermission = tabledata "BET FN Shipping Station" = r;
    Caption = 'Shipping Stations';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "BET FN Shipping Station";
    Extensible = true;
    Permissions = tabledata "BET FN Shipping Station" = rm;

    layout
    {
        area(Content)
        {
            repeater(ShippingStations)
            {
                field("Code"; Rec."Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("User ID"; Rec."User ID")
                {
                    LookupPageId = "User Lookup";
                }
                field("Login Date"; Rec."Login Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
        }

    }
    actions
    {
        area(Navigation)
        {
            action("Related Reports")
            {
                Image = PrintForm;
                Caption = 'Related Reports';
                ToolTip = 'Opens the Related Reports page for the Chosen Shipping Station';
                RunObject = page "BET FN Shpg Stations Rel Rpts";
                RunPageLink = "Shipping Station Code" = field(Code);
                RunPageView = sorting("Report ID")
                              order(ascending);
            }
        }
        area(Processing)
        {
            action(ClearSelectedUser)
            {
                Caption = 'Clear Selected User';
                ToolTip = 'Clears UserID and Login Date of the selected Shipping Station';
                Image = DeleteRow;
                trigger OnAction()
                begin
                    DeleteSelectedUsers();
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        BETFNShpgStatFunction: Codeunit "BET FN Shpg Stat Function";
    begin
        BETFNShpgStatFunction.CheckShippingStationFeature();
    end;

    local procedure DeleteSelectedUsers()
    var
        ShippingStation: Record "BET FN Shipping Station";
        NumberOfSelectedRecords: Integer;
        ConfirmationDialogTxt: Label 'Are you sure you want to clear the selected user of %1 shipping stations?', Comment = '%1: NumberOfSelectedRecords';
    begin
        ShippingStation.Reset();
        CurrPage.SetSelectionFilter(ShippingStation);
        NumberOfSelectedRecords := ShippingStation.Count();
        if not Confirm(ConfirmationDialogTxt, true, NumberOfSelectedRecords) then
            exit;

        if ShippingStation.FindSet(true) then
            repeat
                if ShippingStation."User ID" <> '' then begin
                    ShippingStation."User ID" := '';
                    ShippingStation."Login Date" := 0D;
                    ShippingStation.Modify();
                end;
            until ShippingStation.Next() = 0;
    end;
}