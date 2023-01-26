/// <summary>
/// [sales-zone]
/// Modules: 
/// </summary>
page 5079388 "BET FN Sales Zone"
{
    ApplicationArea = All;
    Caption = 'Sales Zone';
    PageType = List;
    SourceTable = "BET FN Sales Zone";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                    Visible = false;
                }
                field("Area Type"; Rec."Area Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area Type.';
                }
                field("Sales Area"; Rec."Sales Area")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Area.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Sales Area")
            {
                Caption = '&Sales Area';
                action("Area")
                {
                    ApplicationArea = All;
                    Caption = 'Area';
                    Tooltip = 'Area';
                    Image = WorkCenter;
                    RunObject = Page "BET FN Sales Area";
                    RunPageLink = "Area Code" = FIELD(Code);
                    RunPageView = SORTING("Area Code", "Location Code", "Start Date", Type, Code);
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                group("Initialize Branches")
                {
                    Caption = 'Initialize Branches';
                    Image = CreateDocument;
                    action("Initialize &Sales Area level")
                    {
                        ApplicationArea = All;
                        Caption = 'Initialize &Sales Area level';
                        Tooltip = 'Initialize &Sales Area level';
                        Image = CreateDocument;

                        trigger OnAction()
                        var
                            InitLevelSalesZoneQst: Label 'Initialize level sales zone for %1?', Comment = '%1';
                        begin
                            if not Confirm(InitLevelSalesZoneQst, false, Rec.Code + ' ' + Rec.Description) then
                                exit;
                            Location_GT.Reset();
                            Location_GT.SetRange("BET FN Shop", true);
                            Location_GT.SetRange("BET FN Active", true);
                            if Location_GT.Find('-') then begin
                                SalesArea_GT.SetFilter("Area Code", '%1', Rec.Code);
                                SalesArea_GT.DeleteAll();
                                repeat
                                    if not SalesArea_GT.Get(Rec.Code, Location_GT.Code, WorkDate(), SalesArea_GT.Type::"Sales Zone", Rec.Code) then begin
                                        SalesArea_GT."Area Code" := Rec.Code;
                                        SalesArea_GT."Location Code" := Location_GT.Code;
                                        SalesArea_GT."Start Date" := WorkDate();
                                        SalesArea_GT.Type := SalesArea_GT.Type::"Sales Zone";
                                        SalesArea_GT.Code := Rec.Code;
                                        SalesArea_GT.Description := Rec.Description;
                                        SalesArea_GT.Insert();
                                    end;
                                until Location_GT.Next() = 0;
                            end;
                        end;
                    }
                    action("Initialize &Division level")
                    {
                        ApplicationArea = All;
                        Caption = 'Initialize &Division level';
                        Tooltip = 'Initialize &Division level';
                        Image = CreateDocument;

                        trigger OnAction()
                        var
                            InitLevelDivQst: Label 'Initialize level division for %1?', Comment = '%1';
                        begin
                            if not Confirm(InitLevelDivQst, false, Rec.Code + ' ' + Rec.Description) then
                                exit;
                            Division_GT.Reset();
                            Location_GT.Reset();
                            Location_GT.SetRange("BET FN Shop", true);
                            Location_GT.SetRange("BET FN Active", true);
                            if Location_GT.Find('-') then begin
                                SalesArea_GT.SetFilter("Area Code", '%1', Rec.Code);
                                SalesArea_GT.DeleteAll();
                                repeat
                                    if Division_GT.Find('-') then
                                        repeat
                                            if not SalesArea_GT.Get(Rec.Code, Location_GT.Code, WorkDate(), SalesArea_GT.Type::Division, Division_GT.Code) then begin
                                                SalesArea_GT."Area Code" := Rec.Code;
                                                SalesArea_GT."Location Code" := Location_GT.Code;
                                                SalesArea_GT."Start Date" := WorkDate();
                                                SalesArea_GT.Type := SalesArea_GT.Type::Division;
                                                SalesArea_GT.Code := Division_GT.Code;
                                                SalesArea_GT.Description := Division_GT.Description;
                                                SalesArea_GT.Insert();
                                            end
                                        until Division_GT.Next() = 0;
                                until Location_GT.Next() = 0;
                            end;
                        end;
                    }
                    action("Initialize &Main Waregroup level")
                    {
                        ApplicationArea = All;
                        Caption = 'Initialize &Main Waregroup level';
                        Tooltip = 'Initialize &Main Waregroup level';
                        Image = CreateDocument;

                        trigger OnAction()
                        var
                            InitLevelMainWaregroupQst: Label 'Initialize level main waregroup for %1?', Comment = '%1';
                        begin
                            if not Confirm(InitLevelMainWaregroupQst, false, Rec.Code + ' ' + Rec.Description) then
                                exit;
                            MWGroup_GT.Reset();
                            Location_GT.Reset();
                            Location_GT.SetRange("BET FN Shop", true);
                            Location_GT.SetRange("BET FN Active", true);
                            if Location_GT.Find('-') then begin
                                SalesArea_GT.SetFilter("Area Code", '%1', Rec.Code);
                                SalesArea_GT.DeleteAll();
                                repeat
                                    if MWGroup_GT.Find('-') then
                                        repeat
                                            if not SalesArea_GT.Get(Rec.Code, Location_GT.Code, WorkDate(), SalesArea_GT.Type::"Main Waregroup", MWGroup_GT.Code) then begin
                                                SalesArea_GT."Area Code" := Rec.Code;
                                                SalesArea_GT."Location Code" := Location_GT.Code;
                                                SalesArea_GT."Start Date" := WorkDate();
                                                SalesArea_GT.Type := SalesArea_GT.Type::"Main Waregroup";
                                                SalesArea_GT.Code := MWGroup_GT.Code;
                                                SalesArea_GT.Description := MWGroup_GT.Description;
                                                SalesArea_GT.Insert();
                                            end
                                        until MWGroup_GT.Next() = 0;
                                until Location_GT.Next() = 0;
                            end;
                        end;
                    }
                    action("Initialize &Item Category level")
                    {
                        ApplicationArea = All;
                        Caption = 'Initialize &Item Category level';
                        Tooltip = 'Initialize &Item Category level';
                        Image = CreateDocument;

                        trigger OnAction()
                        var
                            InitLevelWaregroupQst: Label 'Initialize level waregroup for %1?', Comment = '%1';
                        begin
                            if not Confirm(InitLevelWaregroupQst, false, Rec.Code + ' ' + Rec.Description) then
                                exit;
                            ItemCat_GT.Reset();
                            Location_GT.Reset();
                            Location_GT.SetRange("BET FN Shop", true);
                            Location_GT.SetRange("BET FN Active", true);
                            if Location_GT.Find('-') then begin
                                SalesArea_GT.SetFilter("Area Code", '%1', Rec.Code);
                                SalesArea_GT.DeleteAll();
                                repeat
                                    if ItemCat_GT.Find('-') then
                                        repeat
                                            if not SalesArea_GT.Get(Rec.Code, Location_GT.Code, WorkDate(), SalesArea_GT.Type::"Item Category", ItemCat_GT.Code) then begin
                                                SalesArea_GT."Area Code" := Rec.Code;
                                                SalesArea_GT."Location Code" := Location_GT.Code;
                                                SalesArea_GT."Start Date" := WorkDate();
                                                SalesArea_GT.Type := SalesArea_GT.Type::"Item Category";
                                                SalesArea_GT.Code := ItemCat_GT.Code;
                                                SalesArea_GT.Description := ItemCat_GT.Description;
                                                SalesArea_GT.Insert();
                                            end
                                        until ItemCat_GT.Next() = 0;
                                until Location_GT.Next() = 0;
                            end;
                        end;
                    }
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Initialize &Sales Area level_Promoted"; "Initialize &Sales Area level")
                {
                }
                actionref("Initialize &Division level_Promoted"; "Initialize &Division level")
                {
                }
                actionref("Initialize &Main Waregroup level_Promoted"; "Initialize &Main Waregroup level")
                {
                }
                actionref("Initialize &Item Category level_Promoted"; "Initialize &Item Category level")
                {
                }
                actionref(Area_Promoted; "Area")
                {
                }
            }
        }
    }

    var
        Location_GT: Record Location;
        SalesArea_GT: Record "BET FN Sales Area";
        Division_GT: Record "BET FN Division";
        MWGroup_GT: Record "BET FN Main Waregroup";
        ItemCat_GT: Record "Item Category";
}

