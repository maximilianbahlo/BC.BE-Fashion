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
    CardPageId = "BET FN PickgPrpsl Bat SetupCrd";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Picking Prpsl Bat Setup";
    SourceTableView = sorting(Sequence);

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Active; Rec.Active)
                {
                    ToolTip = 'Specifies the Active.';
                }
                field("Processing Type"; Rec."Processing Type")
                {
                    ToolTip = 'Specifies the Processing Type.';
                }
                field(NextDocumentDate; Rec.NextDocumentDate)
                {
                    ToolTip = 'Specifies the NextDocumentDate.';
                }
                field("Last Executing"; Rec."Last Executing")
                {
                    ToolTip = 'Specifies the Last Executing.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                }
                field(Interval; Rec.Interval)
                {
                    ToolTip = 'Specifies the Interval.';
                }
                field("Create Whse.Ship for till %"; Rec."Create Whse.Ship for till %")
                {
                    ToolTip = 'Specifies if create Whse.Ship for till %.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

