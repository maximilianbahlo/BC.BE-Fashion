page 5232619 "PDM Activities"
{
    // BEDAV USC 13.07.16 AAktualisierung des Rollencenters auf Basis ENTW_FN_Demo_216 (Ticket 721)
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    // beterna CLI 11.07.2019 #1324 Aktivität "Alle Modelle": Page 5138689 Model List in LookupPageID und DrilldownPageID eingefügt

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "PDM Cue";

    layout
    {
        area(content)
        {
            cuegroup("Master Datas")
            {
                Caption = 'Master Datas';
                field("Models - All"; "Models - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Model List";
                    LookupPageID = "Model List";
                    ToolTip = 'Specifies the value of the All Models field';
                }
                field("Ingredients - All"; "Ingredients - All")
                {
                    ApplicationArea = All;
                    LookupPageId = "Ingredient List";
                    DrillDownPageId = "Ingredient List";
                    ToolTip = 'Specifies the value of the All Ingredients field';
                }
                field("Production BOM - All"; "Production BOM - All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the All Production BOM field';
                }
                field("Calculations - All"; "Calculations - All")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Calculations - All field';
                }

                actions
                {
                    action("New Modell")
                    {
                        ApplicationArea = All;
                        Caption = 'New Modell';
                        Tooltip = 'New Modell';
                        RunObject = Page "Model Card";
                        RunPageMode = Create;
                    }
                    action("New Ingredient")
                    {
                        ApplicationArea = All;
                        Caption = 'New Ingredient';
                        Tooltip = 'New Ingredient';
                        RunObject = Page "Ingredient Card";
                        RunPageMode = Create;
                    }
                    action("New BOM")
                    {
                        ApplicationArea = All;
                        Caption = 'New BOM';
                        Tooltip = 'New BOM';
                        RunObject = Page "Production BOM";
                        RunPageMode = Create;
                    }
                    action("New Calculation")
                    {
                        ApplicationArea = All;
                        Caption = 'New Calculation';
                        Tooltip = 'New Calculation';
                        RunObject = Page Calculation;
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Tasks)
            {
                Caption = 'Tasks';
                field("Modell Procedure Tasks open"; "Modell Procedure Tasks open")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Modellvorgangsaufgaben offen field';
                }
            }
            cuegroup(Documents)
            {
                Caption = 'Documents';
                field("Sample Orders"; "Sample Orders")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                    LookupPageID = "Purchase Order List";
                    ToolTip = 'Specifies the value of the Sample Orders field';
                }
                field("QS Documents"; "QS Documents")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
                    ToolTip = 'Specifies the value of the QS Documents field';
                }

                actions
                {
                    action("New Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Order';
                        Tooltip = 'New Order';
                        RunObject = Page "Purchase Order";
                        RunPageMode = Create;
                    }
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
        }
    }

    trigger OnOpenPage()
    begin
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;

        SetFilter("Overdue Date Filter", '<%1', WorkDate());
    end;
}

