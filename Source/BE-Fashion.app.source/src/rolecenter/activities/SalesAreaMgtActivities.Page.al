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
                    Tooltip = 'Specifies the value of the Distribution - All field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Item Distribution List";
                }
                field("Distribution - Open"; "Distribution - Open")
                {
                    Tooltip = 'Specifies the value of the Distribution - Open field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Item Distribution List";
                }

                actions
                {
                    action("New Item Distribution")
                    {
                        ApplicationArea = All;
                        Caption = 'New Item Distribution';
                        Tooltip = 'New Item Distribution';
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
                    Tooltip = 'Specifies the value of the Replenishment - From Location field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Replenishment List";
                }
                field("Replenishment - Reorder"; "Replenishment - Reorder")
                {
                    Tooltip = 'Specifies the value of the Replenishment - Reorder field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Replenishment List";
                }
                field("NOS Items"; "NOS Items")
                {
                    Tooltip = 'Specifies the value of the NOS Items field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Item List";
                }
                field("NOS-Item-Colours"; "NOS-Item-Colours")
                {
                    Tooltip = 'Specifies the value of the NOS-Item-Colours field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Assigned Colours";
                }
                field("NOS-Locations"; "NOS-Locations")
                {
                    Tooltip = 'Specifies the value of the NOS-Locations field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Location List";
                }

                actions
                {
                    action("New Replenishment Document")
                    {
                        ApplicationArea = All;
                        Caption = 'New Replenishment Document';
                        Tooltip = 'New Replenishment Document';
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
                    Tooltip = 'Specifies the value of the Price Management - Open field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Price Management List";
                }
                field("Price Management - Released"; "Price Management - Released")
                {
                    Tooltip = 'Specifies the value of the Price Management - Released field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Price Management List";
                }
                field("Price Management - Posted"; "Price Management - Posted")
                {
                    Tooltip = 'Specifies the value of the Price Management - Posted field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Price Management List";
                }

                actions
                {
                    action("New Price Managment Document")
                    {
                        ApplicationArea = All;
                        Caption = 'New Price Managment Document';
                        Tooltip = 'New Price Managment Document';
                        RunObject = Page "Price Management";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Label Print Jobs")
            {
                Caption = 'Label Print Jobs';
                field("Label Print Jobs - All"; "Label Print Jobs - All")
                {
                    Tooltip = 'Specifies the value of the Label Print Jobs - All field.';
                    ApplicationArea = All;
                    Caption = 'All';
                    DrillDownPageID = "Label Print Jobs";
                }
                field("Label Print Jobs - To Print"; "Label Print Jobs - To Print")
                {
                    Tooltip = 'Specifies the value of the Label Print Jobs - To Print field.';
                    ApplicationArea = All;
                    Caption = 'Released to print';
                    DrillDownPageID = "Label Print Jobs";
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
                ApplicationArea = All;
                Caption = 'Set Up Cues';
                Tooltip = 'Set Up Cues';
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

