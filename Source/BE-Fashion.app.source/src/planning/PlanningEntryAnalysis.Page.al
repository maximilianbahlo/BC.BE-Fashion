page 5138666 "Planning Entry Analysis"
{
    Caption = 'Planning Entry Analysis';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "Planning Entry Info temp.";
    SourceTableTemporary = true;
    SourceTableView = SORTING(Level1, Level2, Level3, Level4);

    layout
    {
        area(content)
        {
            group(Levels)
            {
                Caption = 'Levels';
                field(SetupLevel1; PlanSetup_GT."OTB Level 1")
                {
                    Caption = 'Level1';
                    TableRelation = "Planning Level"."Index Code" WHERE(Activated = CONST(true));

                    trigger OnValidate()
                    begin
                        UpdatePlanSetup(1);
                    end;
                }
                field(SetupLevel2; PlanSetup_GT."OTB Level 2")
                {
                    Caption = 'Level2';
                    TableRelation = "Planning Level"."Index Code" WHERE(Activated = CONST(true));

                    trigger OnValidate()
                    begin
                        UpdatePlanSetup(2);
                    end;
                }
                field(SetupLevel3; PlanSetup_GT."OTB Level 3")
                {
                    Caption = 'Level3';
                    TableRelation = "Planning Level"."Index Code" WHERE(Activated = CONST(true));

                    trigger OnValidate()
                    begin
                        UpdatePlanSetup(3);
                    end;
                }
                field(SetupLevel4; PlanSetup_GT."OTB Level 4")
                {
                    Caption = 'Level4';
                    TableRelation = "Planning Level"."Index Code" WHERE(Activated = CONST(true));

                    trigger OnValidate()
                    begin
                        UpdatePlanSetup(4);
                    end;
                }
            }
            group("Filter")
            {
                Caption = 'Filter';
                field(DateFilter; FilterArray_G[1])
                {
                    Caption = 'Date Filter';
                }
                field(LocFilter; FilterArray_G[2])
                {
                    Caption = 'Location Filter';
                    TableRelation = Location;
                }
                field(ItemCatFilter; FilterArray_G[3])
                {
                    Caption = 'Item Category Filter';
                    TableRelation = "Item Category";
                }
                field(MainWGFilter; FilterArray_G[4])
                {
                    Caption = 'Main Waregroup Filter';
                    TableRelation = "Main Waregroup";
                    Visible = false;
                }
                field(DivisionFilter; FilterArray_G[5])
                {
                    Caption = 'Division Filter';
                    TableRelation = Division;
                    Visible = false;
                }
                field(BrandFilter; FilterArray_G[6])
                {
                    Caption = 'Brand Filter';
                    TableRelation = Brand;
                    Visible = false;
                }
                field(VendorFilter; FilterArray_G[7])
                {
                    Caption = 'Vendor Filter';
                    TableRelation = Vendor;
                    Visible = false;
                }
                field(AgentFilter; FilterArray_G[8])
                {
                    Caption = 'Agent Filter';
                    TableRelation = Agent;
                    Visible = false;
                }
                field(CustomerFilter; FilterArray_G[9])
                {
                    Caption = 'Customer Filter';
                    TableRelation = Customer;
                    Visible = false;
                }
                field(SeasonFilter; FilterArray_G[10])
                {
                    Caption = 'Season Filter';
                    TableRelation = Season;
                    Visible = false;
                }
                field(FDim1Filter; FilterArray_G[11])
                {
                    Caption = 'FDim1 Filter';
                    TableRelation = "Fashion Dimension 1";
                    Visible = false;
                }
                field(FDim2Filter; FilterArray_G[12])
                {
                    Caption = 'FDim2 Filter';
                    TableRelation = "Fashion Dimension 2";
                    Visible = false;
                }
                field(FDim3Filter; FilterArray_G[13])
                {
                    Caption = 'FDim3 Filter';
                    TableRelation = "Fashion Dimension 3";
                    Visible = false;
                }
                field(FDim4Filter; FilterArray_G[14])
                {
                    Caption = 'FDim4 Filter';
                    TableRelation = "Fashion Dimension 4";
                    Visible = false;
                }
                field(FDim5Filter; FilterArray_G[15])
                {
                    Caption = 'FDim5 Filter';
                    TableRelation = "Fashion Dimension 5";
                    Visible = false;
                }
                field(FDim6Filter; FilterArray_G[16])
                {
                    Caption = 'FDim6 Filter';
                    TableRelation = "Fashion Dimension 6";
                    Visible = false;
                }
                field(FDim7Filter; FilterArray_G[17])
                {
                    Caption = 'FDim7 Filter';
                    TableRelation = "Fashion Dimension 7";
                    Visible = false;
                }
                field(FDim8Filter; FilterArray_G[18])
                {
                    Caption = 'FDim8 Filter';
                    TableRelation = "Fashion Dimension 8";
                    Visible = false;
                }
                field(FDim9Filter; FilterArray_G[19])
                {
                    Caption = 'FDim9 Filter';
                    TableRelation = "Fashion Dimension 9";
                    Visible = false;
                }
                field(FDim10Filter; FilterArray_G[20])
                {
                    Caption = 'FDim10 Filter';
                    TableRelation = "Fashion Dimension 10";
                    Visible = false;
                }
                field(HideEmptyLines; HideEmptyLines_G)
                {
                    Caption = 'Hide empty lines';
                }
                field(CreateByQuery; CreateByQuery_G)
                {
                    Caption = 'Per Query füllen';
                }
            }
            repeater(Group)
            {
                Editable = false;
                IndentationColumn = Indentation;
                IndentationControls = Indentation, "Level 1 Description", "Level 2 Description", "Level 3 Description", "Level 4 Description";
                ShowAsTree = true;
                field(Indentation; Indentation)
                {
                    Caption = 'Level';
                    Editable = false;
                    Enabled = false;
                    HideValue = true;
                }
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("Line Type"; "Line Type")
                {
                    Visible = false;
                }
                field(Description; Description)
                {
                    StyleExpr = Style_G;
                }
                field("Level 1 Description"; "Level 1 Description")
                {
                    Caption = 'Ebene 1';
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field("Level 2 Description"; "Level 2 Description")
                {
                    Caption = 'Ebene 2';
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field("Level 3 Description"; "Level 3 Description")
                {
                    Caption = 'Ebene 3';
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field("Level 4 Description"; "Level 4 Description")
                {
                    Caption = 'Ebene 4';
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field(Level1; Level1)
                {
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field(Level2; Level2)
                {
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field(Level3; Level3)
                {
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field(Level4; Level4)
                {
                    StyleExpr = Style_G;
                    Visible = false;
                }
                field("Plan Sales Amount"; "Plan Sales Amount")
                {
                    DecimalPlaces = 0 : 0;
                    StyleExpr = Style_G;
                }
                field("Purchase Value Sales"; "Purchase Value Sales")
                {
                    DecimalPlaces = 0 : 0;
                    StyleExpr = Style_G;
                }
                field("Purchase Value"; "Purchase Value")
                {
                    DecimalPlaces = 0 : 0;
                    StyleExpr = Style_G;
                }
                field("Purchase Quantity"; "Purchase Quantity")
                {
                    DecimalPlaces = 0 : 0;
                    StyleExpr = Style_G;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Calculate)
            {
                Caption = 'Calculate';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CalculateValues();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        /*
        CASE "Line Type" OF
          "Line Type"::Total : Style_G := 'StrongAccent';    //### Gesamt
          "Line Type"::L1 : Style_G := 'Favorable';           //### Ebene 1
          "Line Type"::L2 : Style_G := 'Strong';              //### Ebene 2
          "Line Type"::L3 : Style_G := 'StandardAccent';      //### Ebene 3
          "Line Type"::L4 : Style_G := 'None';                //### Ebene 4
        END;
        */

        case "Line Type" of
            "Line Type"::Total:
                Style_G := 'Favorable';    //### Gesamt
            "Line Type"::L1:
                Style_G := 'StrongAccent';      //### Ebene 1
            "Line Type"::L2:
                Style_G := 'StandardAccent';    //### Ebene 2
            "Line Type"::L3:
                Style_G := 'Strong';      //### Ebene 3
            "Line Type"::L4:
                Style_G := 'None';          //### Ebene 4
        end;

    end;

    trigger OnOpenPage()
    begin
        // TEST:
        //FilterArray_G[1] := '010115..311215';
        //FilterArray_G[2] := '2848..2860';

        PlanSetup_GT.Get();
    end;

    var
        PlanSetup_GT: Record "Planning Setup";
        FilterArray_G: array[20] of Text;
        HideEmptyLines_G: Boolean;
        Style_G: Text;
        CreateByQuery_G: Boolean;

    procedure CalculateValues()
    var
        PlanningAnalysisMgt_LC: Codeunit "Planning Analysis Mgt.";
    begin
        //### BEDAV OL ASH 151221...
        PlanningAnalysisMgt_LC.CreateTempPlanningEntryTable(Rec, FilterArray_G, HideEmptyLines_G, CreateByQuery_G);

        FindSet();
        CurrPage.Update(false);
        //### ...BEDAV OL ASH 151221
    end;

    procedure UpdatePlanSetup(Level_P: Integer)
    var
        PlanSetup_LT: Record "Planning Setup";
    begin
        PlanSetup_LT.Get();
        case Level_P of
            1:
                PlanSetup_LT.Validate("OTB Level 1", PlanSetup_GT."OTB Level 1");
            2:
                PlanSetup_LT.Validate("OTB Level 2", PlanSetup_GT."OTB Level 2");
            3:
                PlanSetup_LT.Validate("OTB Level 3", PlanSetup_GT."OTB Level 3");
            4:
                PlanSetup_LT.Validate("OTB Level 4", PlanSetup_GT."OTB Level 4");
        end;

        PlanSetup_LT.Modify();
    end;
}

