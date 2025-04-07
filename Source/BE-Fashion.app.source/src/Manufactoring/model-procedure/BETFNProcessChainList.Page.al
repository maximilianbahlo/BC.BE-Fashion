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
                field("Creation Date"; Rec."Creation Date")
                {
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    Editable = false;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
            }
        }
    }

    actions
    {
    }
}

