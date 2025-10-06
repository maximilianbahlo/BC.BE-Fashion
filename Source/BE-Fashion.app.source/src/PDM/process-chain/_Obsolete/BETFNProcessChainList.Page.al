/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5232649 "BET FN Process Chain List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Process Chains';
    CardPageId = "BET FN Process Chain";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Process Chain Header";
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37157 Removed to  Process Chain';
    ObsoleteTag = '26.0';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Assigned Order No."; Rec."Assigned Order No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Procedure Template PDM"; Rec."Procedure Template PDM")
                {
                    ToolTip = 'Specifies "Procedure Template PDM".';
                }
                field("Procedure Template Shipment"; Rec."Procedure Template Shipment")
                {
                    ToolTip = 'Specifies "Procedure Template Shipment".';
                }
            }
        }
    }

    actions
    {
    }
}

