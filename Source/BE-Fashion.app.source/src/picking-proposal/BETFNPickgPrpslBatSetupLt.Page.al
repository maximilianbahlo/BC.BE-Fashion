/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5407853 "BET FN PickgPrpsl Bat Setup Lt"
{
    // beterna MTH 28.09.2018 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Picking Proposal Batch Setup List';
    CardPageID = "BET FN PickgPrpsl Bat SetupCrd";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Picking Prpsl Bat Setup";
    SourceTableView = sorting(Sequence);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active.';
                }
                field("Processing Type"; Rec."Processing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Processing Type.';
                }
                field(NextDocumentDate; Rec.NextDocumentDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NextDocumentDate.';
                }
                field("Last Executing"; Rec."Last Executing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Executing.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field(Interval; Rec.Interval)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Interval.';
                }
                field("Create Whse.Ship for till %"; Rec."Create Whse.Ship for till %")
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

