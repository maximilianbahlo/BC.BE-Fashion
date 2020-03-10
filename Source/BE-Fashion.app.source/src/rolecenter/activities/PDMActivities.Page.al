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
                    DrillDownPageID = "Model List";
                    LookupPageID = "Model List";
                }
                field("Ingredients - All"; "Ingredients - All")
                {
                }
                field("Production BOM - All"; "Production BOM - All")
                {
                }
                field("Calculations - All"; "Calculations - All")
                {
                }

                actions
                {
                    action("New Modell")
                    {
                        Caption = 'New Modell';
                        RunObject = Page "Model Card";
                        RunPageMode = Create;
                    }
                    action("New Ingredient")
                    {
                        Caption = 'New Ingredient';
                        RunObject = Page "Ingredient Card";
                        RunPageMode = Create;
                    }
                    action("New BOM")
                    {
                        Caption = 'New BOM';
                        RunObject = Page "Production BOM";
                        RunPageMode = Create;
                    }
                    action("New Calculation")
                    {
                        Caption = 'New Calculation';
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
                }
            }
            cuegroup(Documents)
            {
                Caption = 'Documents';
                field("Sample Orders"; "Sample Orders")
                {
                    DrillDownPageID = "Purchase Order List";
                    LookupPageID = "Purchase Order List";
                }
                field("QS Documents"; "QS Documents")
                {
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
                }

                actions
                {
                    action("New Order")
                    {
                        Caption = 'New Order';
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
                ToolTip = 'Set up the cues (status tiles) related to the role.';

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

