/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232619 "BET FN PDM Activities"
{

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN PDM Cue";
    Extensible = true;
    Permissions = tabledata "User Setup" = r;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            cuegroup("Master Data")
            {
                Caption = 'Master Data';
                field("Models - All"; Rec."Models - All")
                {
                    DrillDownPageId = "BET FN Model List";
                    LookupPageId = "BET FN Model List";
                }
                field("Models - Preparation"; Rec."Models - Preparation")
                {
                    DrillDownPageId = "BET FN Model List";
                    LookupPageId = "BET FN Model List";
                }
                field("Models - Production"; Rec."Models - Production")
                {
                    DrillDownPageId = "BET FN Model List";
                    LookupPageId = "BET FN Model List";
                }
                field("Models - Sale"; Rec."Models - Sale")
                {
                    DrillDownPageId = "BET FN Model List";
                    LookupPageId = "BET FN Model List";
                }
                field("Ingredients - All"; Rec."Ingredients - All")
                {
                    LookupPageId = "BET FN Ingredient List";
                    DrillDownPageId = "BET FN Ingredient List";
                }
                field("Production BOM - All"; Rec."Production BOM - All")
                {
                }
                field("Calculations - All"; Rec."Calculations - All")
                {
                }
            }
            cuegroup(Tasks)
            {
                Caption = 'Tasks';
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#37157 Removed to  Process Chain';
                ObsoleteTag = '26.0';

                field("Model Procedure Tasks open"; Rec."Model Procedure Tasks open")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37157 Removed to  Process Chain';
                    ObsoleteTag = '26.0';
                }
            }
            cuegroup("Orders and Whse. Receipts")
            {
                Caption = 'Orders and Whse. Receipts';
                field("Sample Orders"; Rec."Sample Orders")
                {
                    DrillDownPageId = "Purchase Order List";
                    LookupPageId = "Purchase Order List";
                }
                field("Warehouse Receipts"; Rec."Warehouse Receipts")
                {
                    DrillDownPageId = "Warehouse Receipts";
                }
            }
            cuegroup("Quality Checks")
            {
                Caption = 'Quality Checks';
                field("QC Documents All"; Rec."QC Documents All")
                {
                    DrillDownPageId = "BET FN Quality Checksum";
                    LookupPageId = "BET FN Quality Checksum";
                }
                field("Not Relased QC Documents"; Rec."Not Relased QC Documents")
                {
                    DrillDownPageId = "BET FN Quality Checksum";
                    LookupPageId = "BET FN Quality Checksum";
                }
                field("Not Finished QC Documents"; Rec."Not Finished QC Documents")
                {
                    DrillDownPageId = "BET FN Quality Checksum";
                    LookupPageId = "BET FN Quality Checksum";
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Set Up Cues';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
            action("New Modell")
            {
                ApplicationArea = All;
                Caption = 'New Modell';
                Image = New;
                RunObject = page "BET FN Model Card";
                RunPageMode = Create;
                ToolTip = 'New Modell';
            }
            action("New Ingredient")
            {
                ApplicationArea = All;
                Caption = 'New Ingredient';
                Image = New;
                RunObject = page "BET FN Ingredient Card";
                RunPageMode = Create;
                ToolTip = 'New Ingredient';
            }
            action("New BOM")
            {
                ApplicationArea = All;
                Caption = 'New BOM';
                Image = BOM;
                RunObject = page "Production BOM";
                RunPageMode = Create;
                ToolTip = 'New BOM';
            }
            action("New Calculation")
            {
                ApplicationArea = All;
                Caption = 'New Calculation';
                Image = Calculate;
                RunObject = page "BET FN Calculation";
                RunPageMode = Create;
                ToolTip = 'New Calculation';
            }
            action("New Order")
            {
                ApplicationArea = All;
                Caption = 'New Order';
                Image = NewOrder;
                RunObject = page "Purchase Order";
                RunPageMode = Create;
                ToolTip = 'New Order';
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

    end;
}