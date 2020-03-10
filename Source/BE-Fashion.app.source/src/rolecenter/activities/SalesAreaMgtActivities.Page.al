page 5232729 "Sales Area Mgt. Activities"
{
    // BEDAV USC 13.07.16 Rollencenter angelegt, auf Basis Vorlage aus ENTW_FN_Demo_2016 (Ticket 719)

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Sales Area Mgt. Cue";

    layout
    {
        area(content)
        {
            cuegroup(Distribution)
            {
                Caption = 'Distribution';
                field("Distribution - All"; "Distribution - All")
                {
                    DrillDownPageID = "Item Distribution List";
                }
                field("Distribution - Open"; "Distribution - Open")
                {
                    DrillDownPageID = "Item Distribution List";
                }

                actions
                {
                    action("New Item Distribution")
                    {
                        Caption = 'New Item Distribution';
                        RunObject = Page "Item Distribution";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Replenishment)
            {
                Caption = 'Replenishment';
                field("Replenishment - From Location"; "Replenishment - From Location")
                {
                    DrillDownPageID = "Replenishment List";
                }
                field("Replenishment - Reorder"; "Replenishment - Reorder")
                {
                    DrillDownPageID = "Replenishment List";
                }
                field("NOS Items"; "NOS Items")
                {
                    DrillDownPageID = "Item List";
                }
                field("NOS-Item-Colours"; "NOS-Item-Colours")
                {
                    DrillDownPageID = "Assigned Colours";
                }
                field("NOS-Locations"; "NOS-Locations")
                {
                    DrillDownPageID = "Location List";
                }

                actions
                {
                    action("New Replenishment Document")
                    {
                        Caption = 'New Replenishment Document';
                        RunObject = Page Replenishment;
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Price Management")
            {
                Caption = 'Price Management';
                field("Price Management - Open"; "Price Management - Open")
                {
                    DrillDownPageID = "Price Management List";
                }
                field("Price Management - Released"; "Price Management - Released")
                {
                    DrillDownPageID = "Price Management List";
                }
                field("Price Management - Posted"; "Price Management - Posted")
                {
                    DrillDownPageID = "Posted Price Management List";
                }

                actions
                {
                    action("New Price Managment Document")
                    {
                        Caption = 'New Price Managment Document';
                        RunObject = Page "Price Management";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Printjobs)
            {
                Caption = 'Printjobs';
                field("Printjobs - All"; "Printjobs - All")
                {
                    DrillDownPageID = "Printjob List";
                }
                field("Printjobs - Open"; "Printjobs - Open")
                {
                    DrillDownPageID = "Printjob List";
                }

                actions
                {
                    action("New Printjob")
                    {
                        Caption = 'New Printjob';
                        RunObject = Page Printjob;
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
                Caption = 'Set Up Cues';
                Image = Setup;

                trigger OnAction()
                var
                    CueRecordRef: RecordRef;
                begin
                    CueRecordRef.GetTable(Rec);
                    CuesAndKPIs_GC.OpenCustomizePageForCurrentUser(CueRecordRef.Number());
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
    end;

    var
        CuesAndKPIs_GC: Codeunit "Cues And KPIs";
}

