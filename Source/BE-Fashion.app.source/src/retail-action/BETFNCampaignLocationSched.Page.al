/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5407859 "BET FN Campaign Location Sched"
{
    // beterna FD 05.09.18  - Übernommen aus JF/ML
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "FilterString_G" geändert (COD46 -> COD5079425)

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Campaign Location Schedule';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Campaign Location Sched";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Filter Option"; FilterOption_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filter Option.';
                    Caption = 'Filter Option';
                    OptionCaption = ' ,Area,,Location Group';

                    trigger OnValidate()
                    begin
                        FilterOptionGOnAfterValidate();
                    end;
                }
                field("Filter String"; FilterString_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filter Expression.';
                    Caption = 'Filter Expression';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Area_LT: Record "Area";
                        BranchDistribDistrict_LT: Record "BET FN Location Group";
                        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                        Areas_LF: Page Areas;
                        BranchDistribDistrictList_LF: Page "BET FN Location Group";
                        AddDirectlyMsg: Label 'Locations can be added directly via the Add button.';
                    begin
                        case FilterOption_G of
                            FilterOption_G::" ":
                                begin
                                    Message(AddDirectlyMsg);
                                    exit;
                                end;
                            FilterOption_G::Area:
                                begin
                                    Area_LT.Reset();
                                    Clear(Areas_LF);
                                    Areas_LF.LookupMode := true;
                                    Areas_LF.SetTableView(Area_LT);
                                    if Areas_LF.RunModal() = Action::LookupOK then
                                        FilterString_G := SelectionFilterManagement_LC.GetSelectionFilterForArea_FN(Area_LT);
                                end;
                            // FilterOption_G::Region:
                            //     begin
                            //     end;
                            FilterOption_G::"Distribution District":
                                begin
                                    BranchDistribDistrict_LT.Reset();
                                    Clear(BranchDistribDistrictList_LF);
                                    BranchDistribDistrictList_LF.LookupMode := true;
                                    BranchDistribDistrictList_LF.SetTableView(BranchDistribDistrict_LT);
                                    if BranchDistribDistrictList_LF.RunModal() = Action::LookupOK then
                                        FilterString_G := SelectionFilterManagement_LC.GetSelectionFilterForLocationGroup_FN(BranchDistribDistrict_LT);
                                end;
                        end;
                    end;
                }
            }
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Campaign No."; Rec."Campaign No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign No.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is canceled.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Add Locations")
            {
                ApplicationArea = All;
                Caption = 'Add Locations';
                Tooltip = 'Add Locations';
                Image = Add;

                trigger OnAction()
                begin
                    CreateCampLocations(CampaignNo_G, FilterOption_G, FilterString_G);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Add Locations_Promoted"; "Add Locations")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    var
        CampaignNo_G: Code[20];
        FilterOption_G: Option " ","Area",Region,"Distribution District";
        FilterString_G: Text[1000];

    procedure SetCampaignNo(CampaignNo_P: Code[20])
    begin
        CampaignNo_G := CampaignNo_P
    end;

    local procedure CreateCampLocations(CampaignNo_P: Code[20]; FilterOption_P: Option " ","Area",Region,"Distribution District"; FilterString_P: Text[1000])
    var
        Campaign_LT: Record Campaign;
        Location_LT: Record Location;
        Location2_LT: Record Location;
        CampLocationSchedule_LT: Record "BET FN Campaign Location Sched";
        Locationassigned_LT: Record "BET FN Location Assigned";
        LocationList_LF: Page "Location List";
        AddMoreStoresQst: Label 'Stores have already been added.\\Do you still want to continue and add more stores?';
        Counter_L: Integer;
        StoresAddedMsg: Label '%1 stores have been added.', Comment = '%1';
        NoCampaignNoConsignedErr: Label 'No campaign no. was consigned.';
    begin
        if CampaignNo_P = '' then
            Error(NoCampaignNoConsignedErr);

        Campaign_LT.Get(CampaignNo_P);
        Clear(Counter_L);

        CampLocationSchedule_LT.Reset();
        CampLocationSchedule_LT.SetRange("Campaign No.", Campaign_LT."No.");
        if not CampLocationSchedule_LT.IsEmpty() then begin
            if not Confirm(AddMoreStoresQst, false) then
                exit;
        end;

        Location_LT.Reset();
        Location_LT.FilterGroup(2);
        Location_LT.SetRange("BET FN Active", true);
        Location_LT.SetRange("Use As In-Transit", false);
        Location_LT.SetRange("BET FN Shop", true);
        Location_LT.FilterGroup(0);

        case FilterOption_P of
            FilterOption_P::" ":
                begin
                    Clear(LocationList_LF);
                    LocationList_LF.LookupMode := true;
                    LocationList_LF.SetTableView(Location_LT);
                    if LocationList_LF.RunModal() = Action::LookupOK then begin
                        Location2_LT.SetFilter(Code, LocationList_LF.GetSelectionFilter());
                        Location2_LT.SetRange("BET FN Active", true);
                        Location2_LT.SetRange("Use As In-Transit", false);
                        Location2_LT.SetRange("BET FN Shop");
                        if Location2_LT.Find('-') then begin
                            repeat
                                if not CampLocationSchedule_LT.Get(Campaign_LT."No.", Location2_LT.Code) then begin
                                    CampLocationSchedule_LT.Reset();
                                    CampLocationSchedule_LT.Init();
                                    CampLocationSchedule_LT."Campaign No." := Campaign_LT."No.";
                                    CampLocationSchedule_LT."Location Code" := Location2_LT.Code;
                                    CampLocationSchedule_LT."Starting Date" := Campaign_LT."Starting Date";
                                    CampLocationSchedule_LT."Ending Date" := Campaign_LT."Ending Date";
                                    CampLocationSchedule_LT.Insert();
                                    Counter_L += 1;
                                end;
                            until Location2_LT.Next() = 0;
                        end;
                    end;
                end;
            FilterOption_P::Area:
                begin
                    Location_LT.SetFilter("BET FN Area", FilterString_P);
                    if Location_LT.FindSet() then begin
                        repeat
                            if not CampLocationSchedule_LT.Get(Campaign_LT."No.", Location_LT.Code) then begin
                                CampLocationSchedule_LT.Reset();
                                CampLocationSchedule_LT.Init();
                                CampLocationSchedule_LT."Campaign No." := Campaign_LT."No.";
                                CampLocationSchedule_LT."Location Code" := Location_LT.Code;
                                CampLocationSchedule_LT."Starting Date" := Campaign_LT."Starting Date";
                                CampLocationSchedule_LT."Ending Date" := Campaign_LT."Ending Date";
                                CampLocationSchedule_LT.Insert();
                                Counter_L += 1;
                            end;
                        until Location_LT.Next() = 0;
                    end;
                end;
            FilterOption_P::Region:
                ;
            FilterOption_P::"Distribution District":
                begin
                    Locationassigned_LT.Reset();
                    Locationassigned_LT.SetFilter("Location Group Code", FilterString_P);
                    if Locationassigned_LT.FindSet() then begin
                        repeat
                            if (not CampLocationSchedule_LT.Get(Campaign_LT."No.",
                                                                Locationassigned_LT."Location Code")) and
                               (Locationassigned_LT."Location Code" <> '')
                            then begin
                                if Location_LT.Get(Locationassigned_LT."Location Code") then begin
                                    CampLocationSchedule_LT.Reset();
                                    CampLocationSchedule_LT.Init();
                                    CampLocationSchedule_LT."Campaign No." := Campaign_LT."No.";
                                    CampLocationSchedule_LT."Location Code" := Locationassigned_LT."Location Code";
                                    CampLocationSchedule_LT."Starting Date" := Campaign_LT."Starting Date";
                                    CampLocationSchedule_LT."Ending Date" := Campaign_LT."Ending Date";
                                    CampLocationSchedule_LT.Insert();
                                    Counter_L += 1;
                                end;
                            end;
                        until Locationassigned_LT.Next() = 0;
                    end;
                end;
        end;

        Message(StoresAddedMsg, Counter_L);
    end;

    local procedure FilterOptionGOnAfterValidate()
    begin
        Clear(FilterString_G);
    end;
}

