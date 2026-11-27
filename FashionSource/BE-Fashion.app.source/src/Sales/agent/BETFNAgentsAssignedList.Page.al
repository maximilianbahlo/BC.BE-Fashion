/// <summary>
/// [agent]
/// Modules: 
/// </summary>
page 5232633 "BET FN Agents Assigned List"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Agents Assigned';
    PageType = List;
    SourceTable = "BET FN Agents Assigned";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Main Agent No."; Rec."Main Agent No.")
                {
                    Editable = false;
                }
                field("Sub Agent No."; Rec."Sub Agent No.")
                {
                }
                field("Name (Sub Agent)"; Rec."Name (Sub Agent)")
                {
                }
                field("Commission Code (Sub Agent)"; Rec."Commission Code (Sub Agent)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Moved to "BETFN Comm Code (Sub Agent)" in the BE-terna Fashion Commission extension of "BET FN Agents Assigned" (will be removed in 31.0)';
                    ObsoleteTag = '29.0';
                    Visible = false;
                }
                field("Commission % (Sub Agent)"; Rec."Commission % (Sub Agent)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Moved to "BETFN Comm Rate (Sub Agent)" in the BE-terna Fashion Commission extension of "BET FN Agents Assigned" (will be removed in 31.0)';
                    ObsoleteTag = '29.0';
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

