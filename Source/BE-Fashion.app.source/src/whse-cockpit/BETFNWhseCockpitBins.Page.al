page 5594067 "BET FN Whse. Cockpit Bins"
{
    Caption = 'Bins';
    Editable = false;
    PageType = ListPart;
    SourceTable = Bin;

    layout
    {
        area(content)
        {
            field(Control5079224; Rec.GetFilters)
            {
                ApplicationArea = All;
                CaptionClass = Format(Rec.GetFilters);
                Editable = false;
                ShowCaption = false;
                Style = Unfavorable;
                StyleExpr = true;
                ToolTip = 'Specifies the Filters.';
            }
            repeater(Control5079223)
            {
                FreezeColumn = "Code";
                field(ZoneCode; Rec."Zone Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Zone Code.';
                    Editable = false;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(Empty; Rec.Empty)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Empty.';
                }
                field(BinTypeCode; Rec."Bin Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Bin Type Code.';
                    Editable = false;
                }
                field(LastPhysInvDate; Rec."BET FN Last Physical Invt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Phys. Inv. Date.';
                }
                field(LastPhysInvUser; Rec."BET FN Last Physical Invt User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Phys. Inv. User.';
                }
                field(LastPhysInvTime; Rec."BET FN Last Physical Invt Time")
                {
                    Caption = 'Last Phys. Inv Time';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Phys. Inv Time.';
                }
                field(BinLevel1; Rec."BET FN Bin Level 1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Bin Level 1 (Area).';
                }
                field(BinLevel2; Rec."BET FN Bin Level 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Level 2 (Street).';
                }
                field(BinLevel3; Rec."BET FN Bin Level 3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Level 3 (House).';
                }
                field(BinLevel4; Rec."BET FN Bin Level 4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Level 4 (Floor).';
                }
                field(BinLevel5; Rec."BET FN Bin Level 5")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Level 5 (Flat).';
                }
                field(BinLevel6; Rec."BET FN Bin Level 6")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Level 6.';
                }
                field(NoOfBinContents; Rec."BET FN No Of Bin Contents")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Bin Contents.';
                }
            }
        }
    }

    actions
    {
    }

    procedure UpdateFilters(LocationCode_P: Code[10])
    begin
        Rec.FilterGroup(2);
        if LocationCode_P <> Rec.GetFilter("Location Code") then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetFilter("Location Code", LocationCode_P);
        end;
        Rec.FilterGroup(0);

        if Rec.FindFirst() then;

        CurrPage.Update(false);
    end;
}

