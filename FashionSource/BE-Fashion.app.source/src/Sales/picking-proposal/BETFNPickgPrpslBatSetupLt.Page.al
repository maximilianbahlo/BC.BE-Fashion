/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5407853 "BET FN PickgPrpsl Bat Setup Lt"
{
    AccessByPermission = tabledata "BET FN Picking Proposal Header" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Picking Proposal Batch Setup List';
    CardPageId = "BET FN PickgPrpsl Bat SetupCrd";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Picking Prpsl Bat Setup";
    SourceTableView = sorting(Sequence);
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Processing Type"; Rec."Processing Type")
                {
                }
                field(NextDocumentDate; Rec.NextDocumentDate)
                {
                }
                field("Last Executing"; Rec."Last Executing")
                {
                }
                field(Sequence; Rec.Sequence)
                {
                }
                field(Interval; Rec.Interval)
                {
                }
                field("Create Whse.Ship for till %"; Rec."Create Whse.Ship for till %")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48866 Pending removal - confusing field name, will be moved to "Create Whse.Ship start at %", will be removed in version 30.0.';
                    ObsoleteTag = '28.0';
                    Visible = false;
                }
                field("Create Whse.Ship start at %"; Rec."Create Whse.Ship start at %")
                {
                }
                field("Threshold Value"; Rec."Threshold Value")
                {
                }
                field("Use Threshold Value"; Rec."Use Threshold Value")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#49114 Pending removal - not needed in batch process, will be removed in version 30.0.';
                    ObsoleteTag = '28.1';
                    Visible = false;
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

