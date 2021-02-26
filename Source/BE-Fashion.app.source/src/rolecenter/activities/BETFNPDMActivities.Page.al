/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232619 "BET FN PDM Activities"
{
    // BEDAV USC 13.07.16 AAktualisierung des Rollencenters auf Basis ENTW_FN_Demo_216 (Ticket 721)
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    // beterna CLI 11.07.2019 #1324 Aktivität "Alle Modelle": Page 5138689 Model List in LookupPageID und DrilldownPageID eingefügt

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN PDM Cue";

    layout
    {
        area(content)
        {
            cuegroup("Master Datas")
            {
                Caption = 'Master Datas';
                field("Models - All"; Rec."Models - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Model List";
                    LookupPageID = "BET FN Model List";
                    ToolTip = 'Specifies the value of the All Models field';
                }
                field("Ingredients - All"; Rec."Ingredients - All")
                {
                    ApplicationArea = All;
                    LookupPageId = "BET FN Ingredient List";
                    DrillDownPageId = "BET FN Ingredient List";
                    ToolTip = 'Specifies the value of the All Ingredients field';
                }
                field("Production BOM - All"; Rec."Production BOM - All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the All Production BOM field';
                }
                field("Calculations - All"; Rec."Calculations - All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Calculations - All field';
                }
            }
            cuegroup(Tasks)
            {
                Caption = 'Tasks';
                field("Modell Procedure Tasks open"; Rec."Modell Procedure Tasks open")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Modellvorgangsaufgaben offen field';
                }
            }
            cuegroup(Documents)
            {
                Caption = 'Documents';
                field("Sample Orders"; Rec."Sample Orders")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                    LookupPageID = "Purchase Order List";
                    ToolTip = 'Specifies the value of the Sample Orders field';
                }
                field("QS Documents"; Rec."QS Documents")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Quality Checksum";
                    LookupPageID = "BET FN Quality Checksum";
                    ToolTip = 'Specifies the value of the QS Documents field';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Executes the Set Up Cues action';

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
                Tooltip = 'New Modell';
                Image = New;
                RunObject = Page "BET FN Model Card";
                RunPageMode = Create;
            }
            action("New Ingredient")
            {
                ApplicationArea = All;
                Caption = 'New Ingredient';
                Tooltip = 'New Ingredient';
                Image = New;
                RunObject = Page "BET FN Ingredient Card";
                RunPageMode = Create;
            }
            action("New BOM")
            {
                ApplicationArea = All;
                Caption = 'New BOM';
                Tooltip = 'New BOM';
                Image = BOM;
                RunObject = Page "Production BOM";
                RunPageMode = Create;
            }
            action("New Calculation")
            {
                ApplicationArea = All;
                Caption = 'New Calculation';
                Tooltip = 'New Calculation';
                Image = Calculate;
                RunObject = Page "BET FN Calculation";
                RunPageMode = Create;
            }
            action("New Order")
            {
                ApplicationArea = All;
                Caption = 'New Order';
                Tooltip = 'New Order';
                Image = NewOrder;
                RunObject = Page "Purchase Order";
                RunPageMode = Create;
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

        Rec.SetFilter("Overdue Date Filter", '<%1', WorkDate());
    end;
}

