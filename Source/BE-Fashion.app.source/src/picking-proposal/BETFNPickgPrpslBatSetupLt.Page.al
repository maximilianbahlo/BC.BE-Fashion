/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5407853 "BET FN PickgPrpsl Bat Setup Lt"
{
    // beterna MTH 28.09.2018 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Picking Proposal Batch Setup List';
    CardPageID = "BET FN PickgPrpsl Bat SetupCrd";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Picking Prpsl Bat Setup";
    SourceTableView = SORTING(Sequence);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Active; Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active.';
                }
                field("Processing Type"; "Processing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Processing Type.';
                }
                field(NextDocumentDate; NextDocumentDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NextDocumentDate.';
                }
                field("Last Executing"; "Last Executing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Executing.';
                }
                field(Sequence; Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field(Interval; Interval)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Interval.';
                }
                field("Create Whse.Ship for till %"; "Create Whse.Ship for till %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if create Whse.Ship for till %.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

